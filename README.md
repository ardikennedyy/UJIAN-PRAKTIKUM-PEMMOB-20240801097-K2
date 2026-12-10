# Aplikasi Pemesanan Ruang Diskusi & Belajar (Ujian Pemrograman Mobile)

Aplikasi Flutter untuk pemesanan ruang diskusi dan belajar di perpustakaan atau gedung kampus.

## Aturan NIM Ganjil (Akhir 5, 3-Digit: #[005])
- **AppBar Format**: `#[3DigitNIM] | [Judul]` (e.g., `#[005] | Pemesanan Ruang Studi`)
- **Layout Daftar Ruang**: GridView (2 kolom)
- **Navigasi Utama**: Navigation Drawer
- **Tema Desain**: Oranye / Amber (Orange Primary)
- **Bahasa Default**: Bahasa Indonesia (`id`)
- **NIM di Request API POST**: `userId: 5`, `nim: "005"`

## 5 Halaman Inti
1. **Halaman Splash / Onboarding**: Menampilkan identitas NIM & tombol masuk portal reservasi.
2. **Halaman Utama Daftar Ruang**: Menampilkan daftar ruang dari REST API dengan GridView 2 kolom.
3. **Halaman Detail & Form Reservasi**: Keterangan ruang, input nama pemesan, tombol ambil koordinat LBS (dengan fallback kampus).
4. **Halaman Ringkasan Reservasi Aktif**: Daftar ruang terpesan beserta lokasi dan tombol batalkan reservasi.
5. **Halaman Profil & Pengaturan**: Statistik jumlah ruang dipesan, pengubah bahasa (ID/EN), identitas mahasiswa, dan Dark Mode switch.

## 5 Tahapan Pengujian & Build APK Release
1. **Unit Test Model (`RoomBooking.fromJson`)**: `test/unit_test_model.dart`
2. **Unit Test Ringkasan Reservasi**: `test/unit_test_summary.dart`
3. **Widget Test Antarmuka**: `test/widget_test_ui.dart`
4. **Eksekusi Pengujian**:
   Jalankan perintah berikut di terminal:
   ```bash
   flutter test
   ```
   *Expected Output: All tests passed!*
5. **Build & Rilis APK**:
   Jalankan perintah berikut di terminal:
   ```bash
   flutter build apk --release
   ```
   File APK output dapat ditemukan di `build/app/outputs/flutter-apk/app-release.apk`.
