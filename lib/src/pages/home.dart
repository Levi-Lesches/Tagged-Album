import "package:flutter/material.dart";

import "package:album/view_models.dart";
import "package:album/widgets.dart";

class HomePage extends ReactiveWidget<HomeModel> {
  @override
  HomeModel createModel() => HomeModel();

  @override
  Widget build(BuildContext context, HomeModel model) => Scaffold(
    appBar: AppBar(
      title: const Text("Albums"),
      actions: [
        IconButton(
          icon: const Icon(Icons.important_devices),
          onPressed: model.import,
          tooltip: "Export",
        ),
        IconButton(
          icon: const Icon(Icons.save),
          onPressed: model.export,
          tooltip: "Export",
        ),
      ],
    ),
    body: ListView(
      children: [
        if (model.exportProgress case final double value)
          LinearProgressIndicator(value: value),
        for (final album in model.albums)
          MenuAnchor(
            builder: (context, controller, child) => ListTile(
              title: Text(album.name),
              onTap: () => model.openAlbum(album),
              onLongPress: controller.open,
            ),
            menuChildren: [
              MenuItemButton(
                onPressed: () => model.deleteAlbum(album),
                child: const Text("Delete"),
              ),
            ],
          ),
        if (model.editor.isEditing)
          CreateTextField(
            editor: model.editor,
            hint: "New Album",
          )
        else
          ListTile(
            title: const Text("New Album..."),
            onTap: model.editor.startEditing,
          ),
      ],
    ),
  );
}
