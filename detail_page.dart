import 'package:flutter/material.dart';

import '../components/helpers.dart';
import '../database/favorite_store.dart';

class DetailAction {
  final String label;
  final IconData icon;
  final Uri uri;
  const DetailAction({required this.label, required this.icon, required this.uri});
}

/// Halaman Detail Informasi (program atau stasiun) + tombol favorit.
class DetailPage extends StatelessWidget {
  final String favKey;
  final String title;
  final String subtitle;
  final String body;
  final Color color;
  final IconData icon;
  final List<DetailAction> actions;

  const DetailPage({
    super.key,
    required this.favKey,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.color,
    required this.icon,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final store = FavoriteStore.instance;
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          ValueListenableBuilder<Map<String, String>>(
            valueListenable: store.items,
            builder: (context, _, __) {
              final fav = store.isFavorite(favKey);
              return IconButton(
                tooltip: fav ? 'Hapus dari favorit' : 'Tambah ke favorit',
                icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
                onPressed: () {
                  store.toggle(favKey, title);
                  showSnack(context,
                      fav ? 'Dihapus dari favorit' : 'Ditambahkan ke favorit');
                },
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          // Ganti Container ini dengan Image.asset(...) bila sudah punya gambar.
          Container(
            height: 180,
            color: color,
            child: Center(child: Icon(icon, size: 80, color: Colors.white)),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: Colors.grey.shade700)),
                const SizedBox(height: 16),
                Text(body, style: const TextStyle(fontSize: 15, height: 1.5)),
                const SizedBox(height: 20),
                for (final a in actions)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => openUri(context, a.uri),
                        icon: Icon(a.icon),
                        label: Text(a.label),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
