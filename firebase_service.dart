import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/program.dart';
import '../models/stasiun.dart';
import '../models/user.dart';
import 'data_service.dart';

/// Implementasi Firebase.
/// Struktur Firestore:
///   programs/{id}  : nama, slogan, deskripsi, warna (int), urutan (int)
///   stations/{id}  : nama, kota, alamat, telepon, website
///   feedback/{id}  : nama, email, pesan, waktu (diisi otomatis)
class FirebaseService implements DataService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  static const _timeout = Duration(seconds: 10);

  AppUser _toUser(User u) => AppUser(
        nama: u.displayName ?? (u.email ?? 'Pengguna').split('@').first,
        email: u.email ?? '',
      );

  String _authMessage(String code) {
    switch (code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email atau kata sandi salah.';
      case 'email-already-in-use':
        return 'Email sudah terdaftar. Silakan masuk.';
      case 'weak-password':
        return 'Kata sandi terlalu lemah (minimal 6 karakter).';
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'network-request-failed':
        return 'Tidak ada koneksi internet.';
      default:
        return 'Terjadi kesalahan ($code).';
    }
  }

  @override
  Future<AppUser?> currentUser() async {
    final u = _auth.currentUser;
    return u == null ? null : _toUser(u);
  }

  @override
  Future<AppUser> login(String email, String password) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return _toUser(cred.user!);
    } on FirebaseAuthException catch (e) {
      throw AppException(_authMessage(e.code));
    }
  }

  @override
  Future<AppUser> register(String nama, String email, String password) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      await cred.user!.updateDisplayName(nama);
      return AppUser(nama: nama, email: email);
    } on FirebaseAuthException catch (e) {
      throw AppException(_authMessage(e.code));
    }
  }

  @override
  Future<void> logout() => _auth.signOut();

  @override
  Future<List<Program>> getPrograms() async {
    try {
      final snap = await _db.collection('programs').get().timeout(_timeout);
      final list =
          snap.docs.map((d) => Program.fromMap(d.id, d.data())).toList();
      list.sort((a, b) => a.urutan.compareTo(b.urutan));
      return list;
    } catch (_) {
      throw AppException('Gagal memuat data. Periksa koneksi internet.');
    }
  }

  @override
  Future<List<Stasiun>> getStations() async {
    try {
      final snap = await _db.collection('stations').get().timeout(_timeout);
      final list =
          snap.docs.map((d) => Stasiun.fromMap(d.id, d.data())).toList();
      list.sort((a, b) => a.nama.compareTo(b.nama));
      return list;
    } catch (_) {
      throw AppException('Gagal memuat data. Periksa koneksi internet.');
    }
  }

  @override
  Future<void> sendFeedback(String nama, String email, String pesan) async {
    try {
      await _db.collection('feedback').add({
        'nama': nama,
        'email': email,
        'pesan': pesan,
        'waktu': FieldValue.serverTimestamp(),
      }).timeout(_timeout);
    } catch (_) {
      throw AppException('Gagal mengirim. Periksa koneksi internet.');
    }
  }
}
