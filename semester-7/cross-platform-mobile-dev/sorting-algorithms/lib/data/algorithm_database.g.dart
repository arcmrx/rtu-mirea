// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'algorithm_database.dart';

// ignore_for_file: type=lint
class $AlgorithmsTable extends Algorithms
    with TableInfo<$AlgorithmsTable, AlgorithmRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlgorithmsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _shortDescriptionMeta = const VerificationMeta(
    'shortDescription',
  );
  @override
  late final GeneratedColumn<String> shortDescription = GeneratedColumn<String>(
    'short_description',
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
  List<GeneratedColumn> get $columns => [
    id,
    title,
    shortDescription,
    fullDescription,
    imagePath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'algorithms';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlgorithmRow> instance, {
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
    if (data.containsKey('short_description')) {
      context.handle(
        _shortDescriptionMeta,
        shortDescription.isAcceptableOrUnknown(
          data['short_description']!,
          _shortDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shortDescriptionMeta);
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
  AlgorithmRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlgorithmRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      shortDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}short_description'],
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
  $AlgorithmsTable createAlias(String alias) {
    return $AlgorithmsTable(attachedDatabase, alias);
  }
}

class AlgorithmRow extends DataClass implements Insertable<AlgorithmRow> {
  final int id;
  final String title;
  final String shortDescription;
  final String fullDescription;
  final String imagePath;
  const AlgorithmRow({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.imagePath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['short_description'] = Variable<String>(shortDescription);
    map['full_description'] = Variable<String>(fullDescription);
    map['image_path'] = Variable<String>(imagePath);
    return map;
  }

  AlgorithmsCompanion toCompanion(bool nullToAbsent) {
    return AlgorithmsCompanion(
      id: Value(id),
      title: Value(title),
      shortDescription: Value(shortDescription),
      fullDescription: Value(fullDescription),
      imagePath: Value(imagePath),
    );
  }

  factory AlgorithmRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlgorithmRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      shortDescription: serializer.fromJson<String>(json['shortDescription']),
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
      'shortDescription': serializer.toJson<String>(shortDescription),
      'fullDescription': serializer.toJson<String>(fullDescription),
      'imagePath': serializer.toJson<String>(imagePath),
    };
  }

  AlgorithmRow copyWith({
    int? id,
    String? title,
    String? shortDescription,
    String? fullDescription,
    String? imagePath,
  }) => AlgorithmRow(
    id: id ?? this.id,
    title: title ?? this.title,
    shortDescription: shortDescription ?? this.shortDescription,
    fullDescription: fullDescription ?? this.fullDescription,
    imagePath: imagePath ?? this.imagePath,
  );
  AlgorithmRow copyWithCompanion(AlgorithmsCompanion data) {
    return AlgorithmRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      shortDescription: data.shortDescription.present
          ? data.shortDescription.value
          : this.shortDescription,
      fullDescription: data.fullDescription.present
          ? data.fullDescription.value
          : this.fullDescription,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlgorithmRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('shortDescription: $shortDescription, ')
          ..write('fullDescription: $fullDescription, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, shortDescription, fullDescription, imagePath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlgorithmRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.shortDescription == this.shortDescription &&
          other.fullDescription == this.fullDescription &&
          other.imagePath == this.imagePath);
}

class AlgorithmsCompanion extends UpdateCompanion<AlgorithmRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> shortDescription;
  final Value<String> fullDescription;
  final Value<String> imagePath;
  const AlgorithmsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.shortDescription = const Value.absent(),
    this.fullDescription = const Value.absent(),
    this.imagePath = const Value.absent(),
  });
  AlgorithmsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String shortDescription,
    required String fullDescription,
    required String imagePath,
  }) : title = Value(title),
       shortDescription = Value(shortDescription),
       fullDescription = Value(fullDescription),
       imagePath = Value(imagePath);
  static Insertable<AlgorithmRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? shortDescription,
    Expression<String>? fullDescription,
    Expression<String>? imagePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (shortDescription != null) 'short_description': shortDescription,
      if (fullDescription != null) 'full_description': fullDescription,
      if (imagePath != null) 'image_path': imagePath,
    });
  }

  AlgorithmsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? shortDescription,
    Value<String>? fullDescription,
    Value<String>? imagePath,
  }) {
    return AlgorithmsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      shortDescription: shortDescription ?? this.shortDescription,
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
    if (shortDescription.present) {
      map['short_description'] = Variable<String>(shortDescription.value);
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
    return (StringBuffer('AlgorithmsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('shortDescription: $shortDescription, ')
          ..write('fullDescription: $fullDescription, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AlgorithmsTable algorithms = $AlgorithmsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [algorithms];
}

typedef $$AlgorithmsTableCreateCompanionBuilder = AlgorithmsCompanion Function({
  Value<int> id,
  required String title,
  required String shortDescription,
  required String fullDescription,
  required String imagePath,
});
typedef $$AlgorithmsTableUpdateCompanionBuilder = AlgorithmsCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> shortDescription,
  Value<String> fullDescription,
  Value<String> imagePath,
});

class $$AlgorithmsTableFilterComposer
    extends Composer<_$AppDatabase, $AlgorithmsTable> {
  $$AlgorithmsTableFilterComposer({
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

  ColumnFilters<String> get shortDescription => $composableBuilder(
    column: $table.shortDescription,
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

class $$AlgorithmsTableOrderingComposer
    extends Composer<_$AppDatabase, $AlgorithmsTable> {
  $$AlgorithmsTableOrderingComposer({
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

  ColumnOrderings<String> get shortDescription => $composableBuilder(
    column: $table.shortDescription,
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

class $$AlgorithmsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlgorithmsTable> {
  $$AlgorithmsTableAnnotationComposer({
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

  GeneratedColumn<String> get shortDescription => $composableBuilder(
    column: $table.shortDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fullDescription => $composableBuilder(
    column: $table.fullDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);
}

class $$AlgorithmsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlgorithmsTable,
          AlgorithmRow,
          $$AlgorithmsTableFilterComposer,
          $$AlgorithmsTableOrderingComposer,
          $$AlgorithmsTableAnnotationComposer,
          $$AlgorithmsTableCreateCompanionBuilder,
          $$AlgorithmsTableUpdateCompanionBuilder,
          (
            AlgorithmRow,
            BaseReferences<_$AppDatabase, $AlgorithmsTable, AlgorithmRow>,
          ),
          AlgorithmRow,
          PrefetchHooks Function()
        > {
  $$AlgorithmsTableTableManager(_$AppDatabase db, $AlgorithmsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlgorithmsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlgorithmsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlgorithmsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> shortDescription = const Value.absent(),
                Value<String> fullDescription = const Value.absent(),
                Value<String> imagePath = const Value.absent(),
              }) => AlgorithmsCompanion(
                id: id,
                title: title,
                shortDescription: shortDescription,
                fullDescription: fullDescription,
                imagePath: imagePath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String shortDescription,
                required String fullDescription,
                required String imagePath,
              }) => AlgorithmsCompanion.insert(
                id: id,
                title: title,
                shortDescription: shortDescription,
                fullDescription: fullDescription,
                imagePath: imagePath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlgorithmsTable, AlgorithmRow>(table),
                  BaseReferences<_$AppDatabase, $AlgorithmsTable, AlgorithmRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AlgorithmsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlgorithmsTable,
      AlgorithmRow,
      $$AlgorithmsTableFilterComposer,
      $$AlgorithmsTableOrderingComposer,
      $$AlgorithmsTableAnnotationComposer,
      $$AlgorithmsTableCreateCompanionBuilder,
      $$AlgorithmsTableUpdateCompanionBuilder,
      (
        AlgorithmRow,
        BaseReferences<_$AppDatabase, $AlgorithmsTable, AlgorithmRow>,
      ),
      AlgorithmRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AlgorithmsTableTableManager get algorithms =>
      $$AlgorithmsTableTableManager(_db, _db.algorithms);
}
