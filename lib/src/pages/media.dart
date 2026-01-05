import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:chewie/chewie.dart";

import "package:album/services.dart";
import "package:album/view_models.dart";
import "package:album/widgets.dart";
import "package:flutter_rating_bar/flutter_rating_bar.dart";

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
      appBar: AppBar(
        title: const Text("Media Gallery"),
        actions: [
          RatingBar(
            ratingWidget: ratingBar,
            onRatingUpdate: model.updateRating,
            initialRating: (model.media.rating ?? 0).toDouble(),
          ),
        ],
      ),
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Center(
                    child: SizedBox(
                      width: MediaQuery.sizeOf(context).width,
                      height: MediaQuery.sizeOf(context).height,
                      child: model.isVideo
                        ? model.videoController == null
                          ? Container() : Chewie(controller: model.videoController!, key: ValueKey(model.index))
                        : LayoutBuilder(
                          builder: (context, constraints) => GestureDetector(
                            onDoubleTap: () => model.zoom(constraints),
                            child: InteractiveViewer(
                              maxScale: 5,
                              key: ValueKey(model.media),
                              transformationController: model.zoomController,
                              child: Image.file(services.files.find(model.media)),
                            ),
                          ),
                        ),
                    ),
                  ),
                  if (!model.isLeft) Align(
                    alignment: const Alignment(-0.95, 0.5),
                    child: DecoratedBox(
                      decoration: const ShapeDecoration(shape: CircleBorder(), color: Colors.black),
                      child: IconButton(
                        color: Colors.white,
                        iconSize: 48,
                        icon: const Icon(Icons.arrow_circle_left),
                        onPressed: model.isSwitching ? null : model.prev,
                      ),
                    ),
                  ),
                  if (!model.isRight) Align(
                    alignment: const Alignment(0.95, 0.5),
                    child: DecoratedBox(
                      decoration: const ShapeDecoration(shape: CircleBorder(), color: Colors.black),
                      child: IconButton(
                        color: Colors.white,
                        iconSize: 48,
                        icon: const Icon(Icons.arrow_circle_right),
                        onPressed: model.isSwitching ? null : model.next,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ExpansionTile(
             title: const Text("Tags"),
             children: [
                SizedBox(
                  height: 200,
                  child: SingleChildScrollView(
                    child: Wrap(
                      runSpacing: 8,
                      spacing: 8,
                      children: [
                        for (final tag in model.allTags)
                          FilterChip(
                            label: Text(tag.name),
                            onSelected: (value) => model.toggleTag(tag, isSelected: value),
                            selected: model.tags.contains(tag),
                          ),
                      ],
                    ),
                  ),
                ),
             ],
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    ),
  );
}
