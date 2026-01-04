import "package:album/data.dart";
import "package:drift/drift.dart";
import "package:drift_pagination/drift_pagination.dart";

import "../database.dart";

extension MediaUtils on AlbumDatabase {
  Future<MediaFile> createMedia(Album album, Filename filename) => managers.mediaFiles
      .createReturning((o) => o(albumID: album.id, filename: filename));

  Future<MediaFile> getMedia(Filename filename) =>
    managers.mediaFiles.filter((i) => i.filename(filename)).getSingle();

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

  Future<void> updateMedia(Filename filename, MediaFile value) =>
    managers.mediaFiles.replace(value);

  Future<List<MediaFile>> getAllMedia(AlbumID albumID, Pagination page) => queryMedia(
    albumID: albumID,
    includeUnrated: true,
    minRating: 0,
    notTags: {},
    tags: {},
    page: page,
  );

  Future<List<MediaFile>> queryMedia({
    required AlbumID albumID,
    required Set<TagID> tags,
    required Set<TagID> notTags,
    required int minRating,
    required bool includeUnrated,
    required Pagination page,
    bool random = false,
  }) async {
    final query = select(mediaFiles)
      ..where((item) => item.albumID.equals(albumID));
    if (includeUnrated) {
      query.where((item) => item.rating.isNull() | item.rating.isBiggerThanValue(minRating));
    } else {
      query.where((item) => item.rating.isBiggerOrEqualValue(minRating));
    }
    for (final tagID in tags) {
      final hasTag = select(taggedItems)
        ..where((item) => item.tagID.equals(tagID))
        ..where((item) => item.filename.equalsExp(mediaFiles.filename));
      query.where((item) => existsQuery(hasTag));
    }
    for (final tagID in notTags) {
      final hasTag = select(taggedItems)
        ..where((item) => item.tagID.equals(tagID))
        ..where((item) => item.filename.equalsExp(mediaFiles.filename));
      query.where((item) => notExistsQuery(hasTag));
    }
    if (random) {
      query.orderBy([(_) => OrderingTerm.random()]);
    }
    return query.paginate(page).get();
  }
}
