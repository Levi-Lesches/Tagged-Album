import "package:album/services.dart";
import "package:go_router/go_router.dart";
export "package:go_router/go_router.dart";

import "src/pages/album.dart";
import "src/pages/home.dart";

/// Contains all the routes for this app.
class Routes {
  /// The route for the home page.
  static const home = "/";
  static const album = "/album";
}

/// The router for the app.
final router = GoRouter(
  initialLocation: Routes.home,
  routes: [
    GoRoute(
      path: Routes.home,
      name: Routes.home,
      builder: (_, __) => HomePage(),
    ),
    GoRoute(
      path: Routes.album,
      name: Routes.album,
      builder: (_, state) => AlbumPage(state.extra! as Album),
      redirect: (_, state) => state.extra is Album ? null : Routes.home,
    ),
  ],
);
