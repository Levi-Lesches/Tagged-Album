import "dart:io";

import "package:album/data.dart";
import "package:album/models.dart";
import "package:album/services.dart";

import "package:file_selector/file_selector.dart";
import "package:flutter/material.dart";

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
  Set<Tag> get query => searchController.text
    .split(" ")
    .map(tagsModel.find)
    .nonNulls
    .toSet();

  List<MediaFile> media = [];
  int limit = 200;

  @override
  Future<void> init() async {
    tagsModel.addListener(notifyListeners);
    await search();
  }

  void toggleTag(Tag tag) {
    query.toggle(tag);
    notifyListeners();
  }

  Future<void> search() async {
    if (query.isEmpty) {
      media = await services.database.getMedia(album, limit: limit);
    } else {
      final tagIDs = {for (final tag in query) tag.id };
      media = await services.database.getMediaWithTags(album, tagIDs);
    }
    notifyListeners();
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

  Iterable<Tag> get suggestedTags => allTags.difference(query)
    .where((tag) => tag.name.contains(lastWord));

  void updateSearchTag(Tag tag) {
    final parts = searchController.text.split(" ");
    parts[parts.length - 1] = tag.name;
    searchController.text = "${parts.join(" ")} ";
    notifyListeners();
  }
}
