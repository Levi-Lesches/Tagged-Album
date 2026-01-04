// Using deprecated math
// ignore_for_file: deprecated_member_use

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

  @override
  void dispose() {
    unawaited(videoController?.pause());
    videoController?.dispose();
    super.dispose();
  }

  int index;

  bool get isLeft => index == 0;
  bool get isRight => index == gallery.length - 1;
  MediaFile get media => gallery[index];
  bool get isVideo => services.files.isVideo(media);
  File get file => services.files.find(media);

  List<Tag> get allTags => albumModel.tagsModel.sorted;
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

  final zoomController = TransformationController();
  void zoom(BoxConstraints constraints) {
    final x = Offset(constraints.maxWidth / 2, constraints.maxHeight / 2);
    final offset1 = zoomController.toScene(x);

    final currentScale = zoomController.value.getMaxScaleOnAxis();
    final newValue = currentScale >= 1.5 ? currentScale * 0.5 : currentScale * 2;
    zoomController.value = Matrix4.identity();
    zoomController.value.scale(newValue);

    final offset2 = zoomController.toScene(x);
    final dx = offset1.dx - offset2.dx;
    final dy = offset1.dy - offset2.dy;
    zoomController.value.translate(-dx, -dy);

    notifyListeners();
  }

  bool isSwitching = false;
  Future<void> update() async {
    if (isSwitching) return;
    isSwitching = true;
    zoomController.value = Matrix4.identity();
    if (videoController != null) {
      await videoController!.pause();
      videoController!.dispose();
    }
    videoController = isVideo ? buildVideoController() : null;
    // if (videoController != null) {
      // albumModel.registerVideo(videoController!);
    // }
    tags = await services.database.getTagsForMedia(media);
    gallery[index] = await services.database.getMedia(media.filename);
    notifyListeners();
    if (isVideo) {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      await videoController?.videoPlayerController.initialize();
      await videoController?.play();
    }
    isSwitching = false;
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
    // autoPlay: true,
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
