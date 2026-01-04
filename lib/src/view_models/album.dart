// Used as a catch all
// ignore_for_file: avoid_catches_without_on_clauses

import "dart:io";

import "package:album/data.dart";
import "package:album/models.dart";
import "package:album/services.dart";
import "package:album/widgets.dart";
import "package:chewie/chewie.dart";

import "package:drift_pagination/drift_pagination.dart";
import "package:file_selector/file_selector.dart";
import "package:video_player/video_player.dart";

import "view_model.dart";

/// The view model for the home page.
class AlbumModel extends ViewModel {
  static int limit = 200;

  final Album album;
  final TagsModel tagsModel;
  final List<ChewieController> allVideoControllers = [];
  final Map<MediaFile, ChewieController> videoControllers = {};
  late final tagEditor = TextEditor(tagsModel.createTag);

  AlbumModel(this.album) :
    tagsModel = TagsModel(album);

  Set<Tag> get allTags => tagsModel.tags;

  Set<Tag> query = {};
  Set<Tag> negatedQuery = {};
  List<MediaFile> media = [];

  void registerVideo(ChewieController controller) => allVideoControllers.add(controller);
  Future<void> disposeVideos() async {
    for (final controller in allVideoControllers) {
      try {
        await controller.pause();
        controller.dispose();
      } catch (error) {
        continue;
      }
    }
  }

  Pagination page = Pagination(limit: limit);
  int minRating = 0;
  bool includeUnrated = true;
  bool useRandomOrder = false;
  int numPerRow = 5;

  @override
  Future<void> init() async {
    await tagsModel.init();
    tagsModel.addListener(notifyListeners);
    await search();
  }

  ChewieController getVideoController(MediaFile media, File file) {
    final result = videoControllers[media];
    if (result != null) return result;
    final controller = VideoPlayerController.file(file);
    final chewieController = ChewieController(
      videoPlayerController: controller,
      showControls: false,
      autoInitialize: true,
      looping: true,
      pauseOnBackgroundTap: true,
    );
    videoControllers[media] = chewieController;
    return chewieController;
  }

  Future<void> shuffle() async {
    useRandomOrder = true;
    await search();
    useRandomOrder = false;
  }

  void updatePerRow(int value) {
    numPerRow = value == 0 ? 1 : value;
    notifyListeners();
  }

  Future<void> toggleTag(Tag tag) async {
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
    await clearSearch();
    negatedQuery.addAll(allTags);
    await search();
  }

  Future<void> search() async {
    page = Pagination(limit: limit);
    media.clear();
    media.addAll(await _search());
    notifyListeners();
  }

  Future<void> clearSearch() async {
    query.clear();
    negatedQuery.clear();
    minRating = 0;
    includeUnrated = true;
    await search();
  }

  Future<void> updateMinRating(double value) async {
    minRating = value.toInt();
    notifyListeners();
    await search();
  }

  Future<void> updateUnrated(bool? value) async {
    if (value == null) return;
    includeUnrated = value;
    notifyListeners();
    await search();
  }

  Future<Iterable<MediaFile>> _search() async {
    final tagIDs = {for (final tag in query) tag.id };
    final notTagIDs = {for (final tag in negatedQuery) tag.id };
    return services.database.queryMedia(
      albumID: album.id,
      tags: tagIDs,
      notTags: notTagIDs,
      minRating: minRating,
      includeUnrated: includeUnrated,
      random: useRandomOrder,
      page: page,
    );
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
    final files = await dir.list().toList();
    for (final (index, file) in files.indexed) {
      if (file is! File) continue;
      uploadProgress = index / files.length;
      notifyListeners();
      await copyFile(file);
    }
    uploadProgress = null;
    notifyListeners();
    await search();
  }

  double? uploadProgress;
  Future<void> uploadFiles() async {
    final files = await openFiles(
      confirmButtonText: "Add",
    );
    if (files.isEmpty) return;
    for (final (index, xFile) in files.indexed) {
      final file = File(xFile.path);
      uploadProgress = index / files.length;
      notifyListeners();
      await copyFile(file);
    }
    uploadProgress = null;
    notifyListeners();
    await search();
  }

  Future<void> deleteMedia(int index) async {
    final file = media.removeAt(index);
    await services.database.deleteMedia(file);
    await services.files.deleteFile(file);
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
    await clearSearch();
    bulkAdding = tag;
    negatedQuery = {tag};
    await search();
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
