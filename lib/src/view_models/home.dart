import "dart:io";

import "package:album/data.dart";
import "package:album/models.dart";
import "package:album/services.dart";

import "view_model.dart";

/// The view model for the home page.
class AlbumModel extends ViewModel {
  final Album album;
  final TagsModel tagsModel;

  AlbumModel(this.album) :
    tagsModel = TagsModel(album);

  Set<Tag> get allTags => tagsModel.tags;
  Set<Tag> query = {};
  List<MediaFile> media = [];
  int limit = 200;

  @override
  Future<void> init() async {
    notifyListeners();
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

  Future<void> copyDir(Directory dir) async {
    await for (final file in dir.list()) {
      if (file is! File) continue;
      final filename = await services.files.copyFile(file);
      await services.database.createMedia(album, filename);
      await search();
    }
  }
}
