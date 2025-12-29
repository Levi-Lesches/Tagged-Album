import "package:drift/drift.dart";

extension type AlbumID(int id) implements int { }

class Albums extends Table {
  IntColumn get id => integer().autoIncrement()
    .map(TypeConverter.extensionType<AlbumID, int>())();

  TextColumn get name => text()();
}
