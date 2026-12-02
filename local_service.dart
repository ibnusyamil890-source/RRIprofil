import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/program.dart';
import '../models/stasiun.dart';
import '../models/user.dart';
import 'data_service.dart';
import 'seed_data.dart';

/// Implementasi tanpa internet: akun disimpan di HP (hanya untuk belajar/demo,
/// kata sandi TIDAK dienkripsi), data program & stasiun dari seed_data.dart.
class LocalService implements DataService {
  static const _usersKey = 'users';
  static const _sessionKey = 'session_email';
  static const _feedbackKey = 'feedback';

  Future<Map<String, dynamic>> _readUsers(SharedPreferences prefs) async {
    final raw = prefs.getString(_usersKey);
    if (raw == null) return {};
    return Map<String, dynamic>.from(jsonDecode(raw) as Map);
  }

  @override
  Future<AppUser?> currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString(_sessionKey);
    if (email == null) return null;
    final users = await _readUsers(prefs);
    final data = users[email] as Map?;
    if (data == null) return null;
    return AppUser(nama: data['nama'] as String, email: email);
  }

  @override
  Future<AppUser> register(String nama, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _readUsers(prefs);
    final key = email.toLowerCase();
    if (users.containsKey(key)) {
      throw AppException('Email sudah terdaftar. Silakan masuk.');
    }
    users[key] = {'nama': nama, 'password': password};
    await prefs.setString(_usersKey, jsonEncode(users));
    await prefs.setString(_sessionKey, key);
    return AppUser(nama: nama, email: key);
  }

  @override
  Future<AppUser> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _readUsers(prefs);
    final key = email.toLowerCase();
    final data = users[key] as Map?;
    if (data == null || data['password'] != password) {
      throw AppException('Email atau kata sandi salah.');
    }
    await prefs.setString(_sessionKey, key);
    return AppUser(nama: data['nama'] as String, email: key);
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }

  @override
  Future<List<Program>> getPrograms() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return seedPrograms;
  }

  @override
  Future<List<Stasiun>> getStations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return seedStations;
  }

  @override
  Future<void> sendFeedback(String nama, String email, String pesan) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_feedbackKey) ?? [];
    list.add(jsonEncode({
      'nama': nama,
      'email': email,
      'pesan': pesan,
      'waktu': DateTime.now().toIso8601String(),
    }));
    await prefs.setStringList(_feedbackKey, list);
  }
}
