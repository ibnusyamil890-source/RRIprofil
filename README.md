# RRI Profile

Aplikasi mobile (Flutter) profil Radio Republik Indonesia — LKPD PPB, Kelompok 11, XII PPLG 1.

## Cara menjalankan

Folder ini hanya berisi kode Dart (`lib/`), `pubspec.yaml`, dan `test/`.
Folder platform (`android/`, `ios/`, dst.) dibuat otomatis oleh Flutter:

```bash
cd rri_profile
flutter create --project-name rri_profile --platforms=android,web .
flutter pub get
flutter run            # pilih emulator Android atau Chrome
```

`flutter create .` tidak menimpa file `lib/`, `pubspec.yaml`, dan `test/` yang sudah ada.
Jika ia membuat ulang `test/widget_test.dart`, pakai versi dari zip ini.

### Android: izin internet & url_launcher
Buka `android/app/src/main/AndroidManifest.xml`, lalu tambahkan **di dalam `<manifest>`** (di atas `<application>`):

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<queries>
  <intent><action android:name="android.intent.action.VIEW"/><data android:scheme="https"/></intent>
  <intent><action android:name="android.intent.action.DIAL"/><data android:scheme="tel"/></intent>
</queries>
```

## Mode data
Secara bawaan `useFirebase = false` (`lib/database/services.dart`): akun disimpan di HP dan
data program/stasiun dari `lib/database/seed_data.dart`, jadi **langsung jalan tanpa setup**.

Untuk memakai Firebase:
1. Buat project di Firebase Console, tambahkan app Android, taruh `google-services.json` di `android/app/`
   (atau jalankan `flutterfire configure`).
2. Aktifkan **Authentication > Email/Password** dan **Cloud Firestore**.
3. Buat koleksi `programs` (nama, slogan, deskripsi, warna, urutan) dan `stations` (nama, kota, alamat, telepon, website).
4. Ubah `useFirebase` menjadi `true`.

## Struktur
```
lib/
├── main.dart, theme.dart
├── models/      user.dart, program.dart, stasiun.dart
├── database/    data_service.dart, local_service.dart, firebase_service.dart, seed_data.dart, favorite_store.dart, services.dart
├── components/  navbar, info_cards (kartu program/stasiun), custom_input (input & tombol), async_list, helpers, rri_logo
└── pages/       splash, login, register, home, sejarah, program, stasiun, detail, saran, profil
assets/images/   taruh logo RRI & gambar di sini
```

## Yang perlu kalian lengkapi
- Ganti `RriLogo` dengan logo asli (`assets/images/logo_rri.png`) dan placeholder gambar di `detail_page.dart`.
- Cocokkan isi `seed_data.dart` (visi-misi, struktur, alamat, telepon stasiun) dengan sumber resmi rri.co.id.
- Kata sandi mode lokal tidak dienkripsi (khusus belajar); gunakan Firebase untuk akun sungguhan.

## Lanjut dengan GitHub Copilot
Buka folder di VS Code, lalu contoh prompt di Copilot Chat:
- "Tambahkan halaman daftar stasiun lengkap 38 provinsi ke seed_data.dart berdasarkan rri.co.id."
- "Tambahkan fitur pencarian di ProgramPage."
- "Buat unit test untuk LocalService (register, login salah, login benar)."
