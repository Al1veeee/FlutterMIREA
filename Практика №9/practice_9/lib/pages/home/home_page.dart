// Основной экран: нижняя панель NavigationBar, адаптивная вёрстка,
// список алгоритмов управляется блоком HomeBloc
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';

import '../../theme/theme_action.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/sort_algorithm.dart';
import '../../routes.dart';
import '../profile_page.dart';
import 'bloc/home_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0; // 0 - главная, 1 - профиль
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: const [ThemeAction()],
        title: Text(_index == 0 ? "АЛГОРИТМЫ ДАННЫХ" : "ПРОФИЛЬ"),
      ),
      body: _index == 0 ? _mainPage() : const ProfilePage(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: "Главная"),
          NavigationDestination(icon: Icon(Icons.person), label: "Профиль"),
        ],
      ),
    );
  }

  // Содержимое вкладки "Главная"
  Widget _mainPage() {
    // Адаптивность 1: ширина экрана больше 600 - пункты в 2 столбца
    final bool isWide = MediaQuery.of(context).size.width > 600;
    // Адаптивность 2: на десктопе и вебе отступы больше
    final bool isDesktop =
        kIsWeb ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux;
    final double gap = isDesktop ? 40 : 16;
    return SingleChildScrollView(
      padding: EdgeInsets.all(gap),
      child: Column(
        children: [
          const Text(
            "Алгоритмы сортировки данных",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: gap / 2),
          const Text(
            "Методы упорядочивания элементов последовательности по заданному "
            "критерию. Основные операции - сравнение и перестановка.",
            textAlign: TextAlign.center,
          ),
          SizedBox(height: gap),
          // Две картинки в ряд
          Row(
            children: [
              Expanded(child: _picture("assets/images/image1.png")),
              const SizedBox(width: 12),
              Expanded(child: _picture("assets/images/image2.png")),
            ],
          ),
          SizedBox(height: gap),
          // Список алгоритмов: содержимое зависит от состояния блока
          BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              switch (state) {
                case HomeInitial():
                  return const Padding(
                    padding: EdgeInsets.all(24),
                    child: Text("Данные ещё не загружены"),
                  );
                case HomeLoading():
                  return const Padding(
                    padding: EdgeInsets.all(24),
                    child: CircularProgressIndicator(),
                  );
                case HomeError(:final message):
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Text(message),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () => context.read<HomeBloc>().add(
                            const LoadAlgorithmsEvent(),
                          ),
                          child: const Text("Повторить"),
                        ),
                      ],
                    ),
                  );
                case HomeLoaded(:final algorithms):
                  return algorithms.isEmpty
                      ? const Text('Список алгоритмов пуст')
                      : _list(algorithms, isWide);
              }
            },
          ),
          SizedBox(height: gap),
          const Text("Алимханов Д.Р. ИКБО-64-23"),
        ],
      ),
    );
  }

  // Список карточек: в две колонки на широком экране, иначе в столбец
  Widget _list(List<SortAlgorithm> items, bool isWide) {
    if (isWide) {
      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        childAspectRatio: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: items.map(_card).toList(),
      );
    }
    return Column(children: items.map(_card).toList());
  }

  // Картинка в рамке
  Widget _picture(String path) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.outline),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(path, fit: BoxFit.cover),
      ),
    );
  }

  // Карточка одного алгоритма
  Widget _card(SortAlgorithm item) {
    return Card(
      child: ListTile(
        title: Text(item.title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () =>
            Navigator.pushNamed(context, Routes.detail, arguments: item),
      ),
    );
  }
}
