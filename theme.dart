import 'package:flutter/material.dart';

const Color rriRed = Color(0xFFC8102E);
const Color rriNavy = Color(0xFF0B2A4A);

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: rriRed,
    primary: rriRed,
    brightness: Brightness.light,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: const Color(0xFFF6F7FA),
    appBarTheme: const AppBarTheme(
      backgroundColor: rriRed,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}
