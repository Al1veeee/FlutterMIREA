// Экран авторизации
import 'package:flutter/material.dart';

import '../theme/theme_action.dart';

import '../routes.dart';
import '../widgets/text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      // Успешный вход: основной экран заменяет экран авторизации
      Navigator.pushReplacementNamed(context, Routes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions: const [ThemeAction()]),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),
                const Text(
                  "Добро пожаловать!\nВойдите в свой аккаунт",
                  style: TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 40),
                CustomTextFormField(
                  inputType: InputFieldType.email,
                  hintText: "Email",
                  prefixIcon: const Icon(Icons.email),
                  controller: _emailController,
                ),
                const SizedBox(height: 12),
                CustomTextFormField(
                  inputType: InputFieldType.password,
                  hintText: "Пароль",
                  prefixIcon: const Icon(Icons.lock),
                  controller: _passwordController,
                  isLast: true,
                  onSubmit: _submit,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text("Войти"),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: TextButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, Routes.register),
                    child: const Text("Нет аккаунта? Зарегистрируйтесь"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
