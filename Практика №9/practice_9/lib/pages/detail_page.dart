// Экран подробного описания алгоритма
import 'package:flutter/material.dart';

import '../theme/theme_action.dart';

import '../models/sort_algorithm.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});
  @override
  Widget build(BuildContext context) {
    // Объект передан через аргументы именованного маршрута
    final item = ModalRoute.of(context)!.settings.arguments as SortAlgorithm;
    return Scaffold(
      appBar: AppBar(actions: const [ThemeAction()], title: Text(item.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                item.image,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              item.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(item.fullDescription, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
