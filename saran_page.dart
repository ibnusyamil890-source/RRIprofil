import 'package:flutter/material.dart';

import '../components/custom_input.dart';
import '../components/helpers.dart';
import '../database/services.dart';
import '../models/user.dart';

/// Form Input: kritik dan saran (nama, email, pesan) dengan tombol Kirim.
class SaranPage extends StatefulWidget {
  const SaranPage({super.key});

  @override
  State<SaranPage> createState() => _SaranPageState();
}

class _SaranPageState extends State<SaranPage> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _nama;
  late final TextEditingController _email;
  final _pesan = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    final u = currentUser;
    final bool isUser = u != null && !u.isGuest;
    _nama = TextEditingController(text: isUser ? u!.nama : '');
    _email = TextEditingController(text: isUser ? u!.email : '');
  }

  @override
  void dispose() {
    _nama.dispose();
    _email.dispose();
    _pesan.dispose();
    super.dispose();
  }

  Future<void> _kirim() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await dataService.sendFeedback(
          _nama.text.trim(), _email.text.trim(), _pesan.text.trim());
      _pesan.clear();
      if (mounted) showSnack(context, 'Terima kasih! Masukan kamu sudah terkirim.');
    } on AppException catch (e) {
      if (mounted) showSnack(context, e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kritik & Saran')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _form,
          child: Column(
            children: [
              AppTextField(
                label: 'Nama',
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
                label: 'Pesan',
                controller: _pesan,
                icon: Icons.message_outlined,
                maxLines: 5,
                keyboard: TextInputType.multiline,
                validator: (v) => validateRequired(v, 'Pesan'),
              ),
              const SizedBox(height: 22),
              PrimaryButton(label: 'Kirim', loading: _loading, onPressed: _kirim),
            ],
          ),
        ),
      ),
    );
  }
}
