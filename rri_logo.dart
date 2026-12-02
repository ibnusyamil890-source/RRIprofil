import 'package:flutter/material.dart';

import '../theme.dart';

/// Logo sementara (ikon radio). Ganti dengan logo asli:
/// taruh file di assets/images/logo_rri.png lalu pakai Image.asset(...).
class RriLogo extends StatelessWidget {
  final double size;
  const RriLogo({super.key, this.size = 96});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: Icon(Icons.radio, size: size * 0.55, color: rriRed),
    );
  }
}
