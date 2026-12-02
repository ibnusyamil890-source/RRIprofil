import 'package:flutter/material.dart';

import '../models/program.dart';
import '../models/stasiun.dart';

/// Kartu umum: ikon berwarna + judul + keterangan + panah.
class _InfoCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _InfoCard({
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: color,
                child: Icon(icon, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 2),
                    Text(subtitle, style: TextStyle(color: Colors.grey.shade700)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class ProgramCard extends StatelessWidget {
  final Program program;
  final VoidCallback onTap;
  const ProgramCard({super.key, required this.program, required this.onTap});

  @override
  Widget build(BuildContext context) => _InfoCard(
        color: Color(program.warna),
        icon: Icons.radio,
        title: program.nama,
        subtitle: program.slogan,
        onTap: onTap,
      );
}

class StasiunCard extends StatelessWidget {
  final Stasiun stasiun;
  final VoidCallback onTap;
  const StasiunCard({super.key, required this.stasiun, required this.onTap});

  @override
  Widget build(BuildContext context) => _InfoCard(
        color: const Color(0xFF0B2A4A),
        icon: Icons.location_on,
        title: stasiun.nama,
        subtitle: stasiun.alamat,
        onTap: onTap,
      );
}
