import "package:drift/drift.dart";
import "package:uuid/uuid.dart";

extension type MediaID(String id) {
  MediaID.unique() : id = const Uuid().v4();
}

class MediaFiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get filePath => text()();
}
