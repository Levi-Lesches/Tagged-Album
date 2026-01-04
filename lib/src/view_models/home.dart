import "package:album/models.dart";
import "package:album/pages.dart";
import "package:album/services.dart";
import "package:album/widgets.dart";

import "view_model.dart";

class HomeModel extends ViewModel {
  List<Album> get albums => models.albums.albums;

  HomeModel() {
    models.albums.addListener(notifyListeners);
    editor.addListener(notifyListeners);
  }

  @override
  void dispose() {
    models.albums.removeListener(notifyListeners);
    editor.dispose();
    super.dispose();
  }

  Future<void> openAlbum(Album album) async =>
    router.goNamed(Routes.album, extra: album);

  Future<void> deleteAlbum(Album album) async {

    await models.albums.deleteAlbum(album);
  }

  final TextEditor editor = TextEditor(models.albums.createAlbum);
}
