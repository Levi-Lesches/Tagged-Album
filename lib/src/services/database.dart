import "dart:io";

import "package:album/data.dart";
import "package:drift/drift.dart";
import "package:drift/native.dart";
// import "package:drift_flutter/drift_flutter.dart";

part "database.g.dart";

@DriftDatabase(tables: [MediaFiles, Tags, TaggedItems])
class AlbumDatabase extends _$AlbumDatabase {
  AlbumDatabase(String name) : super(_openDatabase(name));

  static QueryExecutor _openDatabase(String name) => NativeDatabase(
    File(name),
    // logStatements: true,
    // name: "album",
  );

  @override
  int get schemaVersion => 1;
}
