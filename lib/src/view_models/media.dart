import "dart:io";

import "package:album/services.dart";
import "package:chewie/chewie.dart";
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
    update();
  }

  int index;

  bool get isLeft => index == 0;
  bool get isRight => index == gallery.length - 1;
  MediaFile get media => gallery[index];
  bool get isVideo => services.files.isVideo(media);
  File get file => services.files.find(media);

  void prev() {
    if (isLeft) return;
    index--;
    update();
    notifyListeners();
  }

  void next() {
    if (isRight) return;
    index++;
    update();
    notifyListeners();
  }

  void update() {
    videoController = isVideo ? buildVideoController() : null;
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
}
