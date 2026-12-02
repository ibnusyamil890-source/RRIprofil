import 'package:flutter/material.dart';

import '../models/user.dart';

/// Daftar yang memuat data dari database: menampilkan loading,
/// pesan error (+ tombol coba lagi) saat offline, dan tarik-untuk-segarkan.
class AsyncListView<T> extends StatefulWidget {
  final Future<List<T>> Function() loader;
  final Widget Function(BuildContext context, T item) itemBuilder;

  const AsyncListView({super.key, required this.loader, required this.itemBuilder});

  @override
  State<AsyncListView<T>> createState() => _AsyncListViewState<T>();
}

class _AsyncListViewState<T> extends State<AsyncListView<T>> {
  late Future<List<T>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.loader();
  }

  void _reload() => setState(() => _future = widget.loader());

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<T>>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) {
          final e = snap.error;
          final msg = e is AppException
              ? e.message
              : 'Gagal memuat data. Periksa koneksi internet.';
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off, size: 56, color: Colors.grey),
                  const SizedBox(height: 12),
                  Text(msg, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _reload,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Coba Lagi'),
                  ),
                ],
              ),
            ),
          );
        }
        final items = snap.data ?? <T>[];
        if (items.isEmpty) {
          return const Center(child: Text('Belum ada data.'));
        }
        return RefreshIndicator(
          onRefresh: () async {
            _reload();
            await _future.catchError((_) => <T>[]);
          },
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, i) => widget.itemBuilder(context, items[i]),
          ),
        );
      },
    );
  }
}
