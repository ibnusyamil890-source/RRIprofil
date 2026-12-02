import 'package:flutter/material.dart';

import '../components/helpers.dart';
import '../components/navbar.dart';
import '../components/rri_logo.dart';
import '../database/services.dart';
import '../theme.dart';
import 'profil_page.dart';
import 'program_page.dart';
import 'saran_page.dart';
import 'sejarah_page.dart';
import 'stasiun_page.dart';

/// Kerangka utama dengan navigasi bawah. Tab 0 = Home/Dashboard.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          BerandaTab(onTab: _go),
          const ProgramPage(),
          const StasiunPage(),
          const SaranPage(),
          const ProfilPage(),
        ],
      ),
      bottomNavigationBar: RriNavBar(index: _index, onTap: _go),
    );
  }
}

/// Halaman 3: banner profil RRI + menu cepat.
class BerandaTab extends StatelessWidget {
  final ValueChanged<int> onTab;
  const BerandaTab({super.key, required this.onTab});

  @override
  Widget build(BuildContext context) {
    final nama = currentUser?.nama ?? 'Tamu';
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [rriRed, rriNavy],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                const RriLogo(size: 64),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Halo, $nama',
                          style: const TextStyle(color: Colors.white70)),
                      const SizedBox(height: 4),
                      const Text('Radio Republik Indonesia',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                      const Text('Lembaga Penyiaran Publik sejak 11 September 1945',
                          style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Menu Cepat',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              _QuickMenu(
                icon: Icons.history_edu,
                label: 'Sejarah',
                onTap: () => Navigator.of(context)
                    .push(MaterialPageRoute(builder: (_) => const SejarahPage())),
              ),
              _QuickMenu(icon: Icons.radio, label: 'Program', onTap: () => onTab(1)),
              _QuickMenu(
                  icon: Icons.location_on, label: 'Stasiun', onTap: () => onTab(2)),
              _QuickMenu(
                icon: Icons.language,
                label: 'Kontak',
                onTap: () => openUri(context, Uri.parse('https://rri.co.id')),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tahukah kamu?',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 6),
                  Text('Tanggal 11 September diperingati sebagai Hari Radio, '
                      'bertepatan dengan berdirinya RRI pada tahun 1945.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickMenu extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QuickMenu({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
              ),
              child: Icon(icon, color: rriRed, size: 28),
            ),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
