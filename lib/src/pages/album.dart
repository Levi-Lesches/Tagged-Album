import "dart:io";

import "package:album/data.dart";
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
        // IconButton(  // delete, rename, bulk add
        //   icon: const Icon(Icons.label),
        //   tooltip: "Manage tags",
        // ),
        IconButton(
          icon: const Icon(Icons.create_new_folder),
          onPressed: model.uploadFolder,
          tooltip: "Upload folder",
        ),
        IconButton(
          icon: const Icon(Icons.note_add),
          onPressed: model.uploadFiles,
          tooltip: "Upload file(s)",
        ),
      ],
    ),
    body: Center(
      child: Column(
        children: [
          Row(
            children: [
              const SizedBox(width: 24),
              Expanded(
                child: SearchAnchor.bar(
                  searchController: model.searchController,
                  barHintText: "Search",
                  onSubmitted: (_) => model.search(),
                  suggestionsBuilder: (context, controller) => [
                    for (final tag in model.suggestedTags)
                      ListTile(
                        title: Text(tag.name),
                        onTap: () => model.updateSearchTag(tag),
                      ),
                    ListTile(
                      leading: const Icon(Icons.new_label),
                      title: const Text("Create new tag"),
                      subtitle: Text(controller.text.lastWord),
                      onTap: () async {
                        final tag = await model.tagsModel.createTag(controller.text.lastWord);
                        model.updateSearchTag(tag);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: model.search,
              ),
              const SizedBox(width: 24),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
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
        ],
      ),
    ),
  );
}
