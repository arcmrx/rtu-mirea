import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../routes.dart';
import 'profile_page.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _selectedIndex = 0;

  void _onSelectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      SortingAlgorithmsHomeContent(onSwitchTab: _onSelectTab),
      ProfilePage(onBackToHome: () => _onSelectTab(0)),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.lightGreenAccent.withOpacity(0.4),
        indicatorColor: Colors.lightGreenAccent,
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onSelectTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}

class SortingAlgorithmsHomeContent extends StatelessWidget {
  final ValueChanged<int> onSwitchTab;

  const SortingAlgorithmsHomeContent({super.key, required this.onSwitchTab});

  static const List<String> _images = [
    'assets/images/sort1.png',
    'assets/images/sort2.png',
    'assets/images/sort3.png',
    'assets/images/sort4.png',
    'assets/images/sort5.png',
  ];

  static const List<Map<String, String>> _algorithms = [
    {
      'title': 'Пузырьковая сортировка',
      'subtitle': 'Попарное сравнение и обмен элементов. Сложность O(n²).',
      'image': 'assets/images/sort1.png',
      'description':
      'Пузырьковая сортировка (Bubble Sort) — простой алгоритм, который многократно проходит по списку, сравнивает соседние элементы и меняет их местами, если они находятся в неправильном порядке. Проходы повторяются до полной сортировки.',
    },
    {
      'title': 'Быстрая сортировка (Quick)',
      'subtitle': 'Разделение относительно опорного элемента. O(n log n).',
      'image': 'assets/images/sort2.png',
      'description':
      'Быстрая сортировка (Quick Sort) использует стратегию «разделяй и властвуй». Выбирается опорный элемент, массив делится на элементы меньше и больше опорного, после чего обе части сортируются рекурсивно.',
    },
    {
      'title': 'Сортировка слиянием (Merge)',
      'subtitle': 'Деление пополам и слияние отсортированных частей.',
      'image': 'assets/images/sort3.png',
      'description':
      'Сортировка слиянием (Merge Sort) делит исходный массив на две примерно равные части, рекурсивно сортирует каждую из них и затем объединяет два отсортированных подмассива в один.',
    },
    {
      'title': 'Сортировка вставками',
      'subtitle': 'Последовательная вставка элемента на нужное место.',
      'image': 'assets/images/sort4.png',
      'description':
      'Сортировка вставками (Insertion Sort) поочередно берет элементы из неотсортированной части списка и вставляет их в правильную позицию уже отсортированной левой части.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Адаптивный вертикальный отступ
    final bool isDesktopOrWeb = kIsWeb ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux;
    final double platformPadding = isDesktopOrWeb ? 36.0 : 16.0;

    // Проверка ширины экрана для адаптивной сетки
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final bool isWideScreen = screenWidth > 600;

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
            const Text(
              'Алгоритмы сортировки',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: platformPadding),
            const Text(
              'Алгоритмы сортировки — это методы упорядочивания элементов '
                  'в списке или массиве по возрастанию или убыванию. Они лежат '
                  'в основе эффективного поиска и обработки данных.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: platformPadding),

            // Горизонтальный ListView с картинками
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

            SizedBox(height: platformPadding),

            // Адаптивный вывод карточек: 2 столбца при ширине > 600, иначе 1 столбец
            if (isWideScreen)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 3.2,
                ),
                itemCount: _algorithms.length,
                itemBuilder: (context, index) =>
                    _buildAlgorithmCard(context, _algorithms[index]),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _algorithms.length,
                itemBuilder: (context, index) =>
                    _buildAlgorithmCard(context, _algorithms[index]),
              ),

            SizedBox(height: platformPadding),
            const Divider(color: Colors.grey, thickness: 1),
            const SizedBox(height: 12),

            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_outline, size: 36, color: Colors.black87),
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

  Widget _buildAlgorithmCard(BuildContext context, Map<String, String> item) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.black45, width: 1),
      ),
      child: Center(
        child: ListTile(
          leading: const Icon(Icons.sort, color: Colors.green),
          title: Text(
            item['title']!,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            item['subtitle']!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () async {
            final result = await Navigator.pushNamed(
              context,
              Routes.detail,
              arguments: item,
            );
            // Если на экране детализации в NavigationBar выбрали Профиль(1)
            if (result is int) {
              onSwitchTab(result);
            }
          },
        ),
      ),
    );
  }
}
