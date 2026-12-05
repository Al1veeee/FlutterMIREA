import 'package:flutter/material.dart';

import '../widgets/text_field.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Изменения сохранены')));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: const CircleAvatar(
                  radius: 50,
                  child: Icon(Icons.person, size: 46),
                ),
              ),
              const SizedBox(height: 24),
              CustomTextFormField(
                inputType: InputFieldType.name,
                hintText: 'ФИО',
                prefixIcon: const Icon(Icons.person_outline),
                controller: _name,
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                inputType: InputFieldType.email,
                hintText: 'Email',
                prefixIcon: const Icon(Icons.email_outlined),
                controller: _email,
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                inputType: InputFieldType.password,
                hintText: 'Пароль',
                prefixIcon: const Icon(Icons.shield_outlined),
                controller: _password,
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                inputType: InputFieldType.confirmPassword,
                hintText: 'Повторите пароль',
                prefixIcon: const Icon(Icons.shield_outlined),
                controller: _confirmation,
                passwordController: _password,
                isLast: true,
                onSubmit: _save,
              ),
              const SizedBox(height: 30),
              ElevatedButton(onPressed: _save, child: const Text('Сохранить')),
            ],
          ),
        ),
      ),
    );
  }
}
