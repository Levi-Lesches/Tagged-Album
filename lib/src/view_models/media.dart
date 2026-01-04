import "dart:async";
import "dart:io";

import "package:album/services.dart";
import "package:chewie/chewie.dart";
import "package:drift/drift.dart";
import "package:video_player/video_player.dart";

import "package:flutter/material.dart";

import "album.dart";
import "view_model.dart";

class MediaViewModel extends ViewModel {
  final List<MediaFile> gallery;
  final AlbumModel albumModel;
  MediaViewModel({
    required this.gallery,
    required this.index,
    required this.albumModel,
  }) {
    unawaited(update());
  }

  int index;

  bool get isLeft => index == 0;
  bool get isRight => index == gallery.length - 1;
  MediaFile get media => gallery[index];
  bool get isVideo => services.files.isVideo(media);
  File get file => services.files.find(media);

  Set<Tag> get allTags => albumModel.allTags;
  Set<Tag> tags = {};

  Future<void> prev() async {
    if (isLeft) return;
    index--;
    await update();
    notifyListeners();
  }

  Future<void> next() async {
    if (isRight) return;
    index++;
    await update();
    notifyListeners();
  }

  Future<void> update() async {
    videoController = isVideo ? buildVideoController() : null;
    tags = await services.database.getTagsForMedia(media);
    gallery[index] = await services.database.getMedia(media.filename);
    notifyListeners();
  }

  Future<void> updateRating(double value) async {
    final newValue = value.toInt() == media.rating ? const Value(null) : Value(value.toInt());
    final copy = media.copyWith(rating: newValue);
    await services.database.updateMedia(media.filename, copy);
    gallery[index] = copy;
    albumModel.notifyListeners();
    notifyListeners();
  }

  ChewieController? videoController;

  ChewieController buildVideoController() => ChewieController(
    videoPlayerController: VideoPlayerController.file(file),
    autoInitialize: true,
    autoPlay: true,
    looping: true,
    bufferingBuilder: (context) => const CircularProgressIndicator(),
    zoomAndPan: true,
    hideControlsTimer: const Duration(seconds: 1),
    allowedScreenSleep: false,
  );

  Future<void> toggleTag(Tag tag, {required bool isSelected}) async {
    if (isSelected && !tags.contains(tag)) {
      tags.add(tag);
      await services.database.addTagToMedia(tag, media);
    } else if (!isSelected && tags.contains(tag)) {
      await services.database.removeTagFromMedia(tag, media);
      tags.remove(tag);
    }
    notifyListeners();
  }
}
