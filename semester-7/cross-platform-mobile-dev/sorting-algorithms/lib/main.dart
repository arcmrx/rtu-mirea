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

class SortingAlgorithmsPage extends StatefulWidget {
  const SortingAlgorithmsPage({super.key});

  @override
  State<SortingAlgorithmsPage> createState() => _SortingAlgorithmsPageState();
}

class _SortingAlgorithmsPageState extends State<SortingAlgorithmsPage> {
  // Список из изображений сортировки
  final List<String> _images = [
    'assets/images/sort1.png',
    'assets/images/sort2.png',
    'assets/images/sort3.png',
    'assets/images/sort4.png',
    'assets/images/sort5.png',
  ];

  // Текущее изображение
  int _currentIndex = 0;

  // Смены изображения циклично
  void _nextImage() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Алгоритмы сортировки',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontFamily: 'CustomTitleFont', // Подключенный шрифт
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
            Container(
              padding: const EdgeInsets.all(16.0),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1.5),
              ),
              child: const Text(
                'Алгоритмы сортировки',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 16),

            // Описание ПО
            Container(
              padding: const EdgeInsets.all(16.0),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1.5),
              ),
              child: const Text(
                'Алгоритмы сортировки — это методы упорядочивания элементов '
                    'в списке или массиве по возрастанию или убыванию. Они лежат '
                    'в основе эффективного поиска и обработки данных.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),

            const SizedBox(height: 16),

            // картинка слева, список справа
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Левая часть - картинка меняется по нажатию, кнопка снизу
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: _nextImage, // Смена при нажатии на изображение
                        child: Container(
                          height: 180,
                          width: double.infinity,
                          padding: const EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 1.5),
                          ),
                          child: Image.asset(
                            _images[_currentIndex],
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _nextImage, // Смена при нажатии на кнопку
                          child: const Text('Следующая'),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 16),

                // Правая часть
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 180,
                    padding: const EdgeInsets.all(12.0),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1.5),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('1. Пузырьковая', style: TextStyle(fontSize: 15)),
                        SizedBox(height: 6),
                        Text('2. Быстрая (Quick)', style: TextStyle(fontSize: 15)),
                        SizedBox(height: 6),
                        Text('3. Слиянием (Merge)', style: TextStyle(fontSize: 15)),
                        SizedBox(height: 6),
                        Text('4. Вставками', style: TextStyle(fontSize: 15)),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Divider(color: Colors.grey, thickness: 1),
            const SizedBox(height: 16),

            // Иконка слева и ФИО номер группы справа
            Row(
              children: [
                // Левая часть
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 1.5),
                  ),
                  child: const Icon(
                    Icons.person_outline,
                    size: 40,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(width: 16),

                // Правая часть
                Expanded(
                  child: Container(
                    height: 60,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1.5),
                    ),
                    child: const Text(
                      'Волков А.В., ИКБО-66-23',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
