// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CakesTable extends Cakes with TableInfo<$CakesTable, Cake> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CakesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yummynessMeta = const VerificationMeta(
    'yummyness',
  );
  @override
  late final GeneratedColumn<int> yummyness = GeneratedColumn<int>(
    'yummyness',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, yummyness];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cakes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cake> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('yummyness')) {
      context.handle(
        _yummynessMeta,
        yummyness.isAcceptableOrUnknown(data['yummyness']!, _yummynessMeta),
      );
    } else if (isInserting) {
      context.missing(_yummynessMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cake map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cake(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      yummyness: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}yummyness'],
      )!,
    );
  }

  @override
  $CakesTable createAlias(String alias) {
    return $CakesTable(attachedDatabase, alias);
  }
}

class Cake extends DataClass implements Insertable<Cake> {
  final int id;
  final String name;
  final int yummyness;
  const Cake({required this.id, required this.name, required this.yummyness});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['yummyness'] = Variable<int>(yummyness);
    return map;
  }

  CakesCompanion toCompanion(bool nullToAbsent) {
    return CakesCompanion(
      id: Value(id),
      name: Value(name),
      yummyness: Value(yummyness),
    );
  }

  factory Cake.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cake(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      yummyness: serializer.fromJson<int>(json['yummyness']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'yummyness': serializer.toJson<int>(yummyness),
    };
  }

  Cake copyWith({int? id, String? name, int? yummyness}) => Cake(
    id: id ?? this.id,
    name: name ?? this.name,
    yummyness: yummyness ?? this.yummyness,
  );
  Cake copyWithCompanion(CakesCompanion data) {
    return Cake(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      yummyness: data.yummyness.present ? data.yummyness.value : this.yummyness,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cake(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('yummyness: $yummyness')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, yummyness);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cake &&
          other.id == this.id &&
          other.name == this.name &&
          other.yummyness == this.yummyness);
}

class CakesCompanion extends UpdateCompanion<Cake> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> yummyness;
  const CakesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.yummyness = const Value.absent(),
  });
  CakesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int yummyness,
  }) : name = Value(name),
       yummyness = Value(yummyness);
  static Insertable<Cake> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? yummyness,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (yummyness != null) 'yummyness': yummyness,
    });
  }

  CakesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? yummyness,
  }) {
    return CakesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      yummyness: yummyness ?? this.yummyness,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (yummyness.present) {
      map['yummyness'] = Variable<int>(yummyness.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CakesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('yummyness: $yummyness')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CakesTable cakes = $CakesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cakes];
}

typedef $$CakesTableCreateCompanionBuilder =
    CakesCompanion Function({
      Value<int> id,
      required String name,
      required int yummyness,
    });
typedef $$CakesTableUpdateCompanionBuilder =
    CakesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> yummyness,
    });

class $$CakesTableFilterComposer extends Composer<_$AppDatabase, $CakesTable> {
  $$CakesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get yummyness => $composableBuilder(
    column: $table.yummyness,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CakesTableOrderingComposer
    extends Composer<_$AppDatabase, $CakesTable> {
  $$CakesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get yummyness => $composableBuilder(
    column: $table.yummyness,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CakesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CakesTable> {
  $$CakesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get yummyness =>
      $composableBuilder(column: $table.yummyness, builder: (column) => column);
}

class $$CakesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CakesTable,
          Cake,
          $$CakesTableFilterComposer,
          $$CakesTableOrderingComposer,
          $$CakesTableAnnotationComposer,
          $$CakesTableCreateCompanionBuilder,
          $$CakesTableUpdateCompanionBuilder,
          (Cake, BaseReferences<_$AppDatabase, $CakesTable, Cake>),
          Cake,
          PrefetchHooks Function()
        > {
  $$CakesTableTableManager(_$AppDatabase db, $CakesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CakesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CakesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CakesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> yummyness = const Value.absent(),
              }) => CakesCompanion(id: id, name: name, yummyness: yummyness),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int yummyness,
              }) => CakesCompanion.insert(
                id: id,
                name: name,
                yummyness: yummyness,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CakesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CakesTable,
      Cake,
      $$CakesTableFilterComposer,
      $$CakesTableOrderingComposer,
      $$CakesTableAnnotationComposer,
      $$CakesTableCreateCompanionBuilder,
      $$CakesTableUpdateCompanionBuilder,
      (Cake, BaseReferences<_$AppDatabase, $CakesTable, Cake>),
      Cake,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CakesTableTableManager get cakes =>
      $$CakesTableTableManager(_db, _db.cakes);
}
