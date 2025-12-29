import "dart:io";

import "package:album/services.dart";
import "package:chewie/chewie.dart";
import "package:flutter/material.dart";

import "package:album/view_models.dart";
import "package:album/widgets.dart";
import "package:video_player/video_player.dart";

/// The home page.
class AlbumPage extends ReactiveWidget<AlbumModel> {
  final Album album;
  const AlbumPage(this.album);

  @override
  AlbumModel createModel() => AlbumModel(album);

  Widget getThumbnail(File file) {
    if (!file.existsSync()) {
      return const Icon(Icons.error);
    } else if (FilesService.isVideo(file)) {
      // return const Icon(Icons.movie);
      final controller = VideoPlayerController.file(file);
      final chewieController = ChewieController(
        videoPlayerController: controller,
        showControls: false,
        autoInitialize: true,
        autoPlay: true,
        looping: true,
      );
      return Chewie(controller: chewieController, key: ValueKey(file));
    } else {
      return Image.file(file);
    }
  }

  @override
  Widget build(BuildContext context, AlbumModel model) => Scaffold(
    appBar: AppBar(
      title: Text(model.album.name),
      actions: [
        IconButton(
          icon: const Icon(Icons.create_new_folder),
          onPressed: model.uploadFolder,
        ),
        IconButton(
          icon: const Icon(Icons.note_add),
          onPressed: model.uploadFiles,
        ),
      ],
    ),
    body: Center(
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5, mainAxisSpacing: 8, crossAxisSpacing: 8),
        itemBuilder: (context, index) {
          final file = model.getFile(index);
          final child = getThumbnail(file);
          return Material(
            elevation: 8,
            child: MenuAnchor(
              builder: (context, controller, _) => InkWell(
                onTap: () { },
                onSecondaryTap: controller.open,
                child: child,
              ),
              menuChildren: [
                ListTile(
                  title: const Text("Delete"),
                  onTap: () => model.deleteMedia(index),
                ),
              ],
            ),
          );
        },
        itemCount: model.media.length,
      ),
    ),
  );
}
