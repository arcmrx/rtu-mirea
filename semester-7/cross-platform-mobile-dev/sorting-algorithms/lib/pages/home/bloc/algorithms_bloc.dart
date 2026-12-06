import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../data/algorithms_repository.dart';
import '../../../models/sorting_algorithm.dart';

part 'algorithms_event.dart';
part 'algorithms_state.dart';

@injectable
class AlgorithmsBloc extends Bloc<AlgorithmsEvent, AlgorithmsState> {
  final AlgorithmsRepository repository;

  AlgorithmsBloc(this.repository) : super(const AlgorithmsInitial()) {
    on<LoadAlgorithmsEvent>(_onLoadAlgorithms);
  }

  Future<void> _onLoadAlgorithms(
      LoadAlgorithmsEvent event,
      Emitter<AlgorithmsState> emit,
      ) async {
    emit(const AlgorithmsLoading());
    try {
      final algorithms = await repository.fetchAlgorithms();
      final images = algorithms.map((e) => e.imagePath).toList();
      emit(AlgorithmsLoaded(
        algorithms: algorithms,
        images: images,
      ));
    } catch (e) {
      debugPrint('Ошибка загрузки данных из БД: $e');
      emit(const AlgorithmsError('Не удалось загрузить данные из локальной БД'));
    }
  }
}
