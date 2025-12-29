import "package:album/services.dart";
import "package:flutter/material.dart";

import "package:album/view_models.dart";
import "package:album/widgets.dart";

/// The home page.
class AlbumPage extends ReactiveWidget<AlbumModel> {
  final Album album;
  const AlbumPage(this.album);

  @override
  AlbumModel createModel() => AlbumModel(album);

  @override
  Widget build(BuildContext context, AlbumModel model) => Scaffold(
    appBar: AppBar(title: const Text("Album")),
    body: const Center(
      child: Column(
        children: [
          Text("You have pressed the button this many times"),
        ],
      ),
    ),
  );
}
