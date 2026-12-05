// Экран регистрации (Практическая работа №5)
import 'package:flutter/material.dart';

import '../widgets/text_field.dart';
import 'profile_page.dart';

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
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Регистрация прошла успешно")),
      );
      // Передаём введённые данные на экран профиля.
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfilePage(
            fullName: _nameController.text.trim(),
            email: _emailController.text.trim(),
          ),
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
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        const SizedBox(height: 60),
                        const Text(
                          "Регистрация",
                          style: TextStyle(
                            fontFamily: "RobotoBold",
                            fontSize: 28,
                            color: Color(0xFF192252),
                          ),
                        ),
                        const SizedBox(height: 40),
                        CustomTextFormField(
                          inputType: InputFieldType.name,
                          hintText: "ФИО",
                          prefixIcon: const Icon(Icons.person_outline),
                          controller: _nameController,
                        ),
                        const SizedBox(height: 12),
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
                        ),
                        const SizedBox(height: 12),
                        CustomTextFormField(
                          inputType: InputFieldType.confirmPassword,
                          hintText: "Повторите пароль",
                          prefixIcon: const Icon(Icons.shield_outlined),
                          controller: _confirmController,
                          // Поле сравнивает себя с полем «Пароль».
                          passwordController: _passwordController,
                          isLast: true,
                          onSubmit: _submit,
                        ),
                        const SizedBox(height: 30),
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
                              "Зарегистрироваться",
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
              // Возврат на экран авторизации: pop снимает текущий экран со стека.
              Wrap(
                alignment: WrapAlignment.center,
                children: [
                  const Text("Уже есть аккаунт? "),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      "Войдите",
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
