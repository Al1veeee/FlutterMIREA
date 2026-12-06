import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'di/di.dart';
import 'theme/app_theme.dart';
import 'theme/theme_cubit.dart';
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
    return BlocProvider(
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: mode,
          initialRoute: Routes.loading,
          routes: {
            Routes.loading: (context) => const LoadingPage(),
            Routes.login: (context) => const LoginPage(),
            Routes.register: (context) => const RegisterPage(),
            // Создаётся новый блок, и сразу отправляется событие загрузки
            Routes.home: (context) => BlocProvider(
              create: (_) =>
                  getIt<HomeBloc>()..add(const LoadAlgorithmsEvent()),
              child: const HomePage(),
            ),
            Routes.detail: (context) => const DetailPage(),
          },
        ),
      ),
    );
  }
}
