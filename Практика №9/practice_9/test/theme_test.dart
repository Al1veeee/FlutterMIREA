import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_9/di/di.dart';
import 'package:practice_9/main.dart';
import 'package:practice_9/theme/theme_cubit.dart';

void main() {
  testWidgets('Тема из DI меняется на двух маршрутах без потери данных формы', (
    tester,
  ) async {
    setupDI();
    addTearDown(() => getIt.reset());
    expect(getIt.isRegistered<ThemeCubit>(), isTrue);
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    final email = find.byType(TextFormField).first;
    await tester.enterText(email, 'student@example.org');
    await tester.tap(find.byTooltip('Включить тёмную тему'));
    await tester.pumpAndSettle();
    expect(Theme.of(tester.element(email)).brightness, Brightness.dark);
    expect(find.text('student@example.org'), findsOneWidget);
    final register = find.text('Нет аккаунта? Зарегистрируйтесь');
    await tester.ensureVisible(register);
    await tester.tap(register);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Включить светлую тему'), findsOneWidget);
    await tester.tap(find.byTooltip('Включить светлую тему'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(Theme.of(tester.element(email)).brightness, Brightness.light);
    expect(find.text('student@example.org'), findsOneWidget);
  });
}
