// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $MediaFilesTable extends MediaFiles
    with TableInfo<$MediaFilesTable, MediaFile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaFilesTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<MediaID, int> id =
      GeneratedColumn<int>('id', aliasedName, false,
              hasAutoIncrement: true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              defaultConstraints: GeneratedColumn.constraintIsAlways(
                  'PRIMARY KEY AUTOINCREMENT'))
          .withConverter<MediaID>($MediaFilesTable.$converterid);
  @override
  late final GeneratedColumnWithTypeConverter<Filename, String> filePath =
      GeneratedColumn<String>('file_path', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<Filename>($MediaFilesTable.$converterfilePath);
  @override
  List<GeneratedColumn> get $columns => [id, filePath];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_files';
  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaFile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaFile(
      id: $MediaFilesTable.$converterid.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!),
      filePath: $MediaFilesTable.$converterfilePath.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_path'])!),
    );
  }

  @override
  $MediaFilesTable createAlias(String alias) {
    return $MediaFilesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MediaID, int, int> $converterid =
      TypeConverter.extensionType<MediaID, int>();
  static JsonTypeConverter2<Filename, String, String> $converterfilePath =
      TypeConverter.extensionType<Filename, String>();
}

class MediaFile extends DataClass implements Insertable<MediaFile> {
  final MediaID id;
  final Filename filePath;
  const MediaFile({required this.id, required this.filePath});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['id'] = Variable<int>($MediaFilesTable.$converterid.toSql(id));
    }
    {
      map['file_path'] =
          Variable<String>($MediaFilesTable.$converterfilePath.toSql(filePath));
    }
    return map;
  }

  MediaFilesCompanion toCompanion(bool nullToAbsent) {
    return MediaFilesCompanion(
      id: Value(id),
      filePath: Value(filePath),
    );
  }

  factory MediaFile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaFile(
      id: $MediaFilesTable.$converterid
          .fromJson(serializer.fromJson<int>(json['id'])),
      filePath: $MediaFilesTable.$converterfilePath
          .fromJson(serializer.fromJson<String>(json['filePath'])),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>($MediaFilesTable.$converterid.toJson(id)),
      'filePath': serializer
          .toJson<String>($MediaFilesTable.$converterfilePath.toJson(filePath)),
    };
  }

  MediaFile copyWith({MediaID? id, Filename? filePath}) => MediaFile(
        id: id ?? this.id,
        filePath: filePath ?? this.filePath,
      );
  MediaFile copyWithCompanion(MediaFilesCompanion data) {
    return MediaFile(
      id: data.id.present ? data.id.value : this.id,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaFile(')
          ..write('id: $id, ')
          ..write('filePath: $filePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, filePath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaFile &&
          other.id == this.id &&
          other.filePath == this.filePath);
}

class MediaFilesCompanion extends UpdateCompanion<MediaFile> {
  final Value<MediaID> id;
  final Value<Filename> filePath;
  const MediaFilesCompanion({
    this.id = const Value.absent(),
    this.filePath = const Value.absent(),
  });
  MediaFilesCompanion.insert({
    this.id = const Value.absent(),
    required Filename filePath,
  }) : filePath = Value(filePath);
  static Insertable<MediaFile> custom({
    Expression<int>? id,
    Expression<String>? filePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (filePath != null) 'file_path': filePath,
    });
  }

  MediaFilesCompanion copyWith(
      {Value<MediaID>? id, Value<Filename>? filePath}) {
    return MediaFilesCompanion(
      id: id ?? this.id,
      filePath: filePath ?? this.filePath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>($MediaFilesTable.$converterid.toSql(id.value));
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(
          $MediaFilesTable.$converterfilePath.toSql(filePath.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaFilesCompanion(')
          ..write('id: $id, ')
          ..write('filePath: $filePath')
          ..write(')'))
        .toString();
  }
}

class $TagsTable extends Tags with TableInfo<$TagsTable, Tag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<TagID, int> id = GeneratedColumn<
              int>('id', aliasedName, false,
          hasAutoIncrement: true,
          type: DriftSqlType.int,
          requiredDuringInsert: false,
          defaultConstraints:
              GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'))
      .withConverter<TagID>($TagsTable.$converterid);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags';
  @override
  VerificationContext validateIntegrity(Insertable<Tag> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Tag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tag(
      id: $TagsTable.$converterid.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TagID, int, int> $converterid =
      TypeConverter.extensionType<TagID, int>();
}

class Tag extends DataClass implements Insertable<Tag> {
  final TagID id;
  final String name;
  const Tag({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['id'] = Variable<int>($TagsTable.$converterid.toSql(id));
    }
    map['name'] = Variable<String>(name);
    return map;
  }

  TagsCompanion toCompanion(bool nullToAbsent) {
    return TagsCompanion(
      id: Value(id),
      name: Value(name),
    );
  }

  factory Tag.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tag(
      id: $TagsTable.$converterid
          .fromJson(serializer.fromJson<int>(json['id'])),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>($TagsTable.$converterid.toJson(id)),
      'name': serializer.toJson<String>(name),
    };
  }

  Tag copyWith({TagID? id, String? name}) => Tag(
        id: id ?? this.id,
        name: name ?? this.name,
      );
  Tag copyWithCompanion(TagsCompanion data) {
    return Tag(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tag(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tag && other.id == this.id && other.name == this.name);
}

class TagsCompanion extends UpdateCompanion<Tag> {
  final Value<TagID> id;
  final Value<String> name;
  const TagsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  TagsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<Tag> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  TagsCompanion copyWith({Value<TagID>? id, Value<String>? name}) {
    return TagsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>($TagsTable.$converterid.toSql(id.value));
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $TaggedItemsTable extends TaggedItems
    with TableInfo<$TaggedItemsTable, TaggedItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaggedItemsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<MediaID, int> mediaID =
      GeneratedColumn<int>('media_i_d', aliasedName, false,
              type: DriftSqlType.int,
              requiredDuringInsert: true,
              defaultConstraints: GeneratedColumn.constraintIsAlways(
                  'REFERENCES media_files (id)'))
          .withConverter<MediaID>($TaggedItemsTable.$convertermediaID);
  @override
  late final GeneratedColumnWithTypeConverter<TagID, int> tagID =
      GeneratedColumn<int>('tag_i_d', aliasedName, false,
              type: DriftSqlType.int,
              requiredDuringInsert: true,
              defaultConstraints:
                  GeneratedColumn.constraintIsAlways('REFERENCES tags (id)'))
          .withConverter<TagID>($TaggedItemsTable.$convertertagID);
  @override
  List<GeneratedColumn> get $columns => [mediaID, tagID];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tagged_items';
  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  TaggedItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaggedItem(
      mediaID: $TaggedItemsTable.$convertermediaID.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}media_i_d'])!),
      tagID: $TaggedItemsTable.$convertertagID.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tag_i_d'])!),
    );
  }

  @override
  $TaggedItemsTable createAlias(String alias) {
    return $TaggedItemsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MediaID, int, int> $convertermediaID =
      TypeConverter.extensionType<MediaID, int>();
  static JsonTypeConverter2<TagID, int, int> $convertertagID =
      TypeConverter.extensionType<TagID, int>();
}

class TaggedItem extends DataClass implements Insertable<TaggedItem> {
  final MediaID mediaID;
  final TagID tagID;
  const TaggedItem({required this.mediaID, required this.tagID});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['media_i_d'] =
          Variable<int>($TaggedItemsTable.$convertermediaID.toSql(mediaID));
    }
    {
      map['tag_i_d'] =
          Variable<int>($TaggedItemsTable.$convertertagID.toSql(tagID));
    }
    return map;
  }

  TaggedItemsCompanion toCompanion(bool nullToAbsent) {
    return TaggedItemsCompanion(
      mediaID: Value(mediaID),
      tagID: Value(tagID),
    );
  }

  factory TaggedItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaggedItem(
      mediaID: $TaggedItemsTable.$convertermediaID
          .fromJson(serializer.fromJson<int>(json['mediaID'])),
      tagID: $TaggedItemsTable.$convertertagID
          .fromJson(serializer.fromJson<int>(json['tagID'])),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'mediaID': serializer
          .toJson<int>($TaggedItemsTable.$convertermediaID.toJson(mediaID)),
      'tagID': serializer
          .toJson<int>($TaggedItemsTable.$convertertagID.toJson(tagID)),
    };
  }

  TaggedItem copyWith({MediaID? mediaID, TagID? tagID}) => TaggedItem(
        mediaID: mediaID ?? this.mediaID,
        tagID: tagID ?? this.tagID,
      );
  TaggedItem copyWithCompanion(TaggedItemsCompanion data) {
    return TaggedItem(
      mediaID: data.mediaID.present ? data.mediaID.value : this.mediaID,
      tagID: data.tagID.present ? data.tagID.value : this.tagID,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaggedItem(')
          ..write('mediaID: $mediaID, ')
          ..write('tagID: $tagID')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(mediaID, tagID);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaggedItem &&
          other.mediaID == this.mediaID &&
          other.tagID == this.tagID);
}

class TaggedItemsCompanion extends UpdateCompanion<TaggedItem> {
  final Value<MediaID> mediaID;
  final Value<TagID> tagID;
  final Value<int> rowid;
  const TaggedItemsCompanion({
    this.mediaID = const Value.absent(),
    this.tagID = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TaggedItemsCompanion.insert({
    required MediaID mediaID,
    required TagID tagID,
    this.rowid = const Value.absent(),
  })  : mediaID = Value(mediaID),
        tagID = Value(tagID);
  static Insertable<TaggedItem> custom({
    Expression<int>? mediaID,
    Expression<int>? tagID,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (mediaID != null) 'media_i_d': mediaID,
      if (tagID != null) 'tag_i_d': tagID,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TaggedItemsCompanion copyWith(
      {Value<MediaID>? mediaID, Value<TagID>? tagID, Value<int>? rowid}) {
    return TaggedItemsCompanion(
      mediaID: mediaID ?? this.mediaID,
      tagID: tagID ?? this.tagID,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (mediaID.present) {
      map['media_i_d'] = Variable<int>(
          $TaggedItemsTable.$convertermediaID.toSql(mediaID.value));
    }
    if (tagID.present) {
      map['tag_i_d'] =
          Variable<int>($TaggedItemsTable.$convertertagID.toSql(tagID.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaggedItemsCompanion(')
          ..write('mediaID: $mediaID, ')
          ..write('tagID: $tagID, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AlbumDatabase extends GeneratedDatabase {
  _$AlbumDatabase(QueryExecutor e) : super(e);
  $AlbumDatabaseManager get managers => $AlbumDatabaseManager(this);
  late final $MediaFilesTable mediaFiles = $MediaFilesTable(this);
  late final $TagsTable tags = $TagsTable(this);
  late final $TaggedItemsTable taggedItems = $TaggedItemsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [mediaFiles, tags, taggedItems];
}

typedef $$MediaFilesTableCreateCompanionBuilder = MediaFilesCompanion Function({
  Value<MediaID> id,
  required Filename filePath,
});
typedef $$MediaFilesTableUpdateCompanionBuilder = MediaFilesCompanion Function({
  Value<MediaID> id,
  Value<Filename> filePath,
});

final class $$MediaFilesTableReferences
    extends BaseReferences<_$AlbumDatabase, $MediaFilesTable, MediaFile> {
  $$MediaFilesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TaggedItemsTable, List<TaggedItem>>
      _taggedItemsRefsTable(_$AlbumDatabase db) =>
          MultiTypedResultKey.fromTable(db.taggedItems,
              aliasName: $_aliasNameGenerator(
                  db.mediaFiles.id, db.taggedItems.mediaID));

  $$TaggedItemsTableProcessedTableManager get taggedItemsRefs {
    final manager = $$TaggedItemsTableTableManager($_db, $_db.taggedItems)
        .filter((f) => f.mediaID.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_taggedItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MediaFilesTableFilterComposer
    extends Composer<_$AlbumDatabase, $MediaFilesTable> {
  $$MediaFilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<MediaID, MediaID, int> get id =>
      $composableBuilder(
          column: $table.id,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<Filename, Filename, String> get filePath =>
      $composableBuilder(
          column: $table.filePath,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  Expression<bool> taggedItemsRefs(
      Expression<bool> Function($$TaggedItemsTableFilterComposer f) f) {
    final $$TaggedItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.taggedItems,
        getReferencedColumn: (t) => t.mediaID,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TaggedItemsTableFilterComposer(
              $db: $db,
              $table: $db.taggedItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MediaFilesTableOrderingComposer
    extends Composer<_$AlbumDatabase, $MediaFilesTable> {
  $$MediaFilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnOrderings(column));
}

class $$MediaFilesTableAnnotationComposer
    extends Composer<_$AlbumDatabase, $MediaFilesTable> {
  $$MediaFilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<MediaID, int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Filename, String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  Expression<T> taggedItemsRefs<T extends Object>(
      Expression<T> Function($$TaggedItemsTableAnnotationComposer a) f) {
    final $$TaggedItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.taggedItems,
        getReferencedColumn: (t) => t.mediaID,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TaggedItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.taggedItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MediaFilesTableTableManager extends RootTableManager<
    _$AlbumDatabase,
    $MediaFilesTable,
    MediaFile,
    $$MediaFilesTableFilterComposer,
    $$MediaFilesTableOrderingComposer,
    $$MediaFilesTableAnnotationComposer,
    $$MediaFilesTableCreateCompanionBuilder,
    $$MediaFilesTableUpdateCompanionBuilder,
    (MediaFile, $$MediaFilesTableReferences),
    MediaFile,
    PrefetchHooks Function({bool taggedItemsRefs})> {
  $$MediaFilesTableTableManager(_$AlbumDatabase db, $MediaFilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaFilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaFilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaFilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<MediaID> id = const Value.absent(),
            Value<Filename> filePath = const Value.absent(),
          }) =>
              MediaFilesCompanion(
            id: id,
            filePath: filePath,
          ),
          createCompanionCallback: ({
            Value<MediaID> id = const Value.absent(),
            required Filename filePath,
          }) =>
              MediaFilesCompanion.insert(
            id: id,
            filePath: filePath,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MediaFilesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({taggedItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (taggedItemsRefs) db.taggedItems],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (taggedItemsRefs)
                    await $_getPrefetchedData<MediaFile, $MediaFilesTable,
                            TaggedItem>(
                        currentTable: table,
                        referencedTable: $$MediaFilesTableReferences
                            ._taggedItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MediaFilesTableReferences(db, table, p0)
                                .taggedItemsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.mediaID == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MediaFilesTableProcessedTableManager = ProcessedTableManager<
    _$AlbumDatabase,
    $MediaFilesTable,
    MediaFile,
    $$MediaFilesTableFilterComposer,
    $$MediaFilesTableOrderingComposer,
    $$MediaFilesTableAnnotationComposer,
    $$MediaFilesTableCreateCompanionBuilder,
    $$MediaFilesTableUpdateCompanionBuilder,
    (MediaFile, $$MediaFilesTableReferences),
    MediaFile,
    PrefetchHooks Function({bool taggedItemsRefs})>;
typedef $$TagsTableCreateCompanionBuilder = TagsCompanion Function({
  Value<TagID> id,
  required String name,
});
typedef $$TagsTableUpdateCompanionBuilder = TagsCompanion Function({
  Value<TagID> id,
  Value<String> name,
});

final class $$TagsTableReferences
    extends BaseReferences<_$AlbumDatabase, $TagsTable, Tag> {
  $$TagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TaggedItemsTable, List<TaggedItem>>
      _taggedItemsRefsTable(_$AlbumDatabase db) =>
          MultiTypedResultKey.fromTable(db.taggedItems,
              aliasName:
                  $_aliasNameGenerator(db.tags.id, db.taggedItems.tagID));

  $$TaggedItemsTableProcessedTableManager get taggedItemsRefs {
    final manager = $$TaggedItemsTableTableManager($_db, $_db.taggedItems)
        .filter((f) => f.tagID.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_taggedItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$TagsTableFilterComposer extends Composer<_$AlbumDatabase, $TagsTable> {
  $$TagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<TagID, TagID, int> get id =>
      $composableBuilder(
          column: $table.id,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  Expression<bool> taggedItemsRefs(
      Expression<bool> Function($$TaggedItemsTableFilterComposer f) f) {
    final $$TaggedItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.taggedItems,
        getReferencedColumn: (t) => t.tagID,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TaggedItemsTableFilterComposer(
              $db: $db,
              $table: $db.taggedItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TagsTableOrderingComposer
    extends Composer<_$AlbumDatabase, $TagsTable> {
  $$TagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));
}

class $$TagsTableAnnotationComposer
    extends Composer<_$AlbumDatabase, $TagsTable> {
  $$TagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<TagID, int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> taggedItemsRefs<T extends Object>(
      Expression<T> Function($$TaggedItemsTableAnnotationComposer a) f) {
    final $$TaggedItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.taggedItems,
        getReferencedColumn: (t) => t.tagID,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TaggedItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.taggedItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TagsTableTableManager extends RootTableManager<
    _$AlbumDatabase,
    $TagsTable,
    Tag,
    $$TagsTableFilterComposer,
    $$TagsTableOrderingComposer,
    $$TagsTableAnnotationComposer,
    $$TagsTableCreateCompanionBuilder,
    $$TagsTableUpdateCompanionBuilder,
    (Tag, $$TagsTableReferences),
    Tag,
    PrefetchHooks Function({bool taggedItemsRefs})> {
  $$TagsTableTableManager(_$AlbumDatabase db, $TagsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<TagID> id = const Value.absent(),
            Value<String> name = const Value.absent(),
          }) =>
              TagsCompanion(
            id: id,
            name: name,
          ),
          createCompanionCallback: ({
            Value<TagID> id = const Value.absent(),
            required String name,
          }) =>
              TagsCompanion.insert(
            id: id,
            name: name,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$TagsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({taggedItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (taggedItemsRefs) db.taggedItems],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (taggedItemsRefs)
                    await $_getPrefetchedData<Tag, $TagsTable, TaggedItem>(
                        currentTable: table,
                        referencedTable:
                            $$TagsTableReferences._taggedItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$TagsTableReferences(db, table, p0)
                                .taggedItemsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.tagID == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$TagsTableProcessedTableManager = ProcessedTableManager<
    _$AlbumDatabase,
    $TagsTable,
    Tag,
    $$TagsTableFilterComposer,
    $$TagsTableOrderingComposer,
    $$TagsTableAnnotationComposer,
    $$TagsTableCreateCompanionBuilder,
    $$TagsTableUpdateCompanionBuilder,
    (Tag, $$TagsTableReferences),
    Tag,
    PrefetchHooks Function({bool taggedItemsRefs})>;
typedef $$TaggedItemsTableCreateCompanionBuilder = TaggedItemsCompanion
    Function({
  required MediaID mediaID,
  required TagID tagID,
  Value<int> rowid,
});
typedef $$TaggedItemsTableUpdateCompanionBuilder = TaggedItemsCompanion
    Function({
  Value<MediaID> mediaID,
  Value<TagID> tagID,
  Value<int> rowid,
});

final class $$TaggedItemsTableReferences
    extends BaseReferences<_$AlbumDatabase, $TaggedItemsTable, TaggedItem> {
  $$TaggedItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MediaFilesTable _mediaIDTable(_$AlbumDatabase db) =>
      db.mediaFiles.createAlias(
          $_aliasNameGenerator(db.taggedItems.mediaID, db.mediaFiles.id));

  $$MediaFilesTableProcessedTableManager get mediaID {
    final $_column = $_itemColumn<int>('media_i_d')!;

    final manager = $$MediaFilesTableTableManager($_db, $_db.mediaFiles)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mediaIDTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $TagsTable _tagIDTable(_$AlbumDatabase db) => db.tags
      .createAlias($_aliasNameGenerator(db.taggedItems.tagID, db.tags.id));

  $$TagsTableProcessedTableManager get tagID {
    final $_column = $_itemColumn<int>('tag_i_d')!;

    final manager = $$TagsTableTableManager($_db, $_db.tags)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIDTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TaggedItemsTableFilterComposer
    extends Composer<_$AlbumDatabase, $TaggedItemsTable> {
  $$TaggedItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$MediaFilesTableFilterComposer get mediaID {
    final $$MediaFilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.mediaID,
        referencedTable: $db.mediaFiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MediaFilesTableFilterComposer(
              $db: $db,
              $table: $db.mediaFiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$TagsTableFilterComposer get tagID {
    final $$TagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagID,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableFilterComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaggedItemsTableOrderingComposer
    extends Composer<_$AlbumDatabase, $TaggedItemsTable> {
  $$TaggedItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$MediaFilesTableOrderingComposer get mediaID {
    final $$MediaFilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.mediaID,
        referencedTable: $db.mediaFiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MediaFilesTableOrderingComposer(
              $db: $db,
              $table: $db.mediaFiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$TagsTableOrderingComposer get tagID {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagID,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableOrderingComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaggedItemsTableAnnotationComposer
    extends Composer<_$AlbumDatabase, $TaggedItemsTable> {
  $$TaggedItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$MediaFilesTableAnnotationComposer get mediaID {
    final $$MediaFilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.mediaID,
        referencedTable: $db.mediaFiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MediaFilesTableAnnotationComposer(
              $db: $db,
              $table: $db.mediaFiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$TagsTableAnnotationComposer get tagID {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagID,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableAnnotationComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaggedItemsTableTableManager extends RootTableManager<
    _$AlbumDatabase,
    $TaggedItemsTable,
    TaggedItem,
    $$TaggedItemsTableFilterComposer,
    $$TaggedItemsTableOrderingComposer,
    $$TaggedItemsTableAnnotationComposer,
    $$TaggedItemsTableCreateCompanionBuilder,
    $$TaggedItemsTableUpdateCompanionBuilder,
    (TaggedItem, $$TaggedItemsTableReferences),
    TaggedItem,
    PrefetchHooks Function({bool mediaID, bool tagID})> {
  $$TaggedItemsTableTableManager(_$AlbumDatabase db, $TaggedItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaggedItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaggedItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaggedItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<MediaID> mediaID = const Value.absent(),
            Value<TagID> tagID = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TaggedItemsCompanion(
            mediaID: mediaID,
            tagID: tagID,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required MediaID mediaID,
            required TagID tagID,
            Value<int> rowid = const Value.absent(),
          }) =>
              TaggedItemsCompanion.insert(
            mediaID: mediaID,
            tagID: tagID,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$TaggedItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({mediaID = false, tagID = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (mediaID) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.mediaID,
                    referencedTable:
                        $$TaggedItemsTableReferences._mediaIDTable(db),
                    referencedColumn:
                        $$TaggedItemsTableReferences._mediaIDTable(db).id,
                  ) as T;
                }
                if (tagID) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.tagID,
                    referencedTable:
                        $$TaggedItemsTableReferences._tagIDTable(db),
                    referencedColumn:
                        $$TaggedItemsTableReferences._tagIDTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TaggedItemsTableProcessedTableManager = ProcessedTableManager<
    _$AlbumDatabase,
    $TaggedItemsTable,
    TaggedItem,
    $$TaggedItemsTableFilterComposer,
    $$TaggedItemsTableOrderingComposer,
    $$TaggedItemsTableAnnotationComposer,
    $$TaggedItemsTableCreateCompanionBuilder,
    $$TaggedItemsTableUpdateCompanionBuilder,
    (TaggedItem, $$TaggedItemsTableReferences),
    TaggedItem,
    PrefetchHooks Function({bool mediaID, bool tagID})>;

class $AlbumDatabaseManager {
  final _$AlbumDatabase _db;
  $AlbumDatabaseManager(this._db);
  $$MediaFilesTableTableManager get mediaFiles =>
      $$MediaFilesTableTableManager(_db, _db.mediaFiles);
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$TaggedItemsTableTableManager get taggedItems =>
      $$TaggedItemsTableTableManager(_db, _db.taggedItems);
}
