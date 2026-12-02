import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'database/favorite_store.dart';
import 'database/services.dart';
import 'pages/splash_page.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase hanya diinisialisasi bila dihidupkan (lihat services.dart).
  if (useFirebase) {
    await Firebase.initializeApp();
  }
  initServices();
  await FavoriteStore.instance.load();
  runApp(const RriProfileApp());
}

class RriProfileApp extends StatelessWidget {
  const RriProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RRI Profile',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const SplashPage(),
    );
  }
}
