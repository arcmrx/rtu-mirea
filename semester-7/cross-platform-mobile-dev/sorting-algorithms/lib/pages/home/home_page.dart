import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/sorting_algorithm.dart';
import '../../routes.dart';
import '../profile_page.dart';
import 'bloc/algorithms_bloc.dart';
import '../../di/di.dart';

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

    return BlocProvider(
      create: (_) => getIt<AlgorithmsBloc>()..add(const LoadAlgorithmsEvent()),
      child: Scaffold(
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
      ),
    );
  }
}

class SortingAlgorithmsHomeContent extends StatelessWidget {
  final ValueChanged<int> onSwitchTab;

  const SortingAlgorithmsHomeContent({super.key, required this.onSwitchTab});

  @override
  Widget build(BuildContext context) {
    final bool isDesktopOrWeb = kIsWeb ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux;
    final double platformPadding = isDesktopOrWeb ? 36.0 : 16.0;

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
      body: BlocBuilder<AlgorithmsBloc, AlgorithmsState>(
        builder: (context, state) {
          switch (state) {
            case AlgorithmsInitial():
              return Center(
                child: ElevatedButton(
                  onPressed: () {
                    context
                        .read<AlgorithmsBloc>()
                        .add(const LoadAlgorithmsEvent());
                  },
                  child: const Text('Загрузить алгоритмы'),
                ),
              );

            case AlgorithmsLoading():
              return const Center(child: CircularProgressIndicator());

            case AlgorithmsError(:final message):
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message, style: const TextStyle(color: Colors.red)),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        context
                            .read<AlgorithmsBloc>()
                            .add(const LoadAlgorithmsEvent());
                      },
                      child: const Text('Повторить'),
                    ),
                  ],
                ),
              );

            case AlgorithmsLoaded(:final algorithms, :final images):
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Алгоритмы сортировки',
                      textAlign: TextAlign.center,
                      style:
                      TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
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
                        itemCount: images.length,
                        separatorBuilder: (context, index) =>
                        const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          return Container(
                            width: 180,
                            decoration: BoxDecoration(
                              border:
                              Border.all(color: Colors.black54, width: 1.5),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                  images[index],
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    SizedBox(height: platformPadding),

                    // Адаптивный вывод карточек
                    if (algorithms.isEmpty)
                      const Center(child: Text('Список алгоритмов пуст'))
                    else if (isWideScreen)
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 3.2,
                        ),
                        itemCount: algorithms.length,
                        itemBuilder: (context, index) =>
                            _buildAlgorithmCard(context, algorithms[index]),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: algorithms.length,
                        itemBuilder: (context, index) =>
                            _buildAlgorithmCard(context, algorithms[index]),
                      ),

                    SizedBox(height: platformPadding),
                    const Divider(color: Colors.grey, thickness: 1),
                    const SizedBox(height: 12),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person_outline,
                            size: 36, color: Colors.black87),
                        SizedBox(width: 12),
                        Text(
                          'Волков А.В., ИКБО-66-23',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
              );
          }
        },
      ),
    );
  }

  Widget _buildAlgorithmCard(BuildContext context, SortingAlgorithm item) {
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
            item.title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            item.shortDescription,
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
            if (result is int) {
              onSwitchTab(result);
            }
          },
        ),
      ),
    );
  }
}
