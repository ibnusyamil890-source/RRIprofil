import 'package:flutter/material.dart';

import '../database/seed_data.dart';
import '../theme.dart';

/// Profil & Sejarah RRI: tab Sejarah, Visi & Misi, dan Struktur Organisasi.
class SejarahPage extends StatelessWidget {
  const SejarahPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Profil & Sejarah RRI'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Sejarah'),
              Tab(text: 'Visi & Misi'),
              Tab(text: 'Struktur'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.all(20),
              children: const [
                Text('Berdiri 11 September 1945',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 12),
                Text(teksSejarah, style: TextStyle(fontSize: 15, height: 1.5)),
              ],
            ),
            ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text('Visi',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text(teksVisi, style: TextStyle(fontSize: 15, height: 1.5)),
                const SizedBox(height: 20),
                const Text('Misi',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                for (var i = 0; i < daftarMisi.length; i++)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: rriRed,
                      radius: 14,
                      child: Text('${i + 1}',
                          style: const TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                    title: Text(daftarMisi[i]),
                  ),
              ],
            ),
            ListView(
              padding: const EdgeInsets.all(20),
              children: [
                for (final item in strukturOrganisasi)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.account_tree, color: rriRed),
                      title: Text(item[0],
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(item[1]),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
