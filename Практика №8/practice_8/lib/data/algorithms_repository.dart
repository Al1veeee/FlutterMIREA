import '../models/sort_algorithm.dart';

abstract interface class AlgorithmsRepository {
  Future<List<SortAlgorithm>> getAll();
  Future<int> create({
    required String title,
    required String fullDescription,
    required String image,
  });
  Future<bool> update(SortAlgorithm algorithm);
  Future<bool> delete(int id);
}
