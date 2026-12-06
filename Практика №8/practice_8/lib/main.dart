import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'di/di.dart';
import 'routes.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home/home_page.dart';
import 'pages/home/bloc/home_bloc.dart';
import 'pages/detail_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDI();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFB5F04F),
          centerTitle: true,
        ),
      ),
      initialRoute: Routes.loading,
      routes: {
        Routes.loading: (context) => const LoadingPage(),
        Routes.login: (context) => const LoginPage(),
        Routes.register: (context) => const RegisterPage(),
        // Создаётся новый блок, и сразу отправляется событие загрузки
        Routes.home: (context) => BlocProvider(
          create: (_) => getIt<HomeBloc>()..add(const LoadAlgorithmsEvent()),
          child: const HomePage(),
        ),
        Routes.detail: (context) => const DetailPage(),
      },
    );
  }
}
