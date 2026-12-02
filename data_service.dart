import '../models/program.dart';
import '../models/stasiun.dart';
import '../models/user.dart';

/// Kontrak sumber data aplikasi. Ada dua implementasi:
/// - LocalService    : data bawaan + penyimpanan di HP (default, tanpa setup)
/// - FirebaseService : Firebase Auth + Cloud Firestore
abstract class DataService {
  Future<AppUser?> currentUser();
  Future<AppUser> login(String email, String password);
  Future<AppUser> register(String nama, String email, String password);
  Future<void> logout();

  Future<List<Program>> getPrograms();
  Future<List<Stasiun>> getStations();

  Future<void> sendFeedback(String nama, String email, String pesan);
}
