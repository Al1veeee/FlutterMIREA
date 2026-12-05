// Основной экран с нижней панелью NavigationBar и адаптивной вёрсткой
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';

import 'detail_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0; // 0 - главная, 1 - профиль
  // Пункты списка
  final List<Map<String, String>> _items = [
    {
      "title": "Пузырьковая сортировка",
      "img": "assets/images/image3.png",
      "desc":
          "Соседние элементы сравниваются и меняются местами, пока массив "
          "не станет упорядоченным. Сложность O(n²).",
    },
    {
      "title": "Сортировка выбором",
      "img": "assets/images/image4.png",
      "desc":
          "На каждом шаге находится минимальный элемент и ставится в "
          "начало неотсортированной части. Сложность O(n²).",
    },
    {
      "title": "Быстрая сортировка",
      "img": "assets/images/image5.png",
      "desc":
          "Массив делится опорным элементом на две части, каждая "
          "сортируется рекурсивно. Сложность O(n log n).",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_index == 0 ? "АЛГОРИТМЫ ДАННЫХ" : "ПРОФИЛЬ")),
      body: _index == 0 ? _mainPage() : const ProfilePage(),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFFB5F04F),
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
          // Карточки пунктов
          if (isWide)
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: _items.map(_card).toList(),
            )
          else
            Column(children: _items.map(_card).toList()),
          SizedBox(height: gap),
          const Text("Алимханов Д.Р. ИКБО-64-23"),
        ],
      ),
    );
  }

  // Картинка в рамке
  Widget _picture(String path) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(path, fit: BoxFit.cover),
      ),
    );
  }

  // Карточка одного пункта
  Widget _card(Map<String, String> item) {
    return Card(
      child: ListTile(
        title: Text(item["title"]!),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(
                title: item["title"]!,
                description: item["desc"]!,
                image: item["img"]!,
              ),
            ),
          );
        },
      ),
    );
  }
}
