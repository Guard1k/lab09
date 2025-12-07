import 'package:flutter/material.dart';
import '../widgets/text_field_widget.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w\-.]+@([\w\-]+\.)+\w{2,4}$');
    return regex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Відновлення паролю")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.asset("assets/reset.png", height: 120),
              const SizedBox(height: 20),

              MyTextField(
                controller: _email,
                label: "Email",
                validator: (v) {
                  if (v == null || v.isEmpty) return "Поле обов'язкове";
                  if (!isValidEmail(v)) return "Невірний email";
                  return null;
                },
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Лист для відновлення надіслано")),
                    );
                  }
                },
                child: const Text("Відновити"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
