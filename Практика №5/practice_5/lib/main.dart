// Точка входа приложения (Практическая работа №5)
import 'package:flutter/material.dart';

import 'pages/login_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        // Шрифт RobotoBold (объявлен в pubspec.yaml) применяется точечно —
        // в заголовках экранов и на кнопках, а не ко всему тексту.
      ),
      // Первый экран приложения — авторизация.
      // Остальные открываются через Navigator.push, потому что им
      // передаются данные через конструктор.
      home: const LoginPage(),
    );
  }
}
