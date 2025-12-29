import "dart:io";

import "package:album/pages.dart";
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

  Widget getThumbnail(MediaFile media, File file) {
    if (!file.existsSync()) {
      return const Icon(Icons.error);
    } else if (services.files.isVideo(media)) {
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

  Widget tagChip(AlbumModel model, Tag tag) => MenuAnchor(
    menuChildren: [
      ListTile(title: const Text("Bulk Add"), onTap: () => model.bulkAdd(tag)),
      ListTile(title: const Text("Delete"), onTap: () => model.tagsModel.deleteTag(tag)),
    ],
    builder: (context, controller, child) => GestureDetector(
      onSecondaryTap: () => controller.open(),
      child: FilterChip(
        label: Text(tag.name),
        onSelected: (value) => model.toggleTag(tag),
        selected: model.query.contains(tag),
      ),
    ),
  );

  @override
  Widget build(BuildContext context, AlbumModel model) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        icon: const Icon(Icons.home),
        onPressed: () => router.go(Routes.home),
      ),
      title: Text(model.album.name),
      actions: [
        MenuAnchor(
          consumeOutsideTap: true,
          menuChildren: [
            for (final tag in model.allTags)
              SizedBox(
                width: 200,
                child: ListTile(
                  title: Text(tag.name),
                  onTap: () => model.bulkAdd(tag),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => model.tagsModel.deleteTag(tag),
                    tooltip: "Delete tag",
                  ),
                ),
              ),
          ],
          builder: (context, controller, _) => IconButton(  // delete, rename, bulk add
            icon: const Icon(Icons.label),
            onPressed: () => controller.isOpen ? controller.close() : controller.open(),
            tooltip: "Manage tags",
          ),
        ),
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
    body: Column(
      children: [
        if (model.isBulkAdding) Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Text(
                "Adding '${model.bulkAdding?.name}' to ${model.bulkMedia.length} files",
                style: context.textTheme.titleMedium,
              ),
              const Spacer(),
              OutlinedButton(
                onPressed: model.cancelBulkAdd,
                child: const Text("Cancel"),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: model.finishBulkAdd,
                child: const Text("Done"),
              ),
            ],
          ),
        ) else
        Wrap(
          runSpacing: 8,
          spacing: 8,
          children: [
            for (final tag in model.allTags)
              tagChip(model, tag),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: CreateTextField(editor: model.tagEditor, hint: "New tag"),
        ),
        const Divider(),
        // Row(
        //   children: [
        //     const SizedBox(width: 24),
        //     Expanded(
        //       child: SearchAnchor.bar(
        //         shrinkWrap: true,
        //         searchController: model.searchController,
        //         barHintText: "Search",
        //         onSubmitted: (_) => model.search(),
        //         suggestionsBuilder: (context, controller) => [
        //           for (final tag in model.suggestedTags)
        //             ListTile(
        //               title: Text(tag.name),
        //               onTap: () => model.updateSearchTag(tag),
        //               trailing: IconButton(
        //                 icon: const Icon(Icons.delete),
        //                 onPressed: () async {
        //                   controller.closeView(controller.text);
        //                   await model.tagsModel.deleteTag(tag);
        //                 },
        //               ),
        //             ),
        //           if (controller.text.isNotEmpty && !model.allTags.any((tag) => tag.name == model.lastWord))
        //             ListTile(
        //               leading: const Icon(Icons.new_label),
        //               title: const Text("Create new tag"),
        //               subtitle: Text(model.lastWord),
        //               onTap: () async {
        //                 final tag = await model.tagsModel.createTag(model.lastWord);
        //                 model.updateSearchTag(tag);
        //               },
        //             ),
        //         ],
        //       ),
        //     ),
        //     const SizedBox(width: 24),
        //     IconButton(
        //       icon: const Icon(Icons.search),
        //       onPressed: model.search,
        //     ),
        //     const SizedBox(width: 16),
        //     IconButton(
        //       icon: const Icon(Icons.close),
        //       onPressed: model.clearSearch,
        //     ),
        //     const SizedBox(width: 24),
        //   ],
        // ),

        const SizedBox(height: 16),

        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5, mainAxisSpacing: 8, crossAxisSpacing: 8),
            itemBuilder: (context, index) {
              final file = model.getFile(index);
              final child = getThumbnail(model.media[index], file);
              return Material(
                shape: model.bulkMedia.contains(model.media[index])
                  ? BoxBorder.all(width: 5) : null,
                elevation: 8,
                child: MenuAnchor(
                  builder: (context, controller, _) => InkWell(
                    onTap: model.isBulkAdding
                      ? () => model.toggleBulkMedia(model.media[index])
                      : () => router.pushNamed(
                        Routes.media,
                        extra: MediaViewModel(
                          albumModel: model,
                          gallery: model.media,
                          index: index,
                        ),
                      ),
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
        OutlinedButton(
          onPressed: model.loadMore,
          child: const Text("Load More"),
        ),
      ],
    ),
  );
}
