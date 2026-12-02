import 'package:flutter/material.dart';

import '../components/rri_logo.dart';
import '../database/services.dart';
import '../models/user.dart';
import '../theme.dart';
import 'home_page.dart';
import 'login_page.dart';

/// Halaman 1: logo RRI di tengah, nama aplikasi, dan indikator loading.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    AppUser? user;
    try {
      user = await dataService.currentUser();
    } catch (_) {
      user = null;
    }
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    currentUser = user;
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (_) => user == null ? const LoginPage() : const HomePage(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: rriRed,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            RriLogo(size: 120),
            SizedBox(height: 24),
            Text('RRI Profile',
                style: TextStyle(
                    color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('Radio Republik Indonesia', style: TextStyle(color: Colors.white70)),
            SizedBox(height: 40),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
