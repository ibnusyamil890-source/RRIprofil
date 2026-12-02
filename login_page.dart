import 'package:flutter/material.dart';

import '../components/custom_input.dart';
import '../components/helpers.dart';
import '../components/rri_logo.dart';
import '../database/services.dart';
import '../models/user.dart';
import '../theme.dart';
import 'home_page.dart';
import 'register_page.dart';

/// Halaman 2: email, kata sandi, tombol Masuk, tautan Daftar, masuk sebagai tamu.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  bool _hide = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _goHome() {
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
  }

  Future<void> _login() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final user = await dataService.login(_email.text.trim(), _password.text);
      currentUser = user;
      if (!mounted) return;
      _goHome();
    } on AppException catch (e) {
      if (mounted) showSnack(context, e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _guest() {
    currentUser = AppUser.guest();
    _goHome();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _form,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration:
                        const BoxDecoration(color: rriRed, shape: BoxShape.circle),
                    child: const RriLogo(size: 84),
                  ),
                  const SizedBox(height: 16),
                  const Text('Selamat Datang',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const Text('Masuk untuk melanjutkan ke RRI Profile'),
                  const SizedBox(height: 28),
                  AppTextField(
                    label: 'Email',
                    controller: _email,
                    icon: Icons.email_outlined,
                    keyboard: TextInputType.emailAddress,
                    validator: validateEmail,
                  ),
                  const SizedBox(height: 14),
                  AppTextField(
                    label: 'Kata sandi',
                    controller: _password,
                    icon: Icons.lock_outline,
                    obscure: _hide,
                    validator: validatePassword,
                    suffix: IconButton(
                      icon: Icon(_hide ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => _hide = !_hide),
                    ),
                  ),
                  const SizedBox(height: 22),
                  PrimaryButton(label: 'Masuk', loading: _loading, onPressed: _login),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Belum punya akun?'),
                      TextButton(
                        onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const RegisterPage())),
                        child: const Text('Daftar'),
                      ),
                    ],
                  ),
                  OutlinedButton(
                    onPressed: _guest,
                    child: const Text('Masuk sebagai Tamu'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
