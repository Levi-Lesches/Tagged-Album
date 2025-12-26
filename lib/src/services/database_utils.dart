import "package:album/data.dart";
import "package:drift/drift.dart";

import "database.dart";

extension type TagID(int id) implements int { }
extension type MediaID(int id) implements int { }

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

  Future<List<MediaFile>> getImagesWithTag(TagID tagID) async {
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

  Future<Iterable<MediaFile>> getImagesWithTags(List<TagID> tags) async {
    if (tags.isEmpty) throw ArgumentError("Tags cannot be empty");
    final allQueries = [
      for (final tag in tags)
        (await getImagesWithTag(tag)).toSet(),
    ];
    return allQueries.first.intersectionAll(allQueries.sublist(1));
  }
}
