part of 'algorithms_bloc.dart';

@immutable
sealed class AlgorithmsEvent {
  const AlgorithmsEvent();
}

// Событие загрузки списка алгоритмов и изображений
final class LoadAlgorithmsEvent extends AlgorithmsEvent {
  const LoadAlgorithmsEvent();
}
