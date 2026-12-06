import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../models/sort_algorithm.dart';
import 'algorithms_repository.dart';
import 'database/app_database.dart';

@LazySingleton(as: AlgorithmsRepository)
class DriftAlgorithmsRepository implements AlgorithmsRepository {
  final AppDatabase _db;
  DriftAlgorithmsRepository(this._db);

  @override
  Future<List<SortAlgorithm>> getAll() async {
    final rows = await (_db.select(
      _db.algorithmEntries,
    )..orderBy([(row) => OrderingTerm.asc(row.id)])).get();
    return rows
        .map(
          (r) => SortAlgorithm(
            id: r.id,
            title: r.title,
            fullDescription: r.fullDescription,
            image: r.imagePath,
          ),
        )
        .toList();
  }

  @override
  Future<int> create({
    required String title,
    required String fullDescription,
    required String image,
  }) => _db
      .into(_db.algorithmEntries)
      .insert(
        AlgorithmEntriesCompanion.insert(
          title: title,
          fullDescription: fullDescription,
          imagePath: image,
        ),
      );

  @override
  Future<bool> update(SortAlgorithm algorithm) => _db
      .update(_db.algorithmEntries)
      .replace(
        AlgorithmEntry(
          id: algorithm.id,
          title: algorithm.title,
          fullDescription: algorithm.fullDescription,
          imagePath: algorithm.image,
        ),
      );

  @override
  Future<bool> delete(int id) async =>
      await (_db.delete(
        _db.algorithmEntries,
      )..where((row) => row.id.equals(id))).go() ==
      1;
}
