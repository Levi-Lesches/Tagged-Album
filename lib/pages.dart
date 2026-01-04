import "package:album/services.dart";
import "package:album/view_models.dart";
import "package:go_router/go_router.dart";
export "package:go_router/go_router.dart";

import "src/pages/album.dart";
import "src/pages/home.dart";
import "src/pages/media.dart";
import "src/pages/locked.dart";

/// Contains all the routes for this app.
class Routes {
  /// The route for the home page.
  static const locked = "/locked";
  static const home = "/";
  static const album = "/album";
  static const media = "/media";
}

/// The router for the app.
final router = GoRouter(
  initialLocation: Routes.locked,
  routes: [
    GoRoute(
      path: Routes.locked,
      name: Routes.locked,
      builder: (_, __) => LockedPage(),
    ),
    GoRoute(
      path: Routes.home,
      name: Routes.home,
      builder: (_, __) => HomePage(),
    ),
    GoRoute(
      path: Routes.album,
      name: Routes.album,
      builder: (_, state) => AlbumPage(state.extra! as Album),
      redirect: (_, state) => state.redirectIfNot<Album>(),
    ),
    GoRoute(
      path: Routes.media,
      name: Routes.media,
      redirect: (context, state) => state.redirectIfNot<MediaViewModel>(),
      builder: (context, state) => MediaPage(state.extra! as MediaViewModel),
    ),
  ],
);

extension on GoRouterState {
  String? redirectIfNot<T>() => extra! is T ? null : Routes.home;
}
