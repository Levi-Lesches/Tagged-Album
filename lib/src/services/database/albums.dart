import "../database.dart";

extension AlbumsUtils on AlbumDatabase {
  Future<Album> createAlbum(String name) => managers.albums
    .createReturning((o) => o(name: name));

  Future<List<Album>> getAlbums() => managers.albums.get();

  Future<void> updateAlbum(Album album) => managers.albums.replace(album);

  Future<void> deleteAlbum(Album album) => managers.albums
    .filter((f) => f.id(album.id))
    .delete();
}
