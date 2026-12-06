part of 'algorithms_bloc.dart';

@immutable
sealed class AlgorithmsState {
  const AlgorithmsState();
}

// 1. Начальное состояние (данные еще не загружены)
final class AlgorithmsInitial extends AlgorithmsState {
  const AlgorithmsInitial();
}

// 2. Состояние загрузки
final class AlgorithmsLoading extends AlgorithmsState {
  const AlgorithmsLoading();
}

// 3. Состояние успешной загрузки
final class AlgorithmsLoaded extends AlgorithmsState {
  final List<SortingAlgorithm> algorithms;
  final List<String> images;

  const AlgorithmsLoaded({
    required this.algorithms,
    required this.images,
  });
}

// 4. Состояние ошибки
final class AlgorithmsError extends AlgorithmsState {
  final String message;

  const AlgorithmsError(this.message);
}
