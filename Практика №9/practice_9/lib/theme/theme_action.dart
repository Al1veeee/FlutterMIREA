import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'theme_cubit.dart';

class ThemeAction extends StatelessWidget {
  const ThemeAction({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = context.watch<ThemeCubit>().state == ThemeMode.dark;
    return IconButton(
      tooltip: dark ? 'Включить светлую тему' : 'Включить тёмную тему',
      icon: Icon(dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
      onPressed: context.read<ThemeCubit>().toggle,
    );
  }
}
