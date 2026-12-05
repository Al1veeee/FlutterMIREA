import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      home: const AboutPage(),
    );
  }
}

final List<String> images = [
  "assets/images/image1.png",
  "assets/images/image2.png",
  "assets/images/image3.png",
  "assets/images/image4.png",
  "assets/images/image5.png",
];
final List<String> lines = [
  "Сортировка слиянием",
  "Сортировка вставками",
  "Сортировка выбором",
  "Пузырьковая сортировка",
  "Быстрая сортировка",
];

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.yellow,
        title: const Text(
          "Алгоритмы данных",
          style: TextStyle(
            color: Colors.black, // Цвет
            fontSize: 22, // Размер
            //fontWeight: FontWeight.bold, // жирность
            //fontStyle: FontStyle.italic, // курсив
            //letterSpacing: 1.5, // расстояние между буквами
            //decoration: TextDecoration.underline, // подчёркивание
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Text(
              "Алгоритмы сортировки данных",
              style: TextStyle(fontSize: 22),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Методы упорядочивания элементов последовательности по заданному критерию (по возрастанию, убыванию, алфавиту). Основные операции — сравнение и перестановка элементов.",
              style: TextStyle(fontSize: 18),
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: images.length,
              itemBuilder: (context, index) {
                return Container(
                  width: 60,
                  margin: const EdgeInsets.only(left: 15, right: 5, top: 20),
                  decoration: BoxDecoration(
                    color: Colors.blueGrey,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Image.asset(images[index], fit: BoxFit.cover),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Flexible(
            child: ListView.builder(
              itemCount: lines.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.computer, color: Colors.yellow),
                  title: Text(lines[index]),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.grey,
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Выбран: ${lines[index]}"),
                        action: SnackBarAction(
                          label: "Close",
                          onPressed: () {
                            ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          },
                        ),
                        // duration: const Duration(seconds: 3),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Row(
            children: [
              const SizedBox(width: 10),
              const Icon(Icons.person, color: Colors.yellow),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  "Алимханов Дени Русланович ИКБО-64-23",
                  style: TextStyle(fontSize: 17, color: Colors.black),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
