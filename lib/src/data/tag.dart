import "package:drift/drift.dart";
import "package:uuid/uuid.dart";

import "file.dart";

extension type TagID(String id) {
  TagID.unique() : id = const Uuid().v4();
}

class Tags extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
}

class TaggedItems extends Table {
  IntColumn get mediaID => integer().references(MediaFiles, #id)();
  IntColumn get tagID => integer().references(Tags, #id)();

}
