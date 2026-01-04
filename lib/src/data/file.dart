import "package:drift/drift.dart";

import "album.dart";

extension type Filename(String filename) implements String { }

class MediaFiles extends Table {
  TextColumn get filename => text()
    .map(TypeConverter.extensionType<Filename, String>())();

  @override
  Set<Column<Object>> get primaryKey => {filename};

  DateTimeColumn get createdAt => dateTime()
    .clientDefault(DateTime.now)();

  IntColumn get albumID => integer()
    .references(Albums, #id)
    .map(TypeConverter.extensionType<AlbumID, int>())();

  IntColumn get rating => integer()
    .nullable()();
}
