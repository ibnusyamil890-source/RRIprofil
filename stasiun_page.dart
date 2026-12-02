import 'package:flutter/material.dart';

import '../components/async_list.dart';
import '../components/info_cards.dart';
import '../database/services.dart';
import '../models/stasiun.dart';
import 'detail_page.dart';

/// Daftar stasiun RRI; ketuk untuk detail, peta, dan kontak.
class StasiunPage extends StatelessWidget {
  const StasiunPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Stasiun & Kontak')),
      body: AsyncListView<Stasiun>(
        loader: () => dataService.getStations(),
        itemBuilder: (context, s) => StasiunCard(
          stasiun: s,
          onTap: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => DetailPage(
              favKey: 'stasiun:${s.id}',
              title: s.nama,
              subtitle: s.kota,
              body: 'Alamat:\n${s.alamat}\n\n'
                  'Telepon: ${s.telepon.isEmpty ? '-' : s.telepon}\n'
                  'Situs: ${s.website}',
              color: const Color(0xFF0B2A4A),
              icon: Icons.location_on,
              actions: [
                DetailAction(
                  label: 'Buka di Peta',
                  icon: Icons.map,
                  uri: Uri.parse('https://www.google.com/maps/search/?api=1&query='
                      '${Uri.encodeComponent('${s.nama} ${s.alamat}')}'),
                ),
                if (s.telepon.isNotEmpty)
                  DetailAction(
                    label: 'Telepon',
                    icon: Icons.call,
                    uri: Uri(scheme: 'tel', path: s.telepon),
                  ),
                DetailAction(
                  label: 'Situs Web',
                  icon: Icons.language,
                  uri: Uri.parse(s.website),
                ),
              ],
            ),
          )),
        ),
      ),
    );
  }
}
