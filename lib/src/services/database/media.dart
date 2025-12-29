import "package:album/data.dart";
import "package:drift/drift.dart";
import "package:drift_pagination/drift_pagination.dart";

import "../database.dart";

extension MediaUtils on AlbumDatabase {
  Future<MediaFile> createMedia(Album album, Filename filename) => managers.mediaFiles
      .createReturning((o) => o(albumID: album.id, filename: filename));

  Future<List<MediaFile>> getMediaWithTags(Album album, Set<TagID> tags, Pagination page) async {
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
    final query3 = query2.paginate((row) => row, page);
    return [
      for (final item in await query3.get())
        if (item.read(numTags) == tags.length)
          item.readTable(mediaFiles),
    ];
  }

  Future<List<MediaFile>> getMedia(Album album, {required int limit, required Pagination page}) async {
    final query = select(mediaFiles)
      ..where((file) => file.albumID.equals(album.id))
      ..orderBy([(file) => OrderingTerm.desc(file.createdAt)]);
    final query2 = query.paginate(page);
    return (await query2.get()).items;
  }

  Future<void> deleteMedia(MediaFile file) => managers.mediaFiles
    .filter((f) => f.filename(file.filename)).delete();

  Future<Set<Tag>> getTagsForMedia(MediaFile file) async {
    final query1 = select(taggedItems)
      ..where((relation) => relation.filename.equals(file.filename));
    final query2 = query1
      .join([innerJoin(tags, tags.id.equalsExp(taggedItems.tagID))]);
    return {
      for (final result in await query2.get())
        result.readTable(tags),
    };
  }
}
