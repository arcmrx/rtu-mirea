import 'package:flutter/material.dart';

enum InputFieldType { name, email, password, confirmPassword }

class CustomTextFormField extends StatefulWidget {
  final InputFieldType inputType;
  final String labelText;
  final String hintText;
  final Widget prefixIcon;
  final TextEditingController controller;
  final TextEditingController? passwordController; // Для сверки паролей
  final bool isLastField; // Определяет кнопку клавиатуры: done или next
  final VoidCallback? onFieldSubmittedCallback;

  const CustomTextFormField({
    super.key,
    required this.inputType,
    required this.labelText,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.passwordController,
    this.isLastField = false,
    this.onFieldSubmittedCallback,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _hidePassword = true;

  String? _validator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Поле не может быть пустым';
    }

    switch (widget.inputType) {
      case InputFieldType.name:
        final reg = RegExp(r'^[A-Za-zА-Яа-яЁё\s]+$');
        if (!reg.hasMatch(value.trim())) {
          return 'ФИО может содержать только буквы и пробелы';
        }
        return null;

      case InputFieldType.email:
        final reg = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
        if (!reg.hasMatch(value.trim())) {
          return 'Введите корректный Email (например, test@mail.ru)';
        }
        return null;

      case InputFieldType.password:
        final reg = RegExp(r'^(?=.*[A-Za-zА-Яа-яЁё])(?=.*\d)(?=.*[+_-]).{6,}$');
        if (!reg.hasMatch(value)) {
          return 'Минимум 6 символов: буквы, цифры и (+, _, -)';
        }
        return null;

      case InputFieldType.confirmPassword:
        final reg = RegExp(r'^(?=.*[A-Za-zА-Яа-яЁё])(?=.*\d)(?=.*[+_-]).{6,}$');
        if (!reg.hasMatch(value)) {
          return 'Минимум 6 символов: буквы, цифры и (+, _, -)';
        }
        if (widget.passwordController != null &&
            value != widget.passwordController!.text) {
          return 'Пароли не совпадают';
        }
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPassword = widget.inputType == InputFieldType.password ||
        widget.inputType == InputFieldType.confirmPassword;

    return TextFormField(
      controller: widget.controller,
      obscureText: isPassword && _hidePassword,
      keyboardType: widget.inputType == InputFieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
      textInputAction:
      widget.isLastField ? TextInputAction.done : TextInputAction.next,
      onFieldSubmitted: (_) {
        if (widget.isLastField) {
          widget.onFieldSubmittedCallback?.call();
        } else {
          FocusScope.of(context).nextFocus();
        }
      },
      style: const TextStyle(
        color: Color(0xFF192252),
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(
            _hidePassword ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            setState(() {
              _hidePassword = !_hidePassword;
            });
          },
        )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.black87, width: 1.5),
          borderRadius: BorderRadius.circular(24.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blue, width: 2.0),
          borderRadius: BorderRadius.circular(24.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
          borderRadius: BorderRadius.circular(24.0),
        ),
      ),
      validator: _validator,
    );
  }
}
