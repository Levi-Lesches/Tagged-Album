import "package:album/data.dart";
import "package:drift/drift.dart";

import "../database.dart";

extension TagsUtils on AlbumDatabase {
  Future<Tag> createTag(Album album, String name) => managers.tags
    .createReturning((o) => o(albumID: album.id, name: name));

  Future<void> addTagToMedia(Tag tag, MediaFile media) => managers.taggedItems
    .createReturning((o) => o(albumID: media.albumID, filename: media.filename, tagID: tag.id));

  Future<void> removeTagFromMedia(Tag tag, MediaFile media) async {
    final query = delete(taggedItems)
      ..where((otherTag) => otherTag.filename.equals(media.filename) & otherTag.tagID.equals(tag.id));
    await query.go();
  }

  Future<Set<Tag>> getTags(AlbumID album) async {
    final tags = await managers.tags.filter((tag) => tag.albumID.id(album)).get();
    return tags.toSet();
  }
}
