import "package:album/services.dart";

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
    await services.database.deleteAlbum(album);
    albums.remove(album);
    notifyListeners();
  }
}
