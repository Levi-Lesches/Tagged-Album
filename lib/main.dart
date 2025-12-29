import "package:flutter/foundation.dart";
import "package:flutter/material.dart";

import "package:album/models.dart";
import "package:album/pages.dart";
import "package:album/services.dart";
import "package:video_player_media_kit/video_player_media_kit.dart";

Future<void> main() async {
  await services.init();
  await models.init();
  await models.initFromOthers();
  if (!kDebugMode) VideoPlayerMediaKit.ensureInitialized(windows: true, android: true);
  runApp(const AlbumApp());
}

/// The main app widget.
class AlbumApp extends StatelessWidget {
  /// A const constructor.
  const AlbumApp();

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: "Flutter Demo",
    theme: ThemeData(
      useMaterial3: true,
    ),
    routerConfig: router,
  );
}
