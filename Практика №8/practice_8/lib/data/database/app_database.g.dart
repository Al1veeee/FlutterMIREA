// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AlgorithmEntriesTable extends AlgorithmEntries
    with TableInfo<$AlgorithmEntriesTable, AlgorithmEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlgorithmEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullDescriptionMeta = const VerificationMeta(
    'fullDescription',
  );
  @override
  late final GeneratedColumn<String> fullDescription = GeneratedColumn<String>(
    'full_description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, fullDescription, imagePath];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'algorithm_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlgorithmEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('full_description')) {
      context.handle(
        _fullDescriptionMeta,
        fullDescription.isAcceptableOrUnknown(
          data['full_description']!,
          _fullDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fullDescriptionMeta);
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AlgorithmEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlgorithmEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      fullDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_description'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      )!,
    );
  }

  @override
  $AlgorithmEntriesTable createAlias(String alias) {
    return $AlgorithmEntriesTable(attachedDatabase, alias);
  }
}

class AlgorithmEntry extends DataClass implements Insertable<AlgorithmEntry> {
  final int id;
  final String title;
  final String fullDescription;
  final String imagePath;
  const AlgorithmEntry({
    required this.id,
    required this.title,
    required this.fullDescription,
    required this.imagePath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['full_description'] = Variable<String>(fullDescription);
    map['image_path'] = Variable<String>(imagePath);
    return map;
  }

  AlgorithmEntriesCompanion toCompanion(bool nullToAbsent) {
    return AlgorithmEntriesCompanion(
      id: Value(id),
      title: Value(title),
      fullDescription: Value(fullDescription),
      imagePath: Value(imagePath),
    );
  }

  factory AlgorithmEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlgorithmEntry(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      fullDescription: serializer.fromJson<String>(json['fullDescription']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'fullDescription': serializer.toJson<String>(fullDescription),
      'imagePath': serializer.toJson<String>(imagePath),
    };
  }

  AlgorithmEntry copyWith({
    int? id,
    String? title,
    String? fullDescription,
    String? imagePath,
  }) => AlgorithmEntry(
    id: id ?? this.id,
    title: title ?? this.title,
    fullDescription: fullDescription ?? this.fullDescription,
    imagePath: imagePath ?? this.imagePath,
  );
  AlgorithmEntry copyWithCompanion(AlgorithmEntriesCompanion data) {
    return AlgorithmEntry(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      fullDescription: data.fullDescription.present
          ? data.fullDescription.value
          : this.fullDescription,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlgorithmEntry(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('fullDescription: $fullDescription, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, fullDescription, imagePath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlgorithmEntry &&
          other.id == this.id &&
          other.title == this.title &&
          other.fullDescription == this.fullDescription &&
          other.imagePath == this.imagePath);
}

class AlgorithmEntriesCompanion extends UpdateCompanion<AlgorithmEntry> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> fullDescription;
  final Value<String> imagePath;
  const AlgorithmEntriesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.fullDescription = const Value.absent(),
    this.imagePath = const Value.absent(),
  });
  AlgorithmEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String fullDescription,
    required String imagePath,
  }) : title = Value(title),
       fullDescription = Value(fullDescription),
       imagePath = Value(imagePath);
  static Insertable<AlgorithmEntry> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? fullDescription,
    Expression<String>? imagePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (fullDescription != null) 'full_description': fullDescription,
      if (imagePath != null) 'image_path': imagePath,
    });
  }

  AlgorithmEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? fullDescription,
    Value<String>? imagePath,
  }) {
    return AlgorithmEntriesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      fullDescription: fullDescription ?? this.fullDescription,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (fullDescription.present) {
      map['full_description'] = Variable<String>(fullDescription.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlgorithmEntriesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('fullDescription: $fullDescription, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AlgorithmEntriesTable algorithmEntries = $AlgorithmEntriesTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [algorithmEntries];
}

typedef $$AlgorithmEntriesTableCreateCompanionBuilder =
    AlgorithmEntriesCompanion Function({
      Value<int> id,
      required String title,
      required String fullDescription,
      required String imagePath,
    });
typedef $$AlgorithmEntriesTableUpdateCompanionBuilder =
    AlgorithmEntriesCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> fullDescription,
      Value<String> imagePath,
    });

class $$AlgorithmEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $AlgorithmEntriesTable> {
  $$AlgorithmEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AlgorithmEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $AlgorithmEntriesTable> {
  $$AlgorithmEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AlgorithmEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlgorithmEntriesTable> {
  $$AlgorithmEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);
}

class $$AlgorithmEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlgorithmEntriesTable,
          AlgorithmEntry,
          $$AlgorithmEntriesTableFilterComposer,
          $$AlgorithmEntriesTableOrderingComposer,
          $$AlgorithmEntriesTableAnnotationComposer,
          $$AlgorithmEntriesTableCreateCompanionBuilder,
          $$AlgorithmEntriesTableUpdateCompanionBuilder,
          (
            AlgorithmEntry,
            BaseReferences<
              _$AppDatabase,
              $AlgorithmEntriesTable,
              AlgorithmEntry
            >,
          ),
          AlgorithmEntry,
          PrefetchHooks Function()
        > {
  $$AlgorithmEntriesTableTableManager(
    _$AppDatabase db,
    $AlgorithmEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlgorithmEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlgorithmEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlgorithmEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> fullDescription = const Value.absent(),
                Value<String> imagePath = const Value.absent(),
              }) => AlgorithmEntriesCompanion(
                id: id,
                title: title,
                fullDescription: fullDescription,
                imagePath: imagePath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String fullDescription,
                required String imagePath,
              }) => AlgorithmEntriesCompanion.insert(
                id: id,
                title: title,
                fullDescription: fullDescription,
                imagePath: imagePath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlgorithmEntriesTable, AlgorithmEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AlgorithmEntriesTable,
                    AlgorithmEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AlgorithmEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlgorithmEntriesTable,
      AlgorithmEntry,
      $$AlgorithmEntriesTableFilterComposer,
      $$AlgorithmEntriesTableOrderingComposer,
      $$AlgorithmEntriesTableAnnotationComposer,
      $$AlgorithmEntriesTableCreateCompanionBuilder,
      $$AlgorithmEntriesTableUpdateCompanionBuilder,
      (
        AlgorithmEntry,
        BaseReferences<_$AppDatabase, $AlgorithmEntriesTable, AlgorithmEntry>,
      ),
      AlgorithmEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AlgorithmEntriesTableTableManager get algorithmEntries =>
      $$AlgorithmEntriesTableTableManager(_db, _db.algorithmEntries);
}
