import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../mock/algorithms_data.dart';
import '../../../models/sorting_algorithm.dart';

part 'algorithms_event.dart';
part 'algorithms_state.dart';

class AlgorithmsBloc extends Bloc<AlgorithmsEvent, AlgorithmsState> {
  AlgorithmsBloc() : super(const AlgorithmsInitial()) {
    on<LoadAlgorithmsEvent>(_onLoadAlgorithms);
  }

  Future<void> _onLoadAlgorithms(
      LoadAlgorithmsEvent event,
      Emitter<AlgorithmsState> emit,
      ) async {
    emit(const AlgorithmsLoading());
    try {
      // Имитация задержки получения данных
      await Future.delayed(const Duration(milliseconds: 600));
      emit(const AlgorithmsLoaded(
        algorithms: algorithmsList,
        images: sortingImages,
      ));
    } catch (e) {
      emit(const AlgorithmsError('Не удалось загрузить список алгоритмов'));
    }
  }
}
