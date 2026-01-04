import "package:album/data.dart";
import "package:album/services.dart";
import "package:drift/drift.dart";
import "package:drift/native.dart";

export "database/albums.dart";
export "database/media.dart";
export "database/tags.dart";

part "database.g.dart";

@DriftDatabase(tables: [MediaFiles, Tags, TaggedItems, Albums])
class AlbumDatabase extends _$AlbumDatabase {
  AlbumDatabase(String name) : super(_openDatabase(name));

  static QueryExecutor _openDatabase(String name) => LazyDatabase(
    () => NativeDatabase(services.files.dbFile),
    // logStatements: true,
    // name: "album",
  );

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(mediaFiles, mediaFiles.rating);
      }
    },
  );

  @override
  int get schemaVersion => 2;
}
