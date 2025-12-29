import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:chewie/chewie.dart";

import "package:album/services.dart";
import "package:album/view_models.dart";
import "package:album/widgets.dart";

import "tags_sheet.dart";

class MediaPage extends ReactiveWidget<MediaViewModel> {
  final MediaViewModel model;
  const MediaPage(this.model);

  @override
  MediaViewModel createModel() => model;

  @override
  Widget build(BuildContext context, MediaViewModel model) => CallbackShortcuts(
    bindings: {
      const SingleActivator(LogicalKeyboardKey.arrowLeft): model.prev,
      const SingleActivator(LogicalKeyboardKey.arrowRight): model.next,
    },
    child: Scaffold(
      appBar: AppBar(title: const Text("Media Gallery")),
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: model.isVideo
              ? Chewie(controller: model.videoController!)
              : InteractiveViewer(
                maxScale: 5,
                key: ValueKey(model.media),
                child: Image.file(services.files.find(model.media)),
              ),
          ),
          if (!model.isLeft) Align(
            alignment: const Alignment(-0.95, 0),
            child: IconButton(
              color: Colors.white,
              iconSize: 48,
              icon: const Icon(Icons.arrow_circle_left),
              onPressed: model.prev,
            ),
          ),
          if (!model.isRight) Align(
            alignment: const Alignment(0.95, 0),
            child: IconButton(
              color: Colors.white,
              iconSize: 48,
              icon: const Icon(Icons.arrow_circle_right),
              onPressed: model.next,
            ),
          ),
        ],
      ),
      floatingActionButton: Builder(
        builder: (context) => FloatingActionButton(
            child: const Icon(Icons.label),
            onPressed: () => pickLabels(context, model),
          ),
      ),
    ),
  );

  Future<void> pickLabels(BuildContext context, MediaViewModel model) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (context) => TagsBottomSheet(model.media),
    );
  }
}
