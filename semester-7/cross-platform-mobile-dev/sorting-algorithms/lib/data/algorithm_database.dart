import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

part 'algorithm_database.g.dart';

@DataClassName('AlgorithmRow')
class Algorithms extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get shortDescription => text()();
  TextColumn get fullDescription => text()();
  TextColumn get imagePath => text()();
}

@lazySingleton
@DriftDatabase(tables: [Algorithms])
class AppDatabase extends _$AppDatabase {
  AppDatabase()
      : super(
    driftDatabase(
      name: 'algorithms_drift',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    ),
  );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await batch((batch) {
        batch.insertAll(algorithms, [
          AlgorithmsCompanion.insert(
            title: 'Пузырьковая сортировка',
            shortDescription:
            'Попарное сравнение и обмен соседних элементов. Сложность O(n²).',
            fullDescription:
            'Пузырьковая сортировка (Bubble Sort) — простой алгоритм, который многократно проходит по списку, сравнивает соседние элементы и меняет их местами, если они находятся в неправильном порядке. Проходы повторяются до полной сортировки.',
            imagePath: 'assets/images/sort1.png',
          ),
          AlgorithmsCompanion.insert(
            title: 'Быстрая сортировка (Quick)',
            shortDescription:
            'Разделение относительно опорного элемента. O(n log n).',
            fullDescription:
            'Быстрая сортировка (Quick Sort) использует стратегию «разделяй и властвуй». Выбирается опорный элемент, массив делится на элементы меньше и больше опорного, после чего обе части сортируются рекурсивно.',
            imagePath: 'assets/images/sort2.png',
          ),
          AlgorithmsCompanion.insert(
            title: 'Сортировка слиянием (Merge)',
            shortDescription:
            'Деление пополам и слияние отсортированных частей.',
            fullDescription:
            'Сортировка слиянием (Merge Sort) делит исходный массив на две примерно равные части, рекурсивным образом сортирует каждую из них и затем объединяет два отсортированных подмассива в один.',
            imagePath: 'assets/images/sort3.png',
          ),
          AlgorithmsCompanion.insert(
            title: 'Сортировка вставками',
            shortDescription:
            'Последовательная вставка элемента на нужное место.',
            fullDescription:
            'Сортировка вставками (Insertion Sort) поочередно берет элементы из неотсортированной части списка и вставляет их в правильную позицию уже отсортированной левой части.',
            imagePath: 'assets/images/sort4.png',
          ),
        ]);
      });
    },
  );
}
