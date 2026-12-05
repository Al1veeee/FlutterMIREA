// Экран авторизации (Практическая работа №5)
import 'package:flutter/material.dart';

import '../widgets/text_field.dart';
import 'register_page.dart';
import 'profile_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Ключ формы — через него запускается валидация всех полей сразу.
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  @override
  void dispose() {
    // Контроллеры обязательно освобождаем, иначе утечка памяти.
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus(); // прячем клавиатуру
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Вход выполнен")));
      // Переход на экран профиля с передачей email через конструктор.
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ProfilePage(email: _emailController.text.trim()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              // Верхняя часть прокручивается, чтобы клавиатура не ломала вёрстку.
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 60),
                        const Text(
                          "Добро пожаловать!\nВойдите в свой аккаунт\nИли создайте новый",
                          style: TextStyle(
                            fontSize: 18,
                            height: 1.4,
                            color: Color(0xFF192252),
                          ),
                        ),
                        const SizedBox(height: 40),
                        CustomTextFormField(
                          inputType: InputFieldType.email,
                          hintText: "Email",
                          prefixIcon: const Icon(Icons.email_outlined),
                          controller: _emailController,
                        ),
                        const SizedBox(height: 12),
                        CustomTextFormField(
                          inputType: InputFieldType.password,
                          hintText: "Пароль",
                          prefixIcon: const Icon(Icons.shield_outlined),
                          controller: _passwordController,
                          isLast: true, // последнее поле формы
                          onSubmit: _submit, // кнопка Done отправляет форму
                        ),
                        // Ссылка «Забыли пароль?» прижата вправо.
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Восстановление пароля"),
                                ),
                              );
                            },
                            child: const Text(
                              "Забыли пароль?",
                              style: TextStyle(
                                color: Color(0xFF192252),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Кнопка растянута на всю ширину через SizedBox.
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "Войти",
                              style: TextStyle(
                                fontFamily: "RobotoBold",
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Нижняя строка-ссылка на экран регистрации.
              Wrap(
                alignment: WrapAlignment.center,
                children: [
                  const Text("Нет аккаунта? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Зарегистрируйтесь",
                      style: TextStyle(
                        fontFamily: "RobotoBold",
                        color: Color(0xFF192252),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
