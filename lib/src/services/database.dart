import "package:album/data.dart";
import "package:drift/drift.dart";
import "package:drift_flutter/drift_flutter.dart";

part "database.g.dart";

@DriftDatabase(tables: [MediaFiles, Tags, TaggedItems])
class AlbumDatabase extends _$AlbumDatabase {
  AlbumDatabase() : super(_openDatabase());

  static QueryExecutor _openDatabase() => driftDatabase(
    name: "album",
  );

  @override
  int get schemaVersion => 1;
}
