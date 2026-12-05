import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../../mock/algorithms_data.dart';
import '../../../models/sort_algorithm.dart';
part 'home_event.dart';
part 'home_state.dart';

// Блок управления состоянием главного экрана
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  // Начальное состояние при создании блока - данные не загружены
  HomeBloc() : super(const HomeInitial()) {
    // Регистрация обработчика события загрузки
    on<LoadAlgorithmsEvent>(_onLoadAlgorithms);
  }
  // Обработчик события: имитация загрузки данных
  Future<void> _onLoadAlgorithms(
    LoadAlgorithmsEvent event,
    Emitter<HomeState> emit,
  ) async {
    // Переход в состояние загрузки - UI покажет индикатор
    emit(const HomeLoading());
    try {
      // Задержка имитирует обращение к внешнему источнику данных
      await Future.delayed(const Duration(milliseconds: 500));
      if (algorithms.isEmpty) {
        emit(const HomeError('Список алгоритмов пуст'));
        return;
      }
      // Новое состояние со списком алгоритмов
      emit(HomeLoaded(algorithms));
    } catch (e) {
      emit(const HomeError('Не удалось загрузить данные'));
    }
  }
}
