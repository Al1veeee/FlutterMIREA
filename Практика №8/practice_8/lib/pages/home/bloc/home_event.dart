part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {
  const HomeEvent();
}

// Событие: загрузить список алгоритмов сортировки
final class LoadAlgorithmsEvent extends HomeEvent {
  const LoadAlgorithmsEvent();
}
