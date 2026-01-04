import "dart:io";

import "package:album/data.dart";
import "package:album/models.dart";
import "package:album/services.dart";
import "package:album/widgets.dart";
import "package:drift_pagination/drift_pagination.dart";

import "package:file_selector/file_selector.dart";
import "package:flutter/material.dart" show SearchController;

import "view_model.dart";

/// The view model for the home page.
class AlbumModel extends ViewModel {
  final Album album;
  final TagsModel tagsModel;
  final searchController = SearchController();

  AlbumModel(this.album) :
    tagsModel = TagsModel(album);

  Set<Tag> get allTags => tagsModel.tags;
  String get lastWord => searchController.text.lastWord;
  late final tagEditor = TextEditor(tagsModel.createTag);
  Set<Tag> query = {};
  Set<Tag> negatedQuery = {};

  List<MediaFile> media = [];
  static int limit = 100;
  bool viewUntagged = false;

  @override
  Future<void> init() async {
    await tagsModel.init();
    tagsModel.addListener(notifyListeners);
    await search();
  }

  Future<void> toggleTag(Tag tag) async {
    viewUntagged = false;
    if (query.contains(tag)) {
      query.remove(tag);
      negatedQuery.add(tag);
    } else if (negatedQuery.contains(tag)) {
      negatedQuery.remove(tag);
    } else {
      query.add(tag);
    }
    notifyListeners();
    await search();
  }

  Future<void> showUntagged() async {
    query.clear();
    negatedQuery.clear();
    viewUntagged = true;
    await search();
  }

  void closeSuggestions() {
    if (searchController.isAttached && searchController.isOpen) {
      searchController.closeView(searchController.text);
    }
  }

  Pagination page = Pagination(limit: limit);
  Future<void> search() async {
    closeSuggestions();
    page = Pagination(limit: limit);
    media.clear();
    media.addAll(await _search());
    notifyListeners();
  }

  Future<void> clearSearch() async {
    viewUntagged = false;
    query.clear();
    negatedQuery.clear();
    await search();
  }

  Future<bool> hasNegatedTag(MediaFile media) async {
    final tags = await services.database.getTagsForMedia(media);
    return negatedQuery.any(tags.contains);
  }

  Future<Iterable<MediaFile>> _search() async {
    if (viewUntagged) {
      final tagIDs = {for (final tag in allTags) tag.id };
      return services.database.queryMedia(album.id, {}, tagIDs, page);
    } else if (bulkAdding case final Tag tag) {
      return services.database.queryMedia(album.id, {}, {tag.id}, page);
    } else if (query.isEmpty) {
      return services.database.queryMedia(album.id, {}, {}, page);
    } else {
      final tagIDs = {for (final tag in query) tag.id };
      final notTagIDs = {for (final tag in negatedQuery) tag.id };
      return services.database.queryMedia(album.id, tagIDs, notTagIDs, page);
    }
  }

  Future<void> copyFile(File file) async {
    final filename = await services.files.copyFile(file);
    await services.database.createMedia(album, filename);
  }

  Future<void> uploadFolder() async {
    final path = await getDirectoryPath(
      canCreateDirectories: true,
      confirmButtonText: "Add",
    );
    if (path == null) return;
    final dir = Directory(path);
    await for (final file in dir.list()) {
      if (file is! File) continue;
      await copyFile(file);
    }
    await search();
  }

  Future<void> uploadFiles() async {
    final files = await openFiles(
      confirmButtonText: "Add",
    );
    if (files.isEmpty) return;
    for (final xFile in files) {
      final file = File(xFile.path);
      await copyFile(file);
    }
    await search();
  }

  File getFile(int index) => File(services.files.dir / media[index].filename);

  Future<void> deleteMedia(int index) async {
    final file = media.removeAt(index);
    await services.database.deleteMedia(file);
    notifyListeners();
  }

  Iterable<Tag> get suggestedTags => allTags
    .where((tag) => tag.name.contains(lastWord));

  void updateSearchTag(Tag tag) {
    closeSuggestions();
    final parts = searchController.text.split(" ");
    parts[parts.length - 1] = tag.name;
    searchController.text = "${parts.join(" ")} ";
    notifyListeners();
  }

  Future<void> loadMore() async {
    page = page.next;
    media.addAll(await _search());
    notifyListeners();
  }

  Tag? bulkAdding;
  bool get isBulkAdding => bulkAdding != null;
  Set<MediaFile> bulkMedia = {};
  Future<void> bulkAdd(Tag tag) async {
    page = Pagination(limit: limit);
    bulkAdding = tag;
    bulkMedia.clear();
    media.clear();
    media.addAll(await _search());
    notifyListeners();
  }

  void toggleBulkMedia(MediaFile media) {
    bulkMedia.toggle(media);
    notifyListeners();
  }

  Future<void> cancelBulkAdd() async {
    bulkAdding = null;
    bulkMedia.clear();
    await clearSearch();
  }

  Future<void> finishBulkAdd() async {
    final tag = bulkAdding;
    if (tag == null) return;
    for (final media in bulkMedia) {
      await services.database.addTagToMedia(tag, media);
    }
    await cancelBulkAdd();
  }
}
