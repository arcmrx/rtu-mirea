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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Алгоритмы сортировки',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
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

            // Картинка слева и нумерованный список справа
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Левая часть
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 180,
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1.5),
                    ),
                    child: Image.network(
                      'https://img.icons8.com/?size=100&id=3617&format=png&color=000000',
                      fit: BoxFit.contain,
                    ),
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
