import "package:drift/drift.dart";

import "file.dart";

extension type const TagID(int id) implements int { }

class Tags extends Table {
  IntColumn get id => integer()
    .autoIncrement()
    .map(TypeConverter.extensionType<TagID, int>())();

  TextColumn get name => text()();
}

class TaggedItems extends Table {
  IntColumn get mediaID => integer().references(MediaFiles, #id)
    .map(TypeConverter.extensionType<MediaID, int>())();

  IntColumn get tagID => integer().references(Tags, #id)
    .map(TypeConverter.extensionType<TagID, int>())();
}
