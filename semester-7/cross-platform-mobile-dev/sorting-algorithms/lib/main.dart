import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SortingAlgorithmsPage(),
    );
  }
}

class SortingAlgorithmsPage extends StatelessWidget {
  const SortingAlgorithmsPage({super.key});

  // Список изображений для горизонтального ListView
  static const List<String> _images = [
    'assets/images/sort1.png',
    'assets/images/sort2.png',
    'assets/images/sort3.png',
    'assets/images/sort4.png',
    'assets/images/sort5.png',
  ];

  // Список алгоритмов с короткими описаниями для карточек
  static const List<Map<String, String>> _algorithms = [
    {
      'title': 'Пузырьковая сортировка',
      'subtitle': 'Попарное сравнение и обмен соседних элементов. Сложность O(n²).',
    },
    {
      'title': 'Быстрая сортировка (Quick)',
      'subtitle': 'Разделение массива относительно опорного элемента. Сложность O(n log n).',
    },
    {
      'title': 'Сортировка слиянием (Merge)',
      'subtitle': 'Рекурсивное деление пополам и слияние отсортированных частей.',
    },
    {
      'title': 'Сортировка вставками',
      'subtitle': 'Последовательная вставка каждого элемента на нужное место.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Алгоритмы сортировки',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontFamily: 'CustomTitleFont',
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.lightGreenAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Название ПО
            const Text(
              'Алгоритмы сортировки',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            // Описание ПО
            const Text(
              'Алгоритмы сортировки — это методы упорядочивания элементов '
                  'в списке или массиве по возрастанию или убыванию. Они лежат '
                  'в основе эффективного поиска и обработки данных.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            // Горизонтальный ListView с изображениями со скругленными углами
            SizedBox(
              height: 150,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _images.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return Container(
                    width: 180,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black54, width: 1.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                          _images[index],
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Вертикальный ListView в форме карточек с ListTile и SnackBar
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _algorithms.length,
              itemBuilder: (context, index) {
                final item = _algorithms[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: Colors.black45, width: 1),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.sort, color: Colors.green),
                    title: Text(
                      item['title']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(item['subtitle']!),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // Очищаем предыдущий SnackBar, чтобы уведомления не копились при быстрых кликах
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Выбран алгоритм: ${item['title']}'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                );
              },
            ),

            const SizedBox(height: 12),
            const Divider(color: Colors.grey, thickness: 1),
            const SizedBox(height: 12),

            // Иконка и ФИО номер группы
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person_outline,
                  size: 36,
                  color: Colors.black87,
                ),
                SizedBox(width: 12),
                Text(
                  'Волков А.В., ИКБО-66-23',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
