# Pertemuan 12 (P12) - CRUD CREATE: Penyimpanan Data dengan MySQLi Prepared Statement

Mata Kuliah: Pemrograman Web Dasar (IS205)  
Program Studi: Sistem Informasi - Fakultas Teknologi Informasi  
Institut Sains dan Bisnis Atma Luhur  
NIM / Nama: 2622500045 / Rian  

## Ringkasan Implementasi
1. **Aktivasi Session (`index.php`):** Memanggil `session_start()` pada baris awal sebelum keluaran HTML.
2. **Pemrosesan Formulir `POST` & Validasi Sisi Peladen:** Memvalidasi `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat[]`, `prodi`, dan `pesan`.
3. **Penyimpanan Data Aman:** Menjalankan kueri `INSERT INTO tbl_kontak_2622500045 ... VALUES (?, ?, ?, ?, ?, ?, ?, ?)` menggunakan `mysqli_prepare()`, `mysqli_stmt_bind_param()`, `mysqli_stmt_execute()`, dan `mysqli_stmt_close()`.
4. **Pola PRG (Post-Redirect-Get):** Mengalihkan ulang dengan `header("Location: index.php#contact"); exit;` serta menyimpan pesan status, error, dan *old input* ke `$_SESSION` untuk ditampilkan satu kali.

## Daftar Berkas
- `index.php`: Aplikasi utama dengan operasi `CREATE` dan `READ`.
- `koneksi.php`: Koneksi MySQLi ke `db_pertemuan11`.
- `fungsi.php`: Fungsi bantu `bersihkan()` dan `tebal()`.
- `db_pwd_2622500045.sql`: Data awal dan skema tabel kontak.
- `style.css`, `script.js`, `img/`: Tampilan responsif dan validasi JavaScript.
