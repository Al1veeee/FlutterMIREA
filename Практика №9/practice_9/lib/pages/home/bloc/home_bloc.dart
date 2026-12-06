import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

import '../../../data/algorithms_repository.dart';
import '../../../models/sort_algorithm.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final AlgorithmsRepository _repository;

  HomeBloc(this._repository) : super(const HomeInitial()) {
    on<LoadAlgorithmsEvent>((event, emit) async {
      emit(const HomeLoading());
      try {
        emit(HomeLoaded(await _repository.getAll()));
      } catch (error, stack) {
        addError(error, stack);
        emit(const HomeError('Не удалось загрузить алгоритмы'));
      }
    });
  }
}
