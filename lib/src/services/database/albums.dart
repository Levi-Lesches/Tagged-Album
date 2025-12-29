import "../database.dart";

extension AlbumsUtils on AlbumDatabase {
  Future<Album> createAlbum(String name) => managers.albums
    .createReturning((o) => o(name: name));
}
