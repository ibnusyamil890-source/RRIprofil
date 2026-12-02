import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Menyimpan daftar favorit (tambah / hapus) di penyimpanan HP.
/// Format: { "program:pro1": "Pro 1", "stasiun:jakarta": "RRI Jakarta" }
class FavoriteStore {
  FavoriteStore._();
  static final FavoriteStore instance = FavoriteStore._();

  static const _key = 'favorites';
  final ValueNotifier<Map<String, String>> items = ValueNotifier({});

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      items.value = Map<String, String>.from(jsonDecode(raw) as Map);
    }
  }

  bool isFavorite(String key) => items.value.containsKey(key);

  Future<void> toggle(String key, String title) async {
    final map = Map<String, String>.from(items.value);
    if (map.containsKey(key)) {
      map.remove(key);
    } else {
      map[key] = title;
    }
    items.value = map;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(map));
  }
}
