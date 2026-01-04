import "package:album/services.dart";
import "package:drift_pagination/drift_pagination.dart";

import "model.dart";

class AlbumsModel extends DataModel {
  List<Album> albums = [];

  @override
  Future<void> init() async {
    albums = await services.database.getAlbums();
    notifyListeners();
  }

  Future<void> createAlbum(String name) async {
    final album = await services.database.createAlbum(name);
    albums.add(album);
    notifyListeners();
  }

  Future<void> updateAlbum(Album album) async {
    await services.database.updateAlbum(album);
    notifyListeners();
  }

  Future<void> deleteAlbum(Album album) async {
    final page = Pagination(limit: 100000000);
    final allMedia = await services.database.getAllMedia(album.id, page);
    for (final media in allMedia) {
      await services.files.deleteFile(media);
    }
    await services.database.deleteAlbum(album);
    albums.remove(album);
    notifyListeners();
  }
}
