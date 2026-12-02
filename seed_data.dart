import '../models/program.dart';
import '../models/stasiun.dart';

// CATATAN: isi di bawah adalah ringkasan awal. Mohon cocokkan kembali dengan
// sumber resmi (rri.co.id) sebelum dikumpulkan, terutama visi-misi, struktur
// organisasi, alamat, dan nomor telepon stasiun.

const String teksSejarah =
    'Radio Republik Indonesia (RRI) berdiri pada 11 September 1945, hanya '
    'beberapa minggu setelah Proklamasi Kemerdekaan. Tanggal tersebut kini '
    'diperingati sebagai Hari Radio.\n\n'
    'RRI dibentuk dari stasiun-stasiun radio peninggalan masa pendudukan '
    'Jepang di Batavia, Bandung, Purwokerto, Yogyakarta, Semarang, Surakarta, '
    'Surabaya, dan Malang. Para tokoh radio yang berkumpul di Jakarta, '
    'dipelopori dr. Abdulrahman Saleh, sepakat membentuk RRI sebagai suara '
    'resmi Republik Indonesia.\n\n'
    'Kini RRI berstatus Lembaga Penyiaran Publik (LPP) yang bersifat '
    'independen, netral, dan tidak komersial, melayani kepentingan seluruh '
    'masyarakat Indonesia melalui jaringan stasiun di berbagai daerah.';

const String teksVisi =
    'Menjadi lembaga penyiaran publik yang terpercaya, independen, dan '
    'profesional sebagai perekat bangsa.';

const List<String> daftarMisi = [
  'Menyajikan informasi yang akurat, berimbang, dan dapat dipercaya.',
  'Menyelenggarakan siaran yang mendidik, menghibur, dan melestarikan budaya bangsa.',
  'Memperkuat persatuan dan jati diri bangsa melalui siaran ke seluruh pelosok negeri.',
  'Menjangkau dunia internasional melalui Voice of Indonesia.',
  'Mengelola lembaga secara profesional, transparan, dan akuntabel.',
];

const List<List<String>> strukturOrganisasi = [
  ['Dewan Pengawas', 'Mengawasi dan menetapkan kebijakan umum lembaga.'],
  ['Dewan Direksi', 'Dipimpin Direktur Utama; mengelola operasional lembaga.'],
  ['Satuan Kerja Pusat', 'Unit pusat: program & siaran, berita, teknik, keuangan, dan SDM.'],
  ['Satuan Kerja Daerah', 'Stasiun RRI di provinsi dan kabupaten/kota.'],
];

const List<Program> seedPrograms = [
  Program(
    id: 'pro1',
    nama: 'Pro 1',
    slogan: 'Pelayanan informasi & hiburan untuk masyarakat',
    deskripsi:
        'Programa 1 menyajikan informasi, layanan publik, dan hiburan yang '
        'dekat dengan kehidupan masyarakat di setiap daerah siaran.',
    warna: 0xFFC8102E,
    urutan: 1,
  ),
  Program(
    id: 'pro2',
    nama: 'Pro 2',
    slogan: 'Pusat kreativitas anak muda',
    deskripsi:
        'Programa 2 ditujukan bagi generasi muda: musik, gaya hidup, '
        'kreativitas, dan isu-isu yang dekat dengan anak muda.',
    warna: 0xFF1565C0,
    urutan: 2,
  ),
  Program(
    id: 'pro3',
    nama: 'Pro 3',
    slogan: 'Berita dan informasi nasional',
    deskripsi:
        'Programa 3 adalah jaringan berita dan informasi yang disiarkan '
        'secara nasional dan dapat diikuti dari berbagai daerah.',
    warna: 0xFF2E7D32,
    urutan: 3,
  ),
  Program(
    id: 'pro4',
    nama: 'Pro 4',
    slogan: 'Budaya dan pendidikan',
    deskripsi:
        'Programa 4 mengangkat seni budaya, pendidikan, dan pengetahuan '
        'untuk memperkaya wawasan pendengar.',
    warna: 0xFFEF6C00,
    urutan: 4,
  ),
  Program(
    id: 'voi',
    nama: 'Voice of Indonesia',
    slogan: 'Suara Indonesia untuk dunia',
    deskripsi:
        'Voice of Indonesia (VOI) adalah siaran luar negeri RRI yang '
        'memperkenalkan Indonesia kepada dunia dalam berbagai bahasa.',
    warna: 0xFF6A1B9A,
    urutan: 5,
  ),
];

const List<Stasiun> seedStations = [
  Stasiun(
    id: 'jakarta',
    nama: 'RRI Jakarta (Pusat)',
    kota: 'Jakarta',
    alamat: 'Jl. Medan Merdeka Barat No. 4-5, Jakarta Pusat',
  ),
  Stasiun(
    id: 'bandung',
    nama: 'RRI Bandung',
    kota: 'Bandung',
    alamat: 'Jl. Diponegoro No. 61, Bandung',
  ),
  Stasiun(
    id: 'yogyakarta',
    nama: 'RRI Yogyakarta',
    kota: 'Yogyakarta',
    alamat: 'Jl. Gadjah Mada No. 52, Yogyakarta',
  ),
  Stasiun(
    id: 'surabaya',
    nama: 'RRI Surabaya',
    kota: 'Surabaya',
    alamat: 'Jl. Pemuda No. 64, Surabaya',
  ),
];
