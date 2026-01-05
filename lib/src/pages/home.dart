import "package:album/pages.dart";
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
          icon: const Icon(Icons.lock),
          onPressed: () => router.go(Routes.locked),
          tooltip: "Lock",
        ),
        IconButton(
          icon: const Icon(Icons.important_devices),
          onPressed: () => import(context, model),
          tooltip: "Export",
        ),
        IconButton(
          icon: const Icon(Icons.save),
          onPressed: () => export(context, model),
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
                onPressed: () => context.delete(album.name, () => model.deleteAlbum(album)),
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

  Future<void> export(BuildContext context, HomeModel model) async {
    const dbOnly = "Just the database";
    const allFiles = "Everything";
    final result = await context.confirm("What to Export", [dbOnly, allFiles]);
    switch (result) {
      case null: return;
      case dbOnly: await model.exportDb();
      case allFiles: await model.exportAll();
    }
  }

  Future<void> import(BuildContext context, HomeModel model) async {
    const dbOnly = "Just the database";
    const allFiles = "Everything";
    final result = await context.confirm("What to Import", [dbOnly, allFiles]);
    switch (result) {
      case null: return;
      case dbOnly: await model.importDb();
      case allFiles: await model.importAll();
    }
  }
}
