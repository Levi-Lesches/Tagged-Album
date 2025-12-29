import "package:album/data.dart";
import "package:drift/drift.dart";

import "../database.dart";

extension MediaUtils on AlbumDatabase {
  Future<MediaFile> createMedia(Album album, Filename filename) => managers.mediaFiles
      .createReturning((o) => o(albumID: album.id, filename: filename));

  Future<List<MediaFile>> getMediaWithTags(Album album, Set<TagID> tags) async {
    if (tags.isEmpty) throw ArgumentError("Cannot filter by an empty set");
    final numTags = taggedItems.tagID.count();
    final query = select(taggedItems)
      ..where((item) => item.tagID.isIn(tags))
      ..where((item) => item.albumID.equals(album.id));
    final query2 = query.join([
      innerJoin(mediaFiles, mediaFiles.filename.equalsExp(taggedItems.filename)),
    ]);
    query2
      ..addColumns([numTags])
      ..groupBy([mediaFiles.filename])
      ..orderBy([OrderingTerm.desc(mediaFiles.createdAt)]);
    return [
      for (final item in await query2.get())
        if (item.read(numTags) == tags.length)
          item.readTable(mediaFiles),
    ];
  }

  Future<List<MediaFile>> getMedia(Album album, {required int limit}) => managers.mediaFiles
    .filter((file) => file.albumID.id(album.id))
    .limit(limit)
    .orderBy((o) => o.createdAt.desc())
    .get();

  Future<void> deleteMedia(MediaFile file) => managers.mediaFiles
    .filter((f) => f.filename(file.filename)).delete();
}
