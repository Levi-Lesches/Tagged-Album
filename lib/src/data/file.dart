import "package:drift/drift.dart";

extension type const MediaID(int id) implements int { }
extension type const Filename(String filename) { }

class MediaFiles extends Table {
  IntColumn get id => integer().autoIncrement()
    .map(TypeConverter.extensionType<MediaID, int>())();
  TextColumn get filePath => text()
    .map(TypeConverter.extensionType<Filename, String>())();
}
