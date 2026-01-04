import "dart:async";

import "package:flutter/foundation.dart";
import "package:flutter/material.dart";

import "package:album/models.dart";
import "package:album/pages.dart";
import "package:album/services.dart";
import "package:video_player_media_kit/video_player_media_kit.dart";

void main() => runZonedGuarded(
  () async {
    WidgetsFlutterBinding.ensureInitialized();
    await services.init();
    await models.init();
    await models.initFromOthers();
    if (!kDebugMode) VideoPlayerMediaKit.ensureInitialized(windows: true, android: true);
    runApp(const AlbumApp());
  },
  (error, stack) {
    if (error.toString().contains("init() has not been implemented")) {
      // ignore
    } else {
      Error.throwWithStackTrace(error, stack);
    }
  },
);


/// The main app widget.
class AlbumApp extends StatelessWidget {
  /// A const constructor.
  const AlbumApp();

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: "Flutter Demo",
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.dark(
        surface: const Color(0xff101010),
        secondary: Colors.blue.shade800,
      ),
    ),
    routerConfig: router,
  );
}
