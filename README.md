# Gelang App

Aplikasi mobile Flutter untuk mendesain gelang Italian bracelet kustom. Tampilan dibuat dari desain Figma "low fidelity ITB".

## Fitur (UI sudah jadi)
- Landing, Beranda, dan menu drawer
- Builder desain gelang
- Desain Saya dan detail desain
- Keranjang, Checkout, Kode Pembayaran (QRIS/VA), Konfirmasi Pembayaran
- Pesanan Saya dan Lacak Pesanan
- Profile: Informasi Profil, Riwayat Pencarian, Alamat, Favorit

## Cara menjalankan
1. Install Flutter (versi yang dipakai: 3.47.2).
2. Clone repo ini:
   ```
   git clone https://github.com/USERNAME/gelang_app.git
   cd gelang_app
   ```
3. Ambil dependency:
   ```
   flutter pub get
   ```
4. Nyalakan emulator Android atau sambungkan HP, lalu:
   ```
   flutter run
   ```

## Struktur folder
```
lib/
  core/      warna dan helper
  data/      model dan data sementara
  pages/     semua layar
  widgets/   widget yang dipakai ulang
assets/images/   gambar
```

## Bagian yang masih dummy (tugas backend)
| Bagian | Lokasi sekarang | Keterangan |
|---|---|---|
| Login | `isLoggedIn` di `data/app_data.dart` | Baru true/false, belum ada akun asli |
| Pesanan, keranjang, desain saya | `data/app_data.dart` | List di memori, hilang saat app di-restart |
| Alamat, favorit, riwayat pencarian | `pages/profile_extra_pages.dart` | List di memori |
| Pembayaran | `pages/payment_pages.dart` | QRIS pakai gambar tetap, VA angka tetap |
| Informasi Profil | `pages/profile_page.dart` | Tombol Simpan hanya menampilkan pesan |
| Daftar Pesanan Saya | `pages/pesanan_saya_page.dart` | Data contoh lokal |

Saran: buat folder `lib/services/` untuk fungsi pemanggil API, lalu ganti list dummy di atas dengan data dari API.

## Catatan
- Bentuk data mengacu ke class di `lib/data/models.dart` (`Pesanan`, `CartItem`, dll) dan `AlamatItem` di `profile_extra_pages.dart`.
- Jangan commit password, API key, atau token.
- Kerja di branch sendiri, lalu gabungkan lewat Pull Request.