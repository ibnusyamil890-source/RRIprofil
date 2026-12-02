import 'package:flutter/material.dart';

/// Navigasi bawah: Beranda, Program, Stasiun, Saran, Profil.
class RriNavBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;

  const RriNavBar({super.key, required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: onTap,
      destinations: const [
        NavigationDestination(
            icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
        NavigationDestination(
            icon: Icon(Icons.radio_outlined), selectedIcon: Icon(Icons.radio), label: 'Program'),
        NavigationDestination(
            icon: Icon(Icons.location_on_outlined),
            selectedIcon: Icon(Icons.location_on),
            label: 'Stasiun'),
        NavigationDestination(
            icon: Icon(Icons.rate_review_outlined),
            selectedIcon: Icon(Icons.rate_review),
            label: 'Saran'),
        NavigationDestination(
            icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
      ],
    );
  }
}
