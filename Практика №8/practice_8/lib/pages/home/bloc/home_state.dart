part of 'home_bloc.dart';

@immutable
sealed class HomeState {
  const HomeState();
}

// Ничего не загружено (начальное состояние)
final class HomeInitial extends HomeState {
  const HomeInitial();
}

// Идёт загрузка данных
final class HomeLoading extends HomeState {
  const HomeLoading();
}

// Успешная загрузка: получен список алгоритмов
final class HomeLoaded extends HomeState {
  final List<SortAlgorithm> algorithms;
  const HomeLoaded(this.algorithms);
}

// Ошибка при загрузке
final class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
}
