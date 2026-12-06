import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_9/data/algorithms_repository.dart';
import 'package:practice_9/data/database/app_database.dart';
import 'package:practice_9/data/drift_algorithms_repository.dart';
import 'package:practice_9/di/di.dart';
import 'package:practice_9/models/sort_algorithm.dart';
import 'package:practice_9/pages/home/bloc/home_bloc.dart';

void main() {
  test('Начальные данные, CRUD и повторное открытие файла SQLite', () async {
    final directory = await Directory.systemTemp.createTemp('practice9_');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}/algorithms.sqlite');
    final db = AppDatabase.forTesting(NativeDatabase(file));
    final repository = DriftAlgorithmsRepository(db);
    final original = await repository.getAll();
    expect(original.map((a) => a.title), [
      'Пузырьковая сортировка',
      'Сортировка выбором',
      'Быстрая сортировка',
    ]);
    expect(original.first.image, 'assets/images/image3.png');
    final id = await repository.create(
      title: 'Черновик',
      fullDescription: 'Описание',
      image: original.first.image,
    );
    expect(
      await repository.update(
        SortAlgorithm(
          id: id,
          title: 'Готово',
          fullDescription: 'Обновлено',
          image: original.last.image,
        ),
      ),
      isTrue,
    );
    expect(await repository.delete(original.first.id), isTrue);
    await db.close();
    final reopened = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(reopened.close);
    final rows = await DriftAlgorithmsRepository(reopened).getAll();
    expect(rows.map((a) => a.id), [original[1].id, original[2].id, id]);
    expect(rows.last.title, 'Готово');
    expect(rows.last.fullDescription, 'Обновлено');
    expect(rows.last.image, original.last.image);
  });

  test('BLoC из DI читает базу через общий репозиторий', () async {
    setupDI();
    addTearDown(() => getIt.reset());
    expect(getIt.isRegistered<AppDatabase>(), isTrue);
    await getIt.unregister<AppDatabase>();
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    getIt.registerSingleton<AppDatabase>(db);
    expect(
      identical(getIt<AlgorithmsRepository>(), getIt<AlgorithmsRepository>()),
      isTrue,
    );
    final first = getIt<HomeBloc>();
    final second = getIt<HomeBloc>();
    expect(identical(first, second), isFalse);
    final loaded = first.stream.firstWhere((s) => s is HomeLoaded);
    first.add(const LoadAlgorithmsEvent());
    expect(((await loaded) as HomeLoaded).algorithms, hasLength(3));
    await first.close();
    await second.close();
    await getIt<AppDatabase>().close();
  });
}
