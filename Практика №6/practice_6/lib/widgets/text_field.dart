// Кастомный TextFormField с валидацией (Практическая работа №5)
import 'package:flutter/material.dart';

/// Типы полей, которые умеет отображать один и тот же виджет.
/// От типа зависят: правило валидации, тип клавиатуры и скрытие текста.
enum InputFieldType { name, email, password, confirmPassword }

class CustomTextFormField extends StatefulWidget {
  final InputFieldType inputType;
  final String hintText;
  final Widget prefixIcon;
  final TextEditingController controller;

  /// Необязательная метка над полем (в макетах её нет — только hintText).
  final String? labelText;

  /// Контроллер поля «Пароль». Нужен ТОЛЬКО для типа confirmPassword,
  /// чтобы сравнить два введённых значения между собой.
  final TextEditingController? passwordController;

  /// true - это последнее поле формы: на клавиатуре будет кнопка «Done»,
  /// по её нажатию вызывается onSubmit.
  /// false - кнопка «Next», по нажатию фокус уходит на следующее поле.
  final bool isLast;
  final VoidCallback? onSubmit;
  const CustomTextFormField({
    super.key,
    required this.inputType,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.labelText,
    this.passwordController,
    this.isLast = false,
    this.onSubmit,
  });
  @override
  State<CustomTextFormField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextFormField> {
  // Состояние «глазика»: скрыт пароль или показан.
  bool _hidePassword = true;

  /// Функция валидации. Вызывается автоматически при _formKey.currentState.validate().
  /// Возвращает текст ошибки — или null, если значение корректно.
  String? _validator(String? value) {
    // 1. Общая проверка для всех типов: поле не пустое и не null.
    if (value == null || value.trim().isEmpty) {
      return "Поле не может быть пустым";
    }
    final text = value.trim();
    // 2. Проверка, зависящая от типа поля.
    switch (widget.inputType) {
      case InputFieldType.name:
        // Только буквы (латиница/кириллица), пробелы и дефис.
        final reg = RegExp(r'^[A-Za-zА-Яа-яЁё\s-]+$');
        if (!reg.hasMatch(text)) {
          return "ФИО может содержать только буквы и пробелы";
        }
        return null;
      case InputFieldType.email:
        // Текст до @, текст после @, точка в домене, минимум 2 буквы в зоне.
        final reg = RegExp(r'^[\w.+-]+@[\w-]+\.[A-Za-z]{2,}$');
        if (!reg.hasMatch(text)) {
          return "Некорректный email (пример: ivan@mail.ru)";
        }
        return null;
      case InputFieldType.password:
        // (?=...) — «просмотр вперёд»: проверяет наличие символа,
        // не сдвигая позицию. Все три условия должны выполниться одновременно.
        final reg = RegExp(r'^(?=.*[A-Za-zА-Яа-яЁё])(?=.*\d)(?=.*[+_-]).{6,}$');
        if (!reg.hasMatch(value)) {
          return "Минимум 6 символов: буквы, цифры и один из символов + _ -";
        }
        return null;
      case InputFieldType.confirmPassword:
        // Сравниваем с текущим содержимым поля «Пароль».
        if (value != widget.passwordController?.text) {
          return "Пароли не совпадают";
        }
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Оба «парольных» типа скрывают текст и получают иконку-глазик.
    final isPassword =
        widget.inputType == InputFieldType.password ||
        widget.inputType == InputFieldType.confirmPassword;
    return TextFormField(
      controller: widget.controller,
      obscureText: isPassword && _hidePassword,
      keyboardType: widget.inputType == InputFieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
      // --- Управление фокусом ---
      // Кнопка на экранной клавиатуре: Next у всех полей, кроме последнего.
      textInputAction: widget.isLast
          ? TextInputAction.done
          : TextInputAction.next,
      // Что происходит по нажатию этой кнопки.
      onFieldSubmitted: (_) {
        if (widget.isLast) {
          widget.onSubmit?.call();
        } else {
          FocusScope.of(context).nextFocus(); // фокус на следующее поле
        }
      },
      // Ошибка показывается сразу после ввода, а не только по кнопке.
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: const TextStyle(
        color: Color(0xFF192252),
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        labelText: widget.labelText,
        labelStyle: const TextStyle(color: Color(0xFF424F7B), fontSize: 16),
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Color(0xFF9AA3BF)),
        prefixIcon: widget.prefixIcon, // иконка слева
        suffixIcon:
            isPassword // иконка «показать пароль» справа
            ? IconButton(
                icon: Icon(
                  _hidePassword ? Icons.visibility : Icons.visibility_off,
                  color: const Color(0xFF424F7B),
                ),
                onPressed: () {
                  setState(() => _hidePassword = !_hidePassword);
                },
              )
            : null,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        // Границы для разных состояний поля.
        enabledBorder: _border(const Color(0xFF424F7B)),
        focusedBorder: _border(const Color(0xFF192252)),
        errorBorder: _border(Colors.red),
        focusedErrorBorder: _border(Colors.red),
      ),
      validator: _validator,
    );
  }

  /// Вспомогательный метод, чтобы не дублировать описание рамки 4 раза.
  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderSide: BorderSide(color: color, width: 2.0),
    borderRadius: BorderRadius.circular(30.0),
  );
}
