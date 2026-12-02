import 'package:flutter/material.dart';

import '../database/favorite_store.dart';
import '../database/services.dart';
import '../theme.dart';
import 'login_page.dart';

/// Profil: data akun, daftar favorit (bisa dihapus), dan tombol Logout.
class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  Future<void> _logout(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar'),
        content: const Text('Yakin ingin keluar dari akun?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true), child: const Text('Keluar')),
        ],
      ),
    );
    if (ok != true) return;
    await dataService.logout();
    currentUser = null;
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = currentUser;
    final store = FavoriteStore.instance;
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: rriRed,
              child: Text(
                (user?.nama.isNotEmpty ?? false) ? user!.nama[0].toUpperCase() : '?',
                style: const TextStyle(fontSize: 36, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(user?.nama ?? 'Tamu',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          Center(child: Text(user?.isGuest ?? true ? 'Masuk sebagai tamu' : user!.email)),
          const SizedBox(height: 24),
          const Text('Favorit',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ValueListenableBuilder<Map<String, String>>(
            valueListenable: store.items,
            builder: (context, favs, _) {
              if (favs.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('Belum ada favorit. Ketuk ikon hati di halaman detail.'),
                );
              }
              return Column(
                children: [
                  for (final e in favs.entries)
                    Card(
                      child: ListTile(
                        leading: Icon(
                          e.key.startsWith('program:') ? Icons.radio : Icons.location_on,
                          color: rriRed,
                        ),
                        title: Text(e.value),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => store.toggle(e.key, e.value),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
