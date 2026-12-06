import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

part 'app_database.g.dart';

class AlgorithmEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get fullDescription => text()();
  TextColumn get imagePath => text()();
}

@lazySingleton
@DriftDatabase(tables: [AlgorithmEntries])
class AppDatabase extends _$AppDatabase {
  @factoryMethod
  AppDatabase()
    : super(
        driftDatabase(
          name: 'sorting_algorithms',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ),
      );

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await batch(
        (batch) => batch.insertAll(algorithmEntries, [
          AlgorithmEntriesCompanion.insert(
            title: 'Пузырьковая сортировка',
            fullDescription:
                'Пузырьковая сортировка — алгоритм, при котором соседние элементы '
                'сравниваются и меняются местами, если стоят в неверном порядке. '
                'Проходы по массиву повторяются, пока не будет выполнено ни одной '
                'перестановки. Сложность в среднем и худшем случае — O(n²).',
            imagePath: 'assets/images/image3.png',
          ),
          AlgorithmEntriesCompanion.insert(
            title: 'Сортировка выбором',
            fullDescription:
                'Сортировка выбором — на каждом шаге в неотсортированной части '
                'массива находится минимальный элемент и меняется местами с первым '
                'элементом этой части. Число сравнений не зависит от исходного '
                'порядка данных, сложность — O(n²).',
            imagePath: 'assets/images/image4.png',
          ),
          AlgorithmEntriesCompanion.insert(
            title: 'Быстрая сортировка',
            fullDescription:
                'Быстрая сортировка — массив делится опорным элементом на две части: '
                'меньшие элементы слева, большие справа. Каждая часть сортируется '
                'рекурсивно. Средняя сложность — O(n log n), в худшем случае — O(n²).',
            imagePath: 'assets/images/image5.png',
          ),
        ]),
      );
    },
  );
}
