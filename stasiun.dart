/// Stasiun / satuan kerja RRI di daerah.
class Stasiun {
  final String id;
  final String nama;
  final String kota;
  final String alamat;
  final String telepon;
  final String website;

  const Stasiun({
    required this.id,
    required this.nama,
    required this.kota,
    required this.alamat,
    this.telepon = '',
    this.website = 'https://rri.co.id',
  });

  /// Dipakai untuk membaca dokumen Firestore (koleksi `stations`).
  factory Stasiun.fromMap(String id, Map<String, dynamic> m) => Stasiun(
        id: id,
        nama: (m['nama'] ?? '') as String,
        kota: (m['kota'] ?? '') as String,
        alamat: (m['alamat'] ?? '') as String,
        telepon: (m['telepon'] ?? '') as String,
        website: (m['website'] ?? 'https://rri.co.id') as String,
      );
}
