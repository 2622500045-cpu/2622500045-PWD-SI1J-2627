# Pertemuan 11 (P11) - Koneksi Basis Data MySQL dan Operasi CRUD READ

Mata Kuliah: Pemrograman Web Dasar (IS205)  
Program Studi: Sistem Informasi - Fakultas Teknologi Informasi  
Institut Sains dan Bisnis Atma Luhur  
NIM / Nama: 2622500045 / Rian  

## Ringkasan Implementasi
- Konfigurasi koneksi PHP ke MySQL menggunakan MySQLi pada `koneksi.php` (basis data `db_pertemuan11`).
- Pengamanan keluaran HTML melalui fungsi `bersihkan()` dan `tebal()` pada `fungsi.php`.
- Pengambilan seluruh data kontak dari tabel `tbl_kontak_2622500045` (`SELECT * FROM tbl_kontak_2622500045 ORDER BY id DESC`) dan penyajiannya pada halaman web.

## Daftar Berkas
- `index.php`: Halaman utama aplikasi profil dan tampilan data kontak (`READ`).
- `koneksi.php`: Pengaturan koneksi MySQLi ke `db_pertemuan11`.
- `fungsi.php`: Fungsi bantu sanitasi keluaran HTML.
- `db_pwd_2622500045.sql`: Skema basis data dan tabel `tbl_kontak_2622500045`.
- `style.css`, `script.js`, `img/`: Aset antarmuka dan validasi klien.
