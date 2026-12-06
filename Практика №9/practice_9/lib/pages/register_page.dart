// Экран регистрации
import 'package:flutter/material.dart';

import '../theme/theme_action.dart';

import '../widgets/text_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Регистрация прошла успешно")),
      );
      // Возврат на экран авторизации
      Navigator.pop(context);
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
              children: [
                const SizedBox(height: 50),
                const Text(
                  "Регистрация",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 40),
                CustomTextFormField(
                  inputType: InputFieldType.name,
                  hintText: "ФИО",
                  prefixIcon: const Icon(Icons.person),
                  controller: _nameController,
                ),
                const SizedBox(height: 12),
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
                ),
                const SizedBox(height: 12),
                CustomTextFormField(
                  inputType: InputFieldType.confirmPassword,
                  hintText: "Повторите пароль",
                  prefixIcon: const Icon(Icons.lock),
                  controller: _confirmController,
                  isLast: true,
                  onSubmit: _submit,
                  passwordController: _passwordController,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text("Зарегистрироваться"),
                  ),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Уже есть аккаунт? Войдите"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
