import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../models/sorting_algorithm.dart';
import 'algorithm_database.dart' as db;

@lazySingleton
class AlgorithmsRepository {
  final db.AppDatabase _db;

  AlgorithmsRepository(this._db);

  // Read: получение всех алгоритмов из локальной БД
  Future<List<SortingAlgorithm>> fetchAlgorithms() async {
    final List<db.AlgorithmRow> rows = await _db.select(_db.algorithms).get();
    return rows
        .map(
          (row) => SortingAlgorithm(
        id: row.id,
        title: row.title,
        shortDescription: row.shortDescription,
        fullDescription: row.fullDescription,
        imagePath: row.imagePath,
      ),
    )
        .toList();
  }

  // Create: добавление нового алгоритма
  Future<int> addAlgorithm(SortingAlgorithm item) {
    return _db.into(_db.algorithms).insert(
      db.AlgorithmsCompanion.insert(
        title: item.title,
        shortDescription: item.shortDescription,
        fullDescription: item.fullDescription,
        imagePath: item.imagePath,
      ),
    );
  }

  // Update: обновление существующего алгоритма
  Future<bool> updateAlgorithm(SortingAlgorithm item) {
    return (_db.update(_db.algorithms)..where((t) => t.id.equals(item.id)))
        .write(
      db.AlgorithmsCompanion(
        title: Value(item.title),
        shortDescription: Value(item.shortDescription),
        fullDescription: Value(item.fullDescription),
        imagePath: Value(item.imagePath),
      ),
    )
        .then((count) => count > 0);
  }

  // Delete: удаление алгоритма по id
  Future<int> deleteAlgorithm(int id) {
    return (_db.delete(_db.algorithms)..where((t) => t.id.equals(id))).go();
  }
}
