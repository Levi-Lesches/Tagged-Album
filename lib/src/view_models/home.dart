import "package:album/models.dart";
import "package:album/pages.dart";
import "package:album/services.dart";

import "view_model.dart";

class HomeModel extends ViewModel {
  List<Album> get albums => models.albums.albums;

  Future<void> openAlbum(Album album) async =>
    router.goNamed(Routes.album, extra: album);
}
