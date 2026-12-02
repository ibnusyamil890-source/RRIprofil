import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Membuka tautan (web, peta, telepon) di aplikasi luar.
Future<void> openUri(BuildContext context, Uri uri) async {
  final messenger = ScaffoldMessenger.of(context);
  const gagal = SnackBar(content: Text('Tidak dapat membuka tautan.'));
  try {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) messenger.showSnackBar(gagal);
  } catch (_) {
    messenger.showSnackBar(gagal);
  }
}
