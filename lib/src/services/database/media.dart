import "package:album/data.dart";
import "package:drift/drift.dart";
import "package:drift_pagination/drift_pagination.dart";

import "../database.dart";

extension MediaUtils on AlbumDatabase {
  Future<MediaFile> createMedia(Album album, Filename filename) => managers.mediaFiles
      .createReturning((o) => o(albumID: album.id, filename: filename));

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

  Future<List<MediaFile>> queryMedia(AlbumID albumID, Set<TagID> tags, Set<TagID> notTags, Pagination page) async {
    final query1 = select(mediaFiles)
      ..where((item) => item.albumID.equals(albumID));
    for (final tagID in tags) {
      final hasTag = select(taggedItems)
        ..where((item) => item.tagID.equals(tagID))
        ..where((item) => item.filename.equalsExp(mediaFiles.filename));
      query1.where((item) => existsQuery(hasTag));
    }
    for (final tagID in notTags) {
      final hasTag = select(taggedItems)
        ..where((item) => item.tagID.equals(tagID))
        ..where((item) => item.filename.equalsExp(mediaFiles.filename));
      query1.where((item) => notExistsQuery(hasTag));
    }
    return query1.paginate(page).get();
  }
}
