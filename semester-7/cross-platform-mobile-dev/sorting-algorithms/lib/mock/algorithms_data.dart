import '../models/sorting_algorithm.dart';

const List<String> sortingImages = [
  'assets/images/sort1.png',
  'assets/images/sort2.png',
  'assets/images/sort3.png',
  'assets/images/sort4.png',
  'assets/images/sort5.png',
];

const List<SortingAlgorithm> algorithmsList = [
  SortingAlgorithm(
    title: 'Пузырьковая сортировка',
    shortDescription: 'Попарное сравнение и обмен соседних элементов. Сложность O(n²).',
    fullDescription:
    'Пузырьковая сортировка (Bubble Sort) — простой алгоритм, который многократно проходит по списку, сравнивает соседние элементы и меняет их местами, если они находятся в неправильном порядке. Проходы повторяются до полной сортировки.',
    imagePath: 'assets/images/sort1.png',
  ),
  SortingAlgorithm(
    title: 'Быстрая сортировка (Quick)',
    shortDescription: 'Разделение относительно опорного элемента. O(n log n).',
    fullDescription:
    'Быстрая сортировка (Quick Sort) использует стратегию «разделяй и властвуй». Выбирается опорный элемент, массив делится на элементы меньше и больше опорного, после чего обе части сортируются рекурсивно.',
    imagePath: 'assets/images/sort2.png',
  ),
  SortingAlgorithm(
    title: 'Сортировка слиянием (Merge)',
    shortDescription: 'Деление пополам и слияние отсортированных частей.',
    fullDescription:
    'Сортировка слиянием (Merge Sort) делит исходный массив на две примерно равные части, рекурсивно сортирует каждую из них и затем объединяет два отсортированных подмассива в один.',
    imagePath: 'assets/images/sort3.png',
  ),
  SortingAlgorithm(
    title: 'Сортировка вставками',
    shortDescription: 'Последовательная вставка элемента на нужное место.',
    fullDescription:
    'Сортировка вставками (Insertion Sort) поочередно берет элементы из неотсортированной части списка и вставляет их в правильную позицию уже отсортированной левой части.',
    imagePath: 'assets/images/sort4.png',
  ),
];
