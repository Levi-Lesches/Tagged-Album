import "package:album/services.dart";
import "package:album/view_models.dart";
import "package:album/widgets.dart";
import "package:flutter/material.dart";

class MediaPage extends ReactiveWidget<MediaViewModel> {
  // final List<MediaFile> gallery;
  // final AlbumModel albumModel;
  // final int index;
  final MediaViewModel model;
  const MediaPage(this.model);

  @override
  MediaViewModel createModel() => model;

  @override
  Widget build(BuildContext context, MediaViewModel model) => Scaffold(
    body: Center(
      child: model.isVideo
        ? Container()
        : InteractiveViewer(
          child: Image.file(services.files.find(model.media)),
        ),
    ),
  );
}
