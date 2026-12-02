import '../models/user.dart';
import 'data_service.dart';
import 'firebase_service.dart';
import 'local_service.dart';

/// Ubah ke `true` setelah Firebase selesai disiapkan
/// (google-services.json + Authentication Email/Password + Firestore).
const bool useFirebase = false;

late final DataService dataService;

/// Pengguna yang sedang aktif (null = belum login).
AppUser? currentUser;

void initServices() {
  dataService = useFirebase ? FirebaseService() : LocalService();
}
