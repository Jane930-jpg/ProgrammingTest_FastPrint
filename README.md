# Tes Junior Programmer - Fastprint - Jane Iolana

Proyek ini adalah aplikasi manajemen produk yang terintegrasi dengan API Fastprint menggunakan Framework Yii 2.0 dan database MySQL.

## Fitur Utama
1. Sinkronisasi Data (API): Menarik data produk dari API Fastprint dengan sistem autentikasi dinamis (MD5).
2. Filter Otomatis: Menampilkan hanya produk dengan status "bisa dijual" pada halaman utama.
3. CRUD Lengkap: Fitur Tambah, Edit, dan Hapus untuk Produk, Kategori, dan Status.
4. Validasi Input: Validasi ketat pada form (Nama wajib diisi & Harga harus angka).
5. Konfirmasi Hapus: Fitur alert konfirmasi sebelum menghapus data untuk mencegah kesalahan.

## Prasyarat
- Laragon (Sangat disarankan) atau XAMPP.
- PHP 8.x.
- Composer (untuk instalasi framework).
- Database: MySQL/MariaDB (Akses via HeidiSQL).

## Langkah Instalasi
1. Persiapan Database:
   - Buat database baru di Laragon bernama `tes_fastprint`.
   - Import file `tes_fastprint.sql` (tersedia di root folder ini) ke dalam database tersebut.
2. Konfigurasi Aplikasi:
   - Buka file `basic/config/db.php`.
   - Pastikan pengaturan `dsn`, `username`, dan `password` sudah sesuai dengan database lokal Anda.
3. Instalasi Vendor:
   - Buka terminal di folder `basic` dan jalankan:
     ```bash
     composer install
     ```

## Cara Menjalankan Program
1. Langkah 1: Sinkronisasi API
   - Pastikan Laragon sudah berjalan.
   - Buka browser dan akses: `http://localhost/tes_fastprint/import_data.php`.
   - Tunggu hingga proses selesai. Script ini akan menarik data dari API dan memasukkannya ke database lokal.
2. Langkah 2: Menjalankan Web Aplikasi
   - Melalui terminal di folder `basic`, jalankan perintah:
     ```bash
     php yii serve
     ```
   - Copy link yang muncul (biasanya `http://localhost:8080`) dan buka di Chrome.
   - Tambahkan parameter route untuk melihat produk: `http://localhost:8080/index.php?r=produk`.

## Struktur Folder Penting
- `import_data.php`: Script penarik data dari API Fastprint.
- `tes_fastprint.sql`: Backup struktur dan data database lokal.
- `basic/`: Folder utama project Framework Yii 2.0.