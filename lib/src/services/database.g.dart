// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $AlbumsTable extends Albums with TableInfo<$AlbumsTable, Album> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlbumsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<AlbumID, int> id =
      GeneratedColumn<int>('id', aliasedName, false,
              hasAutoIncrement: true,
              type: DriftSqlType.int,
              requiredDuringInsert: false,
              defaultConstraints: GeneratedColumn.constraintIsAlways(
                  'PRIMARY KEY AUTOINCREMENT'))
          .withConverter<AlbumID>($AlbumsTable.$converterid);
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
  static const String $name = 'albums';
  @override
  VerificationContext validateIntegrity(Insertable<Album> instance,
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
  Album map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Album(
      id: $AlbumsTable.$converterid.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $AlbumsTable createAlias(String alias) {
    return $AlbumsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AlbumID, int, int> $converterid =
      TypeConverter.extensionType<AlbumID, int>();
}

class Album extends DataClass implements Insertable<Album> {
  final AlbumID id;
  final String name;
  const Album({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['id'] = Variable<int>($AlbumsTable.$converterid.toSql(id));
    }
    map['name'] = Variable<String>(name);
    return map;
  }

  AlbumsCompanion toCompanion(bool nullToAbsent) {
    return AlbumsCompanion(
      id: Value(id),
      name: Value(name),
    );
  }

  factory Album.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Album(
      id: $AlbumsTable.$converterid
          .fromJson(serializer.fromJson<int>(json['id'])),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>($AlbumsTable.$converterid.toJson(id)),
      'name': serializer.toJson<String>(name),
    };
  }

  Album copyWith({AlbumID? id, String? name}) => Album(
        id: id ?? this.id,
        name: name ?? this.name,
      );
  Album copyWithCompanion(AlbumsCompanion data) {
    return Album(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Album(')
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
      (other is Album && other.id == this.id && other.name == this.name);
}

class AlbumsCompanion extends UpdateCompanion<Album> {
  final Value<AlbumID> id;
  final Value<String> name;
  const AlbumsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  AlbumsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<Album> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  AlbumsCompanion copyWith({Value<AlbumID>? id, Value<String>? name}) {
    return AlbumsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>($AlbumsTable.$converterid.toSql(id.value));
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlbumsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $MediaFilesTable extends MediaFiles
    with TableInfo<$MediaFilesTable, MediaFile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaFilesTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<Filename, String> filename =
      GeneratedColumn<String>('filename', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<Filename>($MediaFilesTable.$converterfilename);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  @override
  late final GeneratedColumnWithTypeConverter<AlbumID, int> albumID =
      GeneratedColumn<int>('album_i_d', aliasedName, false,
              type: DriftSqlType.int,
              requiredDuringInsert: true,
              defaultConstraints:
                  GeneratedColumn.constraintIsAlways('REFERENCES albums (id)'))
          .withConverter<AlbumID>($MediaFilesTable.$converteralbumID);
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
      'rating', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [filename, createdAt, albumID, rating];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_files';
  @override
  VerificationContext validateIntegrity(Insertable<MediaFile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('rating')) {
      context.handle(_ratingMeta,
          rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {filename};
  @override
  MediaFile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaFile(
      filename: $MediaFilesTable.$converterfilename.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}filename'])!),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      albumID: $MediaFilesTable.$converteralbumID.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}album_i_d'])!),
      rating: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rating']),
    );
  }

  @override
  $MediaFilesTable createAlias(String alias) {
    return $MediaFilesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Filename, String, String> $converterfilename =
      TypeConverter.extensionType<Filename, String>();
  static JsonTypeConverter2<AlbumID, int, int> $converteralbumID =
      TypeConverter.extensionType<AlbumID, int>();
}

class MediaFile extends DataClass implements Insertable<MediaFile> {
  final Filename filename;
  final DateTime createdAt;
  final AlbumID albumID;
  final int? rating;
  const MediaFile(
      {required this.filename,
      required this.createdAt,
      required this.albumID,
      this.rating});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['filename'] =
          Variable<String>($MediaFilesTable.$converterfilename.toSql(filename));
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    {
      map['album_i_d'] =
          Variable<int>($MediaFilesTable.$converteralbumID.toSql(albumID));
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<int>(rating);
    }
    return map;
  }

  MediaFilesCompanion toCompanion(bool nullToAbsent) {
    return MediaFilesCompanion(
      filename: Value(filename),
      createdAt: Value(createdAt),
      albumID: Value(albumID),
      rating:
          rating == null && nullToAbsent ? const Value.absent() : Value(rating),
    );
  }

  factory MediaFile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaFile(
      filename: $MediaFilesTable.$converterfilename
          .fromJson(serializer.fromJson<String>(json['filename'])),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      albumID: $MediaFilesTable.$converteralbumID
          .fromJson(serializer.fromJson<int>(json['albumID'])),
      rating: serializer.fromJson<int?>(json['rating']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'filename': serializer
          .toJson<String>($MediaFilesTable.$converterfilename.toJson(filename)),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'albumID': serializer
          .toJson<int>($MediaFilesTable.$converteralbumID.toJson(albumID)),
      'rating': serializer.toJson<int?>(rating),
    };
  }

  MediaFile copyWith(
          {Filename? filename,
          DateTime? createdAt,
          AlbumID? albumID,
          Value<int?> rating = const Value.absent()}) =>
      MediaFile(
        filename: filename ?? this.filename,
        createdAt: createdAt ?? this.createdAt,
        albumID: albumID ?? this.albumID,
        rating: rating.present ? rating.value : this.rating,
      );
  MediaFile copyWithCompanion(MediaFilesCompanion data) {
    return MediaFile(
      filename: data.filename.present ? data.filename.value : this.filename,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      albumID: data.albumID.present ? data.albumID.value : this.albumID,
      rating: data.rating.present ? data.rating.value : this.rating,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaFile(')
          ..write('filename: $filename, ')
          ..write('createdAt: $createdAt, ')
          ..write('albumID: $albumID, ')
          ..write('rating: $rating')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(filename, createdAt, albumID, rating);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaFile &&
          other.filename == this.filename &&
          other.createdAt == this.createdAt &&
          other.albumID == this.albumID &&
          other.rating == this.rating);
}

class MediaFilesCompanion extends UpdateCompanion<MediaFile> {
  final Value<Filename> filename;
  final Value<DateTime> createdAt;
  final Value<AlbumID> albumID;
  final Value<int?> rating;
  final Value<int> rowid;
  const MediaFilesCompanion({
    this.filename = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.albumID = const Value.absent(),
    this.rating = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaFilesCompanion.insert({
    required Filename filename,
    this.createdAt = const Value.absent(),
    required AlbumID albumID,
    this.rating = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : filename = Value(filename),
        albumID = Value(albumID);
  static Insertable<MediaFile> custom({
    Expression<String>? filename,
    Expression<DateTime>? createdAt,
    Expression<int>? albumID,
    Expression<int>? rating,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (filename != null) 'filename': filename,
      if (createdAt != null) 'created_at': createdAt,
      if (albumID != null) 'album_i_d': albumID,
      if (rating != null) 'rating': rating,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaFilesCompanion copyWith(
      {Value<Filename>? filename,
      Value<DateTime>? createdAt,
      Value<AlbumID>? albumID,
      Value<int?>? rating,
      Value<int>? rowid}) {
    return MediaFilesCompanion(
      filename: filename ?? this.filename,
      createdAt: createdAt ?? this.createdAt,
      albumID: albumID ?? this.albumID,
      rating: rating ?? this.rating,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (filename.present) {
      map['filename'] = Variable<String>(
          $MediaFilesTable.$converterfilename.toSql(filename.value));
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (albumID.present) {
      map['album_i_d'] = Variable<int>(
          $MediaFilesTable.$converteralbumID.toSql(albumID.value));
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaFilesCompanion(')
          ..write('filename: $filename, ')
          ..write('createdAt: $createdAt, ')
          ..write('albumID: $albumID, ')
          ..write('rating: $rating, ')
          ..write('rowid: $rowid')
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
  late final GeneratedColumnWithTypeConverter<AlbumID, int> albumID =
      GeneratedColumn<int>('album_i_d', aliasedName, false,
              type: DriftSqlType.int,
              requiredDuringInsert: true,
              defaultConstraints:
                  GeneratedColumn.constraintIsAlways('REFERENCES albums (id)'))
          .withConverter<AlbumID>($TagsTable.$converteralbumID);
  @override
  List<GeneratedColumn> get $columns => [id, name, albumID];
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
      albumID: $TagsTable.$converteralbumID.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}album_i_d'])!),
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TagID, int, int> $converterid =
      TypeConverter.extensionType<TagID, int>();
  static JsonTypeConverter2<AlbumID, int, int> $converteralbumID =
      TypeConverter.extensionType<AlbumID, int>();
}

class Tag extends DataClass implements Insertable<Tag> {
  final TagID id;
  final String name;
  final AlbumID albumID;
  const Tag({required this.id, required this.name, required this.albumID});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['id'] = Variable<int>($TagsTable.$converterid.toSql(id));
    }
    map['name'] = Variable<String>(name);
    {
      map['album_i_d'] =
          Variable<int>($TagsTable.$converteralbumID.toSql(albumID));
    }
    return map;
  }

  TagsCompanion toCompanion(bool nullToAbsent) {
    return TagsCompanion(
      id: Value(id),
      name: Value(name),
      albumID: Value(albumID),
    );
  }

  factory Tag.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tag(
      id: $TagsTable.$converterid
          .fromJson(serializer.fromJson<int>(json['id'])),
      name: serializer.fromJson<String>(json['name']),
      albumID: $TagsTable.$converteralbumID
          .fromJson(serializer.fromJson<int>(json['albumID'])),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>($TagsTable.$converterid.toJson(id)),
      'name': serializer.toJson<String>(name),
      'albumID':
          serializer.toJson<int>($TagsTable.$converteralbumID.toJson(albumID)),
    };
  }

  Tag copyWith({TagID? id, String? name, AlbumID? albumID}) => Tag(
        id: id ?? this.id,
        name: name ?? this.name,
        albumID: albumID ?? this.albumID,
      );
  Tag copyWithCompanion(TagsCompanion data) {
    return Tag(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      albumID: data.albumID.present ? data.albumID.value : this.albumID,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tag(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('albumID: $albumID')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, albumID);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tag &&
          other.id == this.id &&
          other.name == this.name &&
          other.albumID == this.albumID);
}

class TagsCompanion extends UpdateCompanion<Tag> {
  final Value<TagID> id;
  final Value<String> name;
  final Value<AlbumID> albumID;
  const TagsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.albumID = const Value.absent(),
  });
  TagsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required AlbumID albumID,
  })  : name = Value(name),
        albumID = Value(albumID);
  static Insertable<Tag> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? albumID,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (albumID != null) 'album_i_d': albumID,
    });
  }

  TagsCompanion copyWith(
      {Value<TagID>? id, Value<String>? name, Value<AlbumID>? albumID}) {
    return TagsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      albumID: albumID ?? this.albumID,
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
    if (albumID.present) {
      map['album_i_d'] =
          Variable<int>($TagsTable.$converteralbumID.toSql(albumID.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('albumID: $albumID')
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
  late final GeneratedColumnWithTypeConverter<Filename, String> filename =
      GeneratedColumn<String>('filename', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: true,
              defaultConstraints: GeneratedColumn.constraintIsAlways(
                  'REFERENCES media_files (filename)'))
          .withConverter<Filename>($TaggedItemsTable.$converterfilename);
  @override
  late final GeneratedColumnWithTypeConverter<TagID, int> tagID =
      GeneratedColumn<int>('tag_i_d', aliasedName, false,
              type: DriftSqlType.int,
              requiredDuringInsert: true,
              defaultConstraints:
                  GeneratedColumn.constraintIsAlways('REFERENCES tags (id)'))
          .withConverter<TagID>($TaggedItemsTable.$convertertagID);
  @override
  late final GeneratedColumnWithTypeConverter<AlbumID, int> albumID =
      GeneratedColumn<int>('album_i_d', aliasedName, false,
              type: DriftSqlType.int,
              requiredDuringInsert: true,
              defaultConstraints:
                  GeneratedColumn.constraintIsAlways('REFERENCES albums (id)'))
          .withConverter<AlbumID>($TaggedItemsTable.$converteralbumID);
  @override
  List<GeneratedColumn> get $columns => [filename, tagID, albumID];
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
      filename: $TaggedItemsTable.$converterfilename.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}filename'])!),
      tagID: $TaggedItemsTable.$convertertagID.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tag_i_d'])!),
      albumID: $TaggedItemsTable.$converteralbumID.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}album_i_d'])!),
    );
  }

  @override
  $TaggedItemsTable createAlias(String alias) {
    return $TaggedItemsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Filename, String, String> $converterfilename =
      TypeConverter.extensionType<Filename, String>();
  static JsonTypeConverter2<TagID, int, int> $convertertagID =
      TypeConverter.extensionType<TagID, int>();
  static JsonTypeConverter2<AlbumID, int, int> $converteralbumID =
      TypeConverter.extensionType<AlbumID, int>();
}

class TaggedItem extends DataClass implements Insertable<TaggedItem> {
  final Filename filename;
  final TagID tagID;
  final AlbumID albumID;
  const TaggedItem(
      {required this.filename, required this.tagID, required this.albumID});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['filename'] = Variable<String>(
          $TaggedItemsTable.$converterfilename.toSql(filename));
    }
    {
      map['tag_i_d'] =
          Variable<int>($TaggedItemsTable.$convertertagID.toSql(tagID));
    }
    {
      map['album_i_d'] =
          Variable<int>($TaggedItemsTable.$converteralbumID.toSql(albumID));
    }
    return map;
  }

  TaggedItemsCompanion toCompanion(bool nullToAbsent) {
    return TaggedItemsCompanion(
      filename: Value(filename),
      tagID: Value(tagID),
      albumID: Value(albumID),
    );
  }

  factory TaggedItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaggedItem(
      filename: $TaggedItemsTable.$converterfilename
          .fromJson(serializer.fromJson<String>(json['filename'])),
      tagID: $TaggedItemsTable.$convertertagID
          .fromJson(serializer.fromJson<int>(json['tagID'])),
      albumID: $TaggedItemsTable.$converteralbumID
          .fromJson(serializer.fromJson<int>(json['albumID'])),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'filename': serializer.toJson<String>(
          $TaggedItemsTable.$converterfilename.toJson(filename)),
      'tagID': serializer
          .toJson<int>($TaggedItemsTable.$convertertagID.toJson(tagID)),
      'albumID': serializer
          .toJson<int>($TaggedItemsTable.$converteralbumID.toJson(albumID)),
    };
  }

  TaggedItem copyWith({Filename? filename, TagID? tagID, AlbumID? albumID}) =>
      TaggedItem(
        filename: filename ?? this.filename,
        tagID: tagID ?? this.tagID,
        albumID: albumID ?? this.albumID,
      );
  TaggedItem copyWithCompanion(TaggedItemsCompanion data) {
    return TaggedItem(
      filename: data.filename.present ? data.filename.value : this.filename,
      tagID: data.tagID.present ? data.tagID.value : this.tagID,
      albumID: data.albumID.present ? data.albumID.value : this.albumID,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaggedItem(')
          ..write('filename: $filename, ')
          ..write('tagID: $tagID, ')
          ..write('albumID: $albumID')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(filename, tagID, albumID);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaggedItem &&
          other.filename == this.filename &&
          other.tagID == this.tagID &&
          other.albumID == this.albumID);
}

class TaggedItemsCompanion extends UpdateCompanion<TaggedItem> {
  final Value<Filename> filename;
  final Value<TagID> tagID;
  final Value<AlbumID> albumID;
  final Value<int> rowid;
  const TaggedItemsCompanion({
    this.filename = const Value.absent(),
    this.tagID = const Value.absent(),
    this.albumID = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TaggedItemsCompanion.insert({
    required Filename filename,
    required TagID tagID,
    required AlbumID albumID,
    this.rowid = const Value.absent(),
  })  : filename = Value(filename),
        tagID = Value(tagID),
        albumID = Value(albumID);
  static Insertable<TaggedItem> custom({
    Expression<String>? filename,
    Expression<int>? tagID,
    Expression<int>? albumID,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (filename != null) 'filename': filename,
      if (tagID != null) 'tag_i_d': tagID,
      if (albumID != null) 'album_i_d': albumID,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TaggedItemsCompanion copyWith(
      {Value<Filename>? filename,
      Value<TagID>? tagID,
      Value<AlbumID>? albumID,
      Value<int>? rowid}) {
    return TaggedItemsCompanion(
      filename: filename ?? this.filename,
      tagID: tagID ?? this.tagID,
      albumID: albumID ?? this.albumID,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (filename.present) {
      map['filename'] = Variable<String>(
          $TaggedItemsTable.$converterfilename.toSql(filename.value));
    }
    if (tagID.present) {
      map['tag_i_d'] =
          Variable<int>($TaggedItemsTable.$convertertagID.toSql(tagID.value));
    }
    if (albumID.present) {
      map['album_i_d'] = Variable<int>(
          $TaggedItemsTable.$converteralbumID.toSql(albumID.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaggedItemsCompanion(')
          ..write('filename: $filename, ')
          ..write('tagID: $tagID, ')
          ..write('albumID: $albumID, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AlbumDatabase extends GeneratedDatabase {
  _$AlbumDatabase(QueryExecutor e) : super(e);
  $AlbumDatabaseManager get managers => $AlbumDatabaseManager(this);
  late final $AlbumsTable albums = $AlbumsTable(this);
  late final $MediaFilesTable mediaFiles = $MediaFilesTable(this);
  late final $TagsTable tags = $TagsTable(this);
  late final $TaggedItemsTable taggedItems = $TaggedItemsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [albums, mediaFiles, tags, taggedItems];
}

typedef $$AlbumsTableCreateCompanionBuilder = AlbumsCompanion Function({
  Value<AlbumID> id,
  required String name,
});
typedef $$AlbumsTableUpdateCompanionBuilder = AlbumsCompanion Function({
  Value<AlbumID> id,
  Value<String> name,
});

final class $$AlbumsTableReferences
    extends BaseReferences<_$AlbumDatabase, $AlbumsTable, Album> {
  $$AlbumsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MediaFilesTable, List<MediaFile>>
      _mediaFilesRefsTable(_$AlbumDatabase db) => MultiTypedResultKey.fromTable(
          db.mediaFiles,
          aliasName: $_aliasNameGenerator(db.albums.id, db.mediaFiles.albumID));

  $$MediaFilesTableProcessedTableManager get mediaFilesRefs {
    final manager = $$MediaFilesTableTableManager($_db, $_db.mediaFiles)
        .filter((f) => f.albumID.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_mediaFilesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TagsTable, List<Tag>> _tagsRefsTable(
          _$AlbumDatabase db) =>
      MultiTypedResultKey.fromTable(db.tags,
          aliasName: $_aliasNameGenerator(db.albums.id, db.tags.albumID));

  $$TagsTableProcessedTableManager get tagsRefs {
    final manager = $$TagsTableTableManager($_db, $_db.tags)
        .filter((f) => f.albumID.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tagsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TaggedItemsTable, List<TaggedItem>>
      _taggedItemsRefsTable(_$AlbumDatabase db) =>
          MultiTypedResultKey.fromTable(db.taggedItems,
              aliasName:
                  $_aliasNameGenerator(db.albums.id, db.taggedItems.albumID));

  $$TaggedItemsTableProcessedTableManager get taggedItemsRefs {
    final manager = $$TaggedItemsTableTableManager($_db, $_db.taggedItems)
        .filter((f) => f.albumID.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_taggedItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AlbumsTableFilterComposer
    extends Composer<_$AlbumDatabase, $AlbumsTable> {
  $$AlbumsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<AlbumID, AlbumID, int> get id =>
      $composableBuilder(
          column: $table.id,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  Expression<bool> mediaFilesRefs(
      Expression<bool> Function($$MediaFilesTableFilterComposer f) f) {
    final $$MediaFilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.mediaFiles,
        getReferencedColumn: (t) => t.albumID,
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
    return f(composer);
  }

  Expression<bool> tagsRefs(
      Expression<bool> Function($$TagsTableFilterComposer f) f) {
    final $$TagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.albumID,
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
    return f(composer);
  }

  Expression<bool> taggedItemsRefs(
      Expression<bool> Function($$TaggedItemsTableFilterComposer f) f) {
    final $$TaggedItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.taggedItems,
        getReferencedColumn: (t) => t.albumID,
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

class $$AlbumsTableOrderingComposer
    extends Composer<_$AlbumDatabase, $AlbumsTable> {
  $$AlbumsTableOrderingComposer({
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

class $$AlbumsTableAnnotationComposer
    extends Composer<_$AlbumDatabase, $AlbumsTable> {
  $$AlbumsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<AlbumID, int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> mediaFilesRefs<T extends Object>(
      Expression<T> Function($$MediaFilesTableAnnotationComposer a) f) {
    final $$MediaFilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.mediaFiles,
        getReferencedColumn: (t) => t.albumID,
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
    return f(composer);
  }

  Expression<T> tagsRefs<T extends Object>(
      Expression<T> Function($$TagsTableAnnotationComposer a) f) {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.albumID,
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
    return f(composer);
  }

  Expression<T> taggedItemsRefs<T extends Object>(
      Expression<T> Function($$TaggedItemsTableAnnotationComposer a) f) {
    final $$TaggedItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.taggedItems,
        getReferencedColumn: (t) => t.albumID,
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

class $$AlbumsTableTableManager extends RootTableManager<
    _$AlbumDatabase,
    $AlbumsTable,
    Album,
    $$AlbumsTableFilterComposer,
    $$AlbumsTableOrderingComposer,
    $$AlbumsTableAnnotationComposer,
    $$AlbumsTableCreateCompanionBuilder,
    $$AlbumsTableUpdateCompanionBuilder,
    (Album, $$AlbumsTableReferences),
    Album,
    PrefetchHooks Function(
        {bool mediaFilesRefs, bool tagsRefs, bool taggedItemsRefs})> {
  $$AlbumsTableTableManager(_$AlbumDatabase db, $AlbumsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlbumsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlbumsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlbumsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<AlbumID> id = const Value.absent(),
            Value<String> name = const Value.absent(),
          }) =>
              AlbumsCompanion(
            id: id,
            name: name,
          ),
          createCompanionCallback: ({
            Value<AlbumID> id = const Value.absent(),
            required String name,
          }) =>
              AlbumsCompanion.insert(
            id: id,
            name: name,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$AlbumsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {mediaFilesRefs = false,
              tagsRefs = false,
              taggedItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (mediaFilesRefs) db.mediaFiles,
                if (tagsRefs) db.tags,
                if (taggedItemsRefs) db.taggedItems
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (mediaFilesRefs)
                    await $_getPrefetchedData<Album, $AlbumsTable, MediaFile>(
                        currentTable: table,
                        referencedTable:
                            $$AlbumsTableReferences._mediaFilesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AlbumsTableReferences(db, table, p0)
                                .mediaFilesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.albumID == item.id),
                        typedResults: items),
                  if (tagsRefs)
                    await $_getPrefetchedData<Album, $AlbumsTable, Tag>(
                        currentTable: table,
                        referencedTable:
                            $$AlbumsTableReferences._tagsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AlbumsTableReferences(db, table, p0).tagsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.albumID == item.id),
                        typedResults: items),
                  if (taggedItemsRefs)
                    await $_getPrefetchedData<Album, $AlbumsTable, TaggedItem>(
                        currentTable: table,
                        referencedTable:
                            $$AlbumsTableReferences._taggedItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AlbumsTableReferences(db, table, p0)
                                .taggedItemsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.albumID == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AlbumsTableProcessedTableManager = ProcessedTableManager<
    _$AlbumDatabase,
    $AlbumsTable,
    Album,
    $$AlbumsTableFilterComposer,
    $$AlbumsTableOrderingComposer,
    $$AlbumsTableAnnotationComposer,
    $$AlbumsTableCreateCompanionBuilder,
    $$AlbumsTableUpdateCompanionBuilder,
    (Album, $$AlbumsTableReferences),
    Album,
    PrefetchHooks Function(
        {bool mediaFilesRefs, bool tagsRefs, bool taggedItemsRefs})>;
typedef $$MediaFilesTableCreateCompanionBuilder = MediaFilesCompanion Function({
  required Filename filename,
  Value<DateTime> createdAt,
  required AlbumID albumID,
  Value<int?> rating,
  Value<int> rowid,
});
typedef $$MediaFilesTableUpdateCompanionBuilder = MediaFilesCompanion Function({
  Value<Filename> filename,
  Value<DateTime> createdAt,
  Value<AlbumID> albumID,
  Value<int?> rating,
  Value<int> rowid,
});

final class $$MediaFilesTableReferences
    extends BaseReferences<_$AlbumDatabase, $MediaFilesTable, MediaFile> {
  $$MediaFilesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AlbumsTable _albumIDTable(_$AlbumDatabase db) => db.albums
      .createAlias($_aliasNameGenerator(db.mediaFiles.albumID, db.albums.id));

  $$AlbumsTableProcessedTableManager get albumID {
    final $_column = $_itemColumn<int>('album_i_d')!;

    final manager = $$AlbumsTableTableManager($_db, $_db.albums)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_albumIDTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$TaggedItemsTable, List<TaggedItem>>
      _taggedItemsRefsTable(_$AlbumDatabase db) =>
          MultiTypedResultKey.fromTable(db.taggedItems,
              aliasName: $_aliasNameGenerator(
                  db.mediaFiles.filename, db.taggedItems.filename));

  $$TaggedItemsTableProcessedTableManager get taggedItemsRefs {
    final manager = $$TaggedItemsTableTableManager($_db, $_db.taggedItems)
        .filter((f) =>
            f.filename.filename.sqlEquals($_itemColumn<String>('filename')!));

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
  ColumnWithTypeConverterFilters<Filename, Filename, String> get filename =>
      $composableBuilder(
          column: $table.filename,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnFilters(column));

  $$AlbumsTableFilterComposer get albumID {
    final $$AlbumsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.albumID,
        referencedTable: $db.albums,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AlbumsTableFilterComposer(
              $db: $db,
              $table: $db.albums,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> taggedItemsRefs(
      Expression<bool> Function($$TaggedItemsTableFilterComposer f) f) {
    final $$TaggedItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.filename,
        referencedTable: $db.taggedItems,
        getReferencedColumn: (t) => t.filename,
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
  ColumnOrderings<String> get filename => $composableBuilder(
      column: $table.filename, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnOrderings(column));

  $$AlbumsTableOrderingComposer get albumID {
    final $$AlbumsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.albumID,
        referencedTable: $db.albums,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AlbumsTableOrderingComposer(
              $db: $db,
              $table: $db.albums,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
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
  GeneratedColumnWithTypeConverter<Filename, String> get filename =>
      $composableBuilder(column: $table.filename, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  $$AlbumsTableAnnotationComposer get albumID {
    final $$AlbumsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.albumID,
        referencedTable: $db.albums,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AlbumsTableAnnotationComposer(
              $db: $db,
              $table: $db.albums,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> taggedItemsRefs<T extends Object>(
      Expression<T> Function($$TaggedItemsTableAnnotationComposer a) f) {
    final $$TaggedItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.filename,
        referencedTable: $db.taggedItems,
        getReferencedColumn: (t) => t.filename,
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
    PrefetchHooks Function({bool albumID, bool taggedItemsRefs})> {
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
            Value<Filename> filename = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<AlbumID> albumID = const Value.absent(),
            Value<int?> rating = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MediaFilesCompanion(
            filename: filename,
            createdAt: createdAt,
            albumID: albumID,
            rating: rating,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required Filename filename,
            Value<DateTime> createdAt = const Value.absent(),
            required AlbumID albumID,
            Value<int?> rating = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MediaFilesCompanion.insert(
            filename: filename,
            createdAt: createdAt,
            albumID: albumID,
            rating: rating,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MediaFilesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({albumID = false, taggedItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (taggedItemsRefs) db.taggedItems],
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
                if (albumID) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.albumID,
                    referencedTable:
                        $$MediaFilesTableReferences._albumIDTable(db),
                    referencedColumn:
                        $$MediaFilesTableReferences._albumIDTable(db).id,
                  ) as T;
                }

                return state;
              },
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
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.filename == item.filename),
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
    PrefetchHooks Function({bool albumID, bool taggedItemsRefs})>;
typedef $$TagsTableCreateCompanionBuilder = TagsCompanion Function({
  Value<TagID> id,
  required String name,
  required AlbumID albumID,
});
typedef $$TagsTableUpdateCompanionBuilder = TagsCompanion Function({
  Value<TagID> id,
  Value<String> name,
  Value<AlbumID> albumID,
});

final class $$TagsTableReferences
    extends BaseReferences<_$AlbumDatabase, $TagsTable, Tag> {
  $$TagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AlbumsTable _albumIDTable(_$AlbumDatabase db) => db.albums
      .createAlias($_aliasNameGenerator(db.tags.albumID, db.albums.id));

  $$AlbumsTableProcessedTableManager get albumID {
    final $_column = $_itemColumn<int>('album_i_d')!;

    final manager = $$AlbumsTableTableManager($_db, $_db.albums)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_albumIDTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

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

  $$AlbumsTableFilterComposer get albumID {
    final $$AlbumsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.albumID,
        referencedTable: $db.albums,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AlbumsTableFilterComposer(
              $db: $db,
              $table: $db.albums,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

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

  $$AlbumsTableOrderingComposer get albumID {
    final $$AlbumsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.albumID,
        referencedTable: $db.albums,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AlbumsTableOrderingComposer(
              $db: $db,
              $table: $db.albums,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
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

  $$AlbumsTableAnnotationComposer get albumID {
    final $$AlbumsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.albumID,
        referencedTable: $db.albums,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AlbumsTableAnnotationComposer(
              $db: $db,
              $table: $db.albums,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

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
    PrefetchHooks Function({bool albumID, bool taggedItemsRefs})> {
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
            Value<AlbumID> albumID = const Value.absent(),
          }) =>
              TagsCompanion(
            id: id,
            name: name,
            albumID: albumID,
          ),
          createCompanionCallback: ({
            Value<TagID> id = const Value.absent(),
            required String name,
            required AlbumID albumID,
          }) =>
              TagsCompanion.insert(
            id: id,
            name: name,
            albumID: albumID,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$TagsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({albumID = false, taggedItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (taggedItemsRefs) db.taggedItems],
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
                if (albumID) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.albumID,
                    referencedTable: $$TagsTableReferences._albumIDTable(db),
                    referencedColumn:
                        $$TagsTableReferences._albumIDTable(db).id,
                  ) as T;
                }

                return state;
              },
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
    PrefetchHooks Function({bool albumID, bool taggedItemsRefs})>;
typedef $$TaggedItemsTableCreateCompanionBuilder = TaggedItemsCompanion
    Function({
  required Filename filename,
  required TagID tagID,
  required AlbumID albumID,
  Value<int> rowid,
});
typedef $$TaggedItemsTableUpdateCompanionBuilder = TaggedItemsCompanion
    Function({
  Value<Filename> filename,
  Value<TagID> tagID,
  Value<AlbumID> albumID,
  Value<int> rowid,
});

final class $$TaggedItemsTableReferences
    extends BaseReferences<_$AlbumDatabase, $TaggedItemsTable, TaggedItem> {
  $$TaggedItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MediaFilesTable _filenameTable(_$AlbumDatabase db) =>
      db.mediaFiles.createAlias($_aliasNameGenerator(
          db.taggedItems.filename, db.mediaFiles.filename));

  $$MediaFilesTableProcessedTableManager get filename {
    final $_column = $_itemColumn<String>('filename')!;

    final manager = $$MediaFilesTableTableManager($_db, $_db.mediaFiles)
        .filter((f) => f.filename.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_filenameTable($_db));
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

  static $AlbumsTable _albumIDTable(_$AlbumDatabase db) => db.albums
      .createAlias($_aliasNameGenerator(db.taggedItems.albumID, db.albums.id));

  $$AlbumsTableProcessedTableManager get albumID {
    final $_column = $_itemColumn<int>('album_i_d')!;

    final manager = $$AlbumsTableTableManager($_db, $_db.albums)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_albumIDTable($_db));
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
  $$MediaFilesTableFilterComposer get filename {
    final $$MediaFilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.filename,
        referencedTable: $db.mediaFiles,
        getReferencedColumn: (t) => t.filename,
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

  $$AlbumsTableFilterComposer get albumID {
    final $$AlbumsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.albumID,
        referencedTable: $db.albums,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AlbumsTableFilterComposer(
              $db: $db,
              $table: $db.albums,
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
  $$MediaFilesTableOrderingComposer get filename {
    final $$MediaFilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.filename,
        referencedTable: $db.mediaFiles,
        getReferencedColumn: (t) => t.filename,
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

  $$AlbumsTableOrderingComposer get albumID {
    final $$AlbumsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.albumID,
        referencedTable: $db.albums,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AlbumsTableOrderingComposer(
              $db: $db,
              $table: $db.albums,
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
  $$MediaFilesTableAnnotationComposer get filename {
    final $$MediaFilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.filename,
        referencedTable: $db.mediaFiles,
        getReferencedColumn: (t) => t.filename,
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

  $$AlbumsTableAnnotationComposer get albumID {
    final $$AlbumsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.albumID,
        referencedTable: $db.albums,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AlbumsTableAnnotationComposer(
              $db: $db,
              $table: $db.albums,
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
    PrefetchHooks Function({bool filename, bool tagID, bool albumID})> {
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
            Value<Filename> filename = const Value.absent(),
            Value<TagID> tagID = const Value.absent(),
            Value<AlbumID> albumID = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TaggedItemsCompanion(
            filename: filename,
            tagID: tagID,
            albumID: albumID,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required Filename filename,
            required TagID tagID,
            required AlbumID albumID,
            Value<int> rowid = const Value.absent(),
          }) =>
              TaggedItemsCompanion.insert(
            filename: filename,
            tagID: tagID,
            albumID: albumID,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$TaggedItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {filename = false, tagID = false, albumID = false}) {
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
                if (filename) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.filename,
                    referencedTable:
                        $$TaggedItemsTableReferences._filenameTable(db),
                    referencedColumn: $$TaggedItemsTableReferences
                        ._filenameTable(db)
                        .filename,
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
                if (albumID) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.albumID,
                    referencedTable:
                        $$TaggedItemsTableReferences._albumIDTable(db),
                    referencedColumn:
                        $$TaggedItemsTableReferences._albumIDTable(db).id,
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
    PrefetchHooks Function({bool filename, bool tagID, bool albumID})>;

class $AlbumDatabaseManager {
  final _$AlbumDatabase _db;
  $AlbumDatabaseManager(this._db);
  $$AlbumsTableTableManager get albums =>
      $$AlbumsTableTableManager(_db, _db.albums);
  $$MediaFilesTableTableManager get mediaFiles =>
      $$MediaFilesTableTableManager(_db, _db.mediaFiles);
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$TaggedItemsTableTableManager get taggedItems =>
      $$TaggedItemsTableTableManager(_db, _db.taggedItems);
}
