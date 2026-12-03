import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class Cakes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get yummyness => integer()();
}

@DriftDatabase(tables: [Cakes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(
    name: 'app_database',
    web: DriftWebOptions(
              sqlite3Wasm: Uri.parse('sqlite3.wasm'),
              driftWorker: Uri.parse('drift_worker.js'),
            ),
  ));
  @override
  int get schemaVersion => 1;

  //operaciones CRUD
  Future<void> addCake(String name, int yummyness) {
    return managers.cakes.create(
      (item) => item(name: name, yummyness: yummyness),
    );
  }

  Stream<List<Cake>> watchCakes() {
    return managers.cakes.watch();
  }

  Future<void> updateCake(int id, int yummyness) {
    return managers.cakes
        .filter((f) => f.id.equals(id))
        .update((item) => item(yummyness: Value(yummyness)));
  }
  Future<void> deleteCake(int id){
    return managers.cakes
      .filter((f)=>f.id.equals(id))
      .delete();
  }
}
