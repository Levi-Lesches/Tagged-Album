import "package:album/data.dart";
import "package:drift/drift.dart";

extension type const TagID(int id) implements int { }

class Tags extends Table {
  IntColumn get id => integer()
    .autoIncrement()
    .map(TypeConverter.extensionType<TagID, int>())();

  TextColumn get name => text()();

  IntColumn get albumID => integer()
    .references(Albums, #id)
    .map(TypeConverter.extensionType<AlbumID, int>())();
}

class TaggedItems extends Table {
  TextColumn get filename => text()
    .references(MediaFiles, #filename)
    .map(TypeConverter.extensionType<Filename, String>())();

  IntColumn get tagID => integer()
    .references(Tags, #id)
    .map(TypeConverter.extensionType<TagID, int>())();

  IntColumn get albumID => integer()
    .references(Albums, #id)
    .map(TypeConverter.extensionType<AlbumID, int>())();
}
