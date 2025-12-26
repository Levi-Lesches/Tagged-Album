import "package:album/data.dart";
import "package:drift/drift.dart";

import "database.dart";

extension DatabaseUtils on AlbumDatabase {
  Future<void> addMedia(MediaFile file) =>
    into(mediaFiles).insert(file);

  Future<void> createTag(Tag tag) =>
    into(tags).insert(tag);

  Future<void> addTagToMedia(TagID tagID, MediaID mediaID) async {
    final item = TaggedItem(mediaID: mediaID, tagID: tagID);
    await into(taggedItems).insert(item);
  }

  Future<void> removeTagFromMedia(TagID tagID, MediaID mediaID) async {
    final query = delete(taggedItems)
      ..where((tag) => tag.mediaID.equals(mediaID) & tag.tagID.equals(tagID));
    await query.go();
  }

  Future<Iterable<MediaFile>> getMediaWithTags(Set<TagID> tags) async {
    if (tags.isEmpty) throw ArgumentError("Cannot filter by an empty set");
    final numTags = taggedItems.tagID.count();
    final query = select(taggedItems)
      ..where((item) => item.tagID.isIn(tags));
    final query2 = query.join([
      innerJoin(mediaFiles, mediaFiles.id.equalsExp(taggedItems.mediaID)),
    ]);
    query2.addColumns([numTags]);
    query2.groupBy([mediaFiles.id]);
    return [
      for (final item in await query2.get())
        if (item.read(numTags) == tags.length)
          item.readTable(mediaFiles),
    ];
  }
}
