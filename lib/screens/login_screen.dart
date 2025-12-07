import 'package:flutter/material.dart';
import '../widgets/text_field_widget.dart';
import 'register_screen.dart';
import 'reset_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _email = TextEditingController();
  final _password = TextEditingController();

  bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w\-.]+@([\w\-]+\.)+\w{2,4}$');
    return regex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Авторизація")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.asset("assets/login.png", height: 120),
              const SizedBox(height: 20),

              MyTextField(
                controller: _email,
                label: "Email",
                validator: (v) {
                  if (v == null || v.isEmpty) return "Поле не може бути порожнім";
                  if (!isValidEmail(v)) return "Некоректний email";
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
                  if (v.length < 7) return "Пароль має містити ≥ 7 символів";
                  return null;
                },
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Успішний вхід!")),
                    );
                  }
                },
                child: const Text("Увійти"),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen()));
                },
                child: const Text("Створити акаунт"),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const ResetPasswordScreen()));
                },
                child: const Text("Забули пароль?"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
