import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: AboutPage()
    );
  }
}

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
            fontSize: 22 // Размер
            //fontWeight: FontWeight.bold, // жирность
            //fontStyle: FontStyle.italic, // курсив
            //letterSpacing: 1.5,          // расстояние между буквами
            //decoration: TextDecoration.underline, // подчёркивание
          )
        )
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Алгоритмы сортировки данных",
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
            const SizedBox(height: 15),
            const Text("Методы упорядочивания элементов последовательности по заданному критерию (по возрастанию, убыванию, алфавиту). Основные операции — сравнение и перестановка элементов.",
              style: TextStyle(fontSize: 18, color: Colors.white)
            ),
            Row(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Image.network("https://habrastorage.org/r/w1560/getpro/habr/post_images/c31/58d/ce4/c3158dce470829f369957fe5e8b67095.png",
                    width: 200,
                    height: 200,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 4,
                    children: const [
                      Text("1. Пузырьковая", style: TextStyle(fontSize: 18)),
                      Text("2. Выбором", style: TextStyle(fontSize: 18)),
                      Text("3. Быстрая", style: TextStyle(fontSize: 18)),
                      Text("4. Слиянием", style: TextStyle(fontSize: 18)),
                      Text("5. Вставками", style: TextStyle(fontSize: 18)),
                    ],
                  )
                )
              ],
            ),
            Row(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Image.asset('assets/images/123.jpg',
                  width: 150,
                  height: 150,
                  fit:BoxFit.contain)
                ),
                const SizedBox(width: 10),
                Container(
                  width: 200,
                  height: 120,
                  color: Colors.grey,
                  child: Align(
                    alignment: Alignment.center,
                      child: Text("Алимханов Дени Русланович ИКБО-64-23",
                          style: TextStyle(fontSize: 18, color: Colors.black),
                          textAlign: TextAlign.center)
                  ),
                )
              ],
            )
          ],
        )
      ),
    );
  }
}