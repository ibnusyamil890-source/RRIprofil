/// Data pengguna yang sedang login (atau tamu).
class AppUser {
  final String nama;
  final String email;
  final bool isGuest;

  const AppUser({required this.nama, required this.email, this.isGuest = false});

  factory AppUser.guest() =>
      const AppUser(nama: 'Tamu', email: '-', isGuest: true);
}

/// Error yang pesannya aman ditampilkan langsung ke pengguna.
class AppException implements Exception {
  final String message;
  AppException(this.message);

  @override
  String toString() => message;
}
