import 'package:flutter/material.dart';

import '../components/custom_input.dart';
import '../components/helpers.dart';
import '../database/services.dart';
import '../models/user.dart';
import 'home_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _form = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _nama.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final user = await dataService.register(
          _nama.text.trim(), _email.text.trim(), _password.text);
      currentUser = user;
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomePage()),
        (route) => false,
      );
    } on AppException catch (e) {
      if (mounted) showSnack(context, e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Akun')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _form,
          child: Column(
            children: [
              AppTextField(
                label: 'Nama lengkap',
                controller: _nama,
                icon: Icons.person_outline,
                validator: (v) => validateRequired(v, 'Nama'),
              ),
              const SizedBox(height: 14),
              AppTextField(
                label: 'Email',
                controller: _email,
                icon: Icons.email_outlined,
                keyboard: TextInputType.emailAddress,
                validator: validateEmail,
              ),
              const SizedBox(height: 14),
              AppTextField(
                label: 'Kata sandi (min. 6 karakter)',
                controller: _password,
                icon: Icons.lock_outline,
                obscure: true,
                validator: validatePassword,
              ),
              const SizedBox(height: 24),
              PrimaryButton(label: 'Daftar', loading: _loading, onPressed: _register),
            ],
          ),
        ),
      ),
    );
  }
}
