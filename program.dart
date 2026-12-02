/// Program siaran RRI (Pro 1 - Pro 4 dan Voice of Indonesia).
class Program {
  final String id;
  final String nama;
  final String slogan;
  final String deskripsi;
  final int warna; // nilai warna ARGB, mis. 0xFFC8102E
  final int urutan;

  const Program({
    required this.id,
    required this.nama,
    required this.slogan,
    required this.deskripsi,
    this.warna = 0xFFC8102E,
    this.urutan = 99,
  });

  /// Dipakai untuk membaca dokumen Firestore (koleksi `programs`).
  factory Program.fromMap(String id, Map<String, dynamic> m) => Program(
        id: id,
        nama: (m['nama'] ?? '') as String,
        slogan: (m['slogan'] ?? '') as String,
        deskripsi: (m['deskripsi'] ?? '') as String,
        warna: (m['warna'] as num?)?.toInt() ?? 0xFFC8102E,
        urutan: (m['urutan'] as num?)?.toInt() ?? 99,
      );
}
