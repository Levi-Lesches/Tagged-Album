import "package:album/pages.dart";
import "package:album/services.dart";
import "package:flutter/material.dart";

import "package:album/view_models.dart";
import "package:album/widgets.dart";
import "package:flutter_rating_bar/flutter_rating_bar.dart";

/// The home page.
class AlbumPage extends ReactiveWidget<AlbumModel> {
  final Album album;
  const AlbumPage(this.album);

  @override
  AlbumModel createModel() => AlbumModel(album);

  Widget getThumbnail(AlbumModel model, MediaFile media) {
    final file = services.files.find(media);
    if (!file.existsSync()) {
      return const Icon(Icons.error);
    } else if (services.files.isVideo(file)) {
      return FutureBuilder(
        future: services.files.getThumbnailFor(file),
        builder: (context, snapshot) {
          const loading = Center(child: CircularProgressIndicator());
          if (snapshot.hasData) {
            final data = snapshot.data;
            if (data == null) return loading;
            return LayoutBuilder(
              key: ValueKey(media),
              builder: (context, constraints) => Stack(
                alignment: Alignment.center,
                children: [
                  Image.memory(data),
                  DecoratedBox(
                    decoration: const ShapeDecoration(shape: CircleBorder(), color: Colors.black),
                    child: Icon(Icons.play_circle, size: constraints.maxHeight * 0.33),
                  ),
                ],
              ),
            );
          } else if (snapshot.hasError) {
            return const Center(child: Icon(Icons.error));
          } else {
            return loading;
          }
        },
      );
    } else {
      return Image.file(file);
    }
  }

  Widget tagChip(BuildContext context, AlbumModel model, Tag tag) => MenuAnchor(
    menuChildren: [
      MenuItemButton(child: const Text("Bulk Add"), onPressed: () => model.bulkAdd(tag)),
      MenuItemButton(
        child: const Text("Delete"),
        onPressed: () => context.delete(tag.name, () => model.tagsModel.deleteTag(tag)),
      ),
    ],
    builder: (context, controller, child) => GestureDetector(
      onSecondaryTap: () => controller.open(),
      onLongPress: () => controller.open(),
      child: ChoiceChip(
        label: Text(tag.name),
        onSelected: (value) => model.toggleTag(tag),
        selected: model.query.contains(tag) || model.negatedQuery.contains(tag),
        showCheckmark: false,
        avatar: model.negatedQuery.contains(tag)
          ? const Icon(Icons.remove_circle)
          : model.query.contains(tag)
            ? const Icon(Icons.check) : null,
      ),
    ),
  );

  @override
  Widget build(BuildContext context, AlbumModel model) => Scaffold(
    appBar: AppBar(
      title: Text(model.album.name),
      actions: [
       IconButton(
          icon: const Icon(Icons.shuffle),
          onPressed: model.shuffle,
          tooltip: "Shuffle",
        ),
        IconButton(
          icon: const Icon(Icons.label_off),
          onPressed: model.showUntagged,
          tooltip: "Show untagged",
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
    body: SafeArea(
      child: Column(
        children: [
          if (model.uploadProgress case final double value)
            LinearProgressIndicator(value: value),
          const SizedBox(height: 12),
          ExpansionTile(
            title: const Text("Options"),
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
              )
              else Wrap(
                runSpacing: 8,
                spacing: 8,
                children: [
                  for (final tag in model.tagsModel.sorted)
                    tagChip(context, model, tag),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: model.clearSearch,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RatingBar(
                    onRatingUpdate: model.updateMinRating,
                    ratingWidget: ratingBar,
                    initialRating: model.minRating.toDouble(),
                    itemSize: 32,
                    itemPadding: const EdgeInsetsGeometry.all(2),
                  ),
                  const SizedBox(width: 8),
                  const SizedBox(
                    height: 24,
                    child: VerticalDivider(color: Colors.white),
                  ),
                  const SizedBox(width: 8),
                  const Text("Include unrated?"),
                  Checkbox(
                    value: model.includeUnrated,
                    onChanged: model.updateUnrated,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle),
                    onPressed: () => model.updatePerRow(model.numPerRow - 1),
                  ),
                  Text("Count: ${model.numPerRow}"),
                  IconButton(
                    icon: const Icon(Icons.add_circle),
                    onPressed: () => model.updatePerRow(model.numPerRow + 1),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: CreateTextField(editor: model.tagEditor, hint: "New tag"),
              ),
            ],
          ),
          const Divider(),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              cacheExtent: 1000,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: model.numPerRow, mainAxisSpacing: 8, crossAxisSpacing: 8),
              itemBuilder: (context, index) => Material(
                  shape: model.bulkMedia.contains(model.media[index])
                    ? BoxBorder.all(width: 5, color: Colors.blueGrey) : null,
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
                      onLongPress: controller.open,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          getThumbnail(model, model.media[index]),
                          Positioned(
                            bottom: 10, right: 10,
                            child: RatingBarIndicator(
                              itemBuilder: (context, index) => const Icon(Icons.star, color: Colors.amber,),
                              rating: (model.media[index].rating ?? 0).toDouble(),
                              itemSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    menuChildren: [
                      ListTile(
                        title: const Text("Delete"),
                        onTap: () => context.delete("this media", () => model.deleteMedia(index)),
                      ),
                    ],
                  ),
                ),
              itemCount: model.media.length,
            ),
          ),
          OutlinedButton(
            onPressed: model.loadMore,
            child: const Text("Load More"),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}
