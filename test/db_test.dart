import "dart:io";

import "package:album/data.dart";
import "package:test/test.dart";

// Avoids importing Flutter dependencies
import "package:album/src/services/database.dart";
import "package:album/src/services/database_utils.dart";

void main() => test("Tag matching", () async {
  const image1 = MediaFile(id: MediaID(1), filePath: Filename("image1.png"));
  const image2 = MediaFile(id: MediaID(2), filePath: Filename("image2.png"));
  const image3 = MediaFile(id: MediaID(3), filePath: Filename("image3.png"));

  const tag1 = Tag(id: TagID(1), name: "Indoors");
  const tag2 = Tag(id: TagID(2), name: "Smiling");

  final relations = [
    TaggedItem(mediaID: image1.id, tagID: tag1.id),
    TaggedItem(mediaID: image1.id, tagID: tag2.id),

    TaggedItem(mediaID: image2.id, tagID: tag2.id),

    TaggedItem(mediaID: image3.id, tagID: tag1.id),
    TaggedItem(mediaID: image3.id, tagID: tag2.id),
  ];

  final file = File("test_db.sql");
  if (file.existsSync()) await File("test_db.sql").delete();
  final db = AlbumDatabase("test_db.sql");
  for (final image in [image1, image2, image3]) {
    await db.addMedia(image.filePath);
  }

  for (final tag in [tag1, tag2]) {
    await db.createTag(tag.name);
  }

  for (final relation in relations) {
    await db.addTagToMedia(relation.tagID, relation.mediaID);
  }

  final both = await db.getMediaWithTags({tag1.id, tag2.id});
  expect(both.length, 2);
});
