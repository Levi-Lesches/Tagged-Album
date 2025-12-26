import "package:drift/drift.dart";

import "database.dart";

extension DatabaseUtils on AlbumDatabase {
  Future<void> addTag(int tagID, int mediaID) async {
    final item = TaggedItem(mediaID: mediaID, tagID: tagID);
    await into(taggedItems).insert(item);
  }

  Future<void> removeTag(int tagID, int mediaID) async {
    final query = delete(taggedItems);
    query.where((tag) => tag.mediaID.equals(mediaID) & tag.tagID.equals(tagID));
    await query.go();
  }

  Future<List<MediaFile>> getImagesWithTag(int tagID) async {
    final query = select(taggedItems)
      ..where((item) => item.tagID.equals(tagID));
    final query2 = query.join([
      innerJoin(mediaFiles, mediaFiles.id.equalsExp(taggedItems.mediaID)),
    ]);
    return [
      for (final item in await query2.get())
        item.readTable(mediaFiles),
    ];
  }
}
