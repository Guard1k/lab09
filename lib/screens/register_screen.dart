import 'package:flutter/material.dart';
import '../widgets/text_field_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w\-.]+@([\w\-]+\.)+\w{2,4}$');
    return regex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Реєстрація")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.asset("assets/register.png", height: 120),
              const SizedBox(height: 20),

              MyTextField(
                controller: _name,
                label: "Ваше ім'я",
                validator: (v) =>
                (v == null || v.isEmpty) ? "Поле обов'язкове" : null,
              ),
              const SizedBox(height: 16),

              MyTextField(
                controller: _email,
                label: "Email",
                validator: (v) {
                  if (v == null || v.isEmpty) return "Поле не може бути порожнім";
                  if (!isValidEmail(v)) return "Email некоректний";
                  return null;
                },
              ),
              const SizedBox(height: 16),

              MyTextField(
                controller: _password,
                label: "Пароль",
                obscure: true,
                validator: (v) {
                  if (v == null || v.isEmpty) return "Поле не може бути порожнім";
                  if (v.length < 7) return "Мінімум 7 символів";
                  return null;
                },
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Успішна реєстрація")),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text("Зареєструватися"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
