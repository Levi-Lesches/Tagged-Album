import "dart:io";

import "package:album/data.dart";
import "package:drift_pagination/drift_pagination.dart";
import "package:test/test.dart";

// Avoids importing Flutter dependencies
import "package:album/src/services/database.dart";

void main() => test("Tag matching", () async {
  final file = File("test_db.sql");
  if (file.existsSync()) await File("test_db.sql").delete();
  final db = AlbumDatabase("test_db.sql");

  final album = await db.createAlbum("My Album");

  final image1 = await db.createMedia(album, Filename("image1.png"));
  final image2 = await db.createMedia(album, Filename("image2.png"));
  final image3 = await db.createMedia(album, Filename("image3.png"));

  final tag1 = await db.createTag(album, "Indoors");
  final tag2 = await db.createTag(album, "Smiling");

  await db.addTagToMedia(tag1, image1);
  await db.addTagToMedia(tag2, image1);

  await db.addTagToMedia(tag2, image2);

  await db.addTagToMedia(tag1, image3);
  await db.addTagToMedia(tag2, image3);

  final page = Pagination();
  final both = await db.queryMedia(
    albumID: album.id,
    tags: {tag1.id, tag2.id},
    notTags: {},
    page: page,
    minRating: 0,
    includeUnrated: true,
  );
  expect(both.length, 2);
});
