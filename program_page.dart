import 'package:flutter/material.dart';

import '../components/async_list.dart';
import '../components/info_cards.dart';
import '../database/services.dart';
import '../models/program.dart';
import 'detail_page.dart';

/// Halaman Menu: daftar program siaran dalam bentuk kartu.
class ProgramPage extends StatelessWidget {
  const ProgramPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Program Siaran')),
      body: AsyncListView<Program>(
        loader: () => dataService.getPrograms(),
        itemBuilder: (context, p) => ProgramCard(
          program: p,
          onTap: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => DetailPage(
              favKey: 'program:${p.id}',
              title: p.nama,
              subtitle: p.slogan,
              body: p.deskripsi,
              color: Color(p.warna),
              icon: Icons.radio,
            ),
          )),
        ),
      ),
    );
  }
}
