# Pertemuan 13 (P13) - CRUD UPDATE I: Pemilihan Data dan Formulir Edit

Mata Kuliah: Pemrograman Web Dasar (IS205)  
Program Studi: Sistem Informasi - Fakultas Teknologi Informasi  
Institut Sains dan Bisnis Atma Luhur  
NIM / Nama: 2622500045 / Rian  

---

## B.1 Pemeriksaan Artefak Baseline P12

- Direktori sumber: `pertemuan-12/` (repositori `2622500045-PWD-SI1J-2627`)
- Status aplikasi: Dapat dijalankan
- Tampilan profil dan navigasi: Berfungsi
- Formulir Kontak: Dapat ditampilkan
- Fitur READ: Data kontak dari tabel `tbl_kontak_2622500045` berhasil ditampilkan
- Fitur CREATE: Data kontak baru berhasil disimpan menggunakan MySQLi Prepared Statement

**Catatan hasil pemeriksaan:**  
Artefak `pertemuan-12/` memiliki seluruh berkas pendukung (`index.php`, `fungsi.php`, `koneksi.php`, `script.js`, `style.css`, `db_pwd_2622500045.sql`, `img/foto-profil.jpg`) dan fungsionalitas READ serta CREATE tetap berjalan baik.

**Status pemeriksaan:** Berhasil

**Catatan kendala:**  
Tidak ada.

---

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan

**Lokasi direktori proyek:**  
`C:\laragon\www\pwd\2627\si1j\2622500045-PWD-SI1J-2627\pertemuan-13\` (disiapkan pada `C:\Users\riang\.gemini\antigravity\scratch\pertemuan-13\` untuk disalin ke direktori Laragon proyek)

**Hasil pemeriksaan struktur direktori:**
- `index.php`: Sesuai (dimodifikasi pada P13)
- `fungsi.php`: Tersedia
- `koneksi.php`: Tersedia
- `script.js`: Tersedia
- `style.css`: Tersedia (dimodifikasi pada P13)
- `README.md`: Tersedia (dokumentasi P13)
- `db_pwd_2622500045.sql`: Tersedia (diperbarui dengan struktur & data P13)
- Direktori `img/` dan berkas `foto-profil.jpg`: Tersedia

**Lingkungan runtime pengujian:**
- PHP CLI / Built-in Server: PHP 8.1.10 (`C:\laragon\bin\php\php-8.1.10-Win32-vs16-x64\php.exe`)
- MySQL Server: MySQL 8.0.30 (`C:\laragon\bin\mysql\mysql-8.0.30-winx64\bin\mysqld.exe`)

**Alamat aplikasi P13 (Laragon):**  
`http://localhost/pwd/2627/si1j/2622500045-PWD-SI1J-2627/pertemuan-13/`

**Hasil pengujian aplikasi:**
- Halaman utama: Dapat diakses (HTTP 200)
- Tampilan profil dan navigasi: Sesuai
- Formulir Kontak: Dapat ditampilkan
- Penyajian data kontak: Data berhasil ditampilkan

**Status pemeriksaan:** Berhasil

**Catatan kendala:**  
Tidak ada. Pastikan berkas `index.html` bawaan templat awal pada `pertemuan-13/` dihapus agar server web memuat `index.php`.

---

## B.3 Pemeriksaan Basis Data dan Tabel Kontak

- Nama basis data: `db_pertemuan11` (sesuai konfigurasi pada `koneksi.php`)
- Nama tabel: `tbl_kontak_2622500045`
- Atribut primary key: `id`
- Tipe data `id`: `INT`
- `AUTO_INCREMENT`: Ya
- Jumlah record awal pada berkas SQL: 4 record
- Record yang tersedia untuk pengujian: ID `1`, `2`, `3`, `4`

**Hasil pemeriksaan:**
- Basis data tersedia: Ya (`db_pertemuan11`)
- Tabel kontak tersedia: Ya (`tbl_kontak_2622500045`)
- Primary key dan `AUTO_INCREMENT` sesuai: Ya (`id INT AUTO_INCREMENT PRIMARY KEY`)
- Record kontak tersedia: Ya

**Catatan:**  
Penamaan basis data (`db_pertemuan11`) dan tabel (`tbl_kontak_2622500045`) mengikuti proyek P11/P12 yang aktif pada repositori.

---

## D.3 Pengujian Tautan Edit dan Pengiriman Primary Key

Setiap kartu record pada bagian **Data Kontak dari Basis Data** dilengkapi tautan:
```php
<p><a class="btn-edit" href="index.php?id=<?= bersihkan($data["id"]); ?>#contact">Edit</a></p>
```

**Hasil pemeriksaan tautan Edit:**

| ID Record | Tautan Edit | Parameter ID pada URL | Hasil |
| --- | --- | --- | --- |
| `1` | Dipilih | `id=1` | Sesuai |
| `4` | Dipilih | `id=4` | Sesuai |

**Contoh URL yang dihasilkan:**
- Record ID 1: `index.php?id=1#contact`
- Record ID 4: `index.php?id=4#contact`

**Catatan hasil pengujian:**  
Setiap record menampilkan tautan `Edit` yang menyertakan nilai `id` masing-masing record dan fragment `#contact` untuk mengarahkan tampilan ke bagian kontak.

**Status pengujian:** Berhasil

**Catatan kendala:**  
Tidak ada.

---

## E.4 Pengujian Penerimaan dan Validasi Primary Key melalui GET

**Hasil pengujian:**

| Parameter ID | Kondisi yang Diuji | Hasil Aktual |
| ------------ | ------------------------ | ------------------------ |
| `1` | Bilangan bulat positif | Lolos validasi |
| `abc` | Bukan bilangan bulat | Ditolak (`ID data tidak valid.`) |
| `0` | Di bawah batas minimal 1 | Ditolak (`ID data tidak valid.`) |

**Contoh URL yang diuji:**
- ID valid: `index.php?id=1#contact`
- ID tidak valid: `index.php?id=abc#contact`
- ID tidak valid: `index.php?id=0#contact`

**Catatan hasil pengujian:**  
ID bilangan bulat positif (`1`, `4`) lolos validasi `filter_var(..., FILTER_VALIDATE_INT, ["options" => ["min_range" => 1]])` dan melanjutkan ke proses pengambilan data. Nilai `abc` dan `0` ditolak serta menampilkan pesan `ID data tidak valid.`.

**Status pengujian:** Berhasil

**Catatan kendala:**  
Tidak ada.

---

## F.7 Pengujian Pengambilan Satu Record Menggunakan MySQLi Prepared Statement

### 1. Kueri SELECT
```sql
SELECT * FROM tbl_kontak_2622500045 WHERE id = ?
```

### 2. Penggunaan MySQLi Prepared Statement
- `mysqli_prepare()`: menyiapkan statement SELECT.
- `mysqli_stmt_bind_param()`: mengikat parameter ID menggunakan tipe `i` (integer).
- `mysqli_stmt_execute()`: menjalankan statement.
- `mysqli_stmt_get_result()`: mengambil hasil kueri.
- `mysqli_fetch_assoc()`: mengambil satu record dalam bentuk larik asosiatif.
- `mysqli_free_result()`: melepaskan hasil kueri.
- `mysqli_stmt_close()`: menutup statement.

### 3. Penanganan Kondisi

| Kondisi | Pesan aplikasi |
| ------------------------- | ---------------------------------------- |
| Persiapan statement gagal | `Kueri pengambilan data gagal disiapkan.` |
| Eksekusi kueri gagal | `Kueri pengambilan data gagal dijalankan.` |
| Hasil kueri gagal dibaca | `Hasil pengambilan data gagal dibaca.` |
| Record tidak ditemukan | `Data dengan ID tersebut tidak ditemukan.` |
| Record ditemukan | `Data berhasil ditemukan.` |

### 4. Hasil Pengujian

| ID yang Diuji | Kondisi Record | Pesan Aktual | Hasil |
| ------------- | --------------------- | ---------------------------------------- | ------ |
| `1` | Record tersedia | `Data berhasil ditemukan.` | Sesuai |
| `4` | Record tersedia | `Data berhasil ditemukan.` | Sesuai |
| `122` | Record tidak tersedia | `Data dengan ID tersebut tidak ditemukan.` | Sesuai |

### 5. Catatan Hasil Pengujian
Aplikasi berhasil mengambil satu record berdasarkan `id` menggunakan MySQLi Prepared Statement dan menampilkan pesan yang sesuai ketika record ditemukan maupun tidak ditemukan.

**Status pengujian:** Berhasil

**Catatan kendala:**  
Tidak ada.

---

## G.1 Penentuan Sumber Nilai Formulir

**Variabel yang digunakan:**

| Variabel | Fungsi |
| ------------------ | ---------------------------------------------------------- |
| `$modeEdit` | Menentukan apakah URL memuat parameter `id` |
| `$recordDitemukan` | Menentukan apakah record berhasil diperoleh melalui SELECT |
| `$tampilkanForm` | Menentukan apakah formulir ditampilkan (`!$modeEdit \|\| $recordDitemukan`) |
| `$nilaiForm` | Menentukan sumber nilai awal formulir |
| `$oldInput` | Mempertahankan masukan sebelumnya pada formulir tambah |

**Hasil pemeriksaan kode:**
- Kode pengambilan `$oldInput` dari session: Tetap tersedia
- Deklarasi `$modeEdit`: Sesuai
- Deklarasi `$recordDitemukan`: Sesuai
- Penentuan `$nilaiForm`: Sesuai

**Status pemeriksaan:** Sesuai

---

## G.2 Pengolahan Data Minat untuk Checkbox

**Kode pengolahan:**
```php
$minatForm = $recordDitemukan
    ? array_map("trim", explode(",", $dataEdit["minat"] ?? ""))
    : ($oldInput["minat"] ?? []);
```

**Hasil pemeriksaan kode:**
- Sumber data mode edit: `$dataEdit["minat"]`
- Pemisah data: koma (`,`)
- Fungsi pemisah teks: `explode()`
- Fungsi penghapus spasi: `array_map("trim", ...)`
- Sumber data mode tambah: `$oldInput["minat"]`

**Status pemeriksaan:** Sesuai

---

## G.3 Penerapan Nilai Awal pada Input dan Textarea

| Elemen | Sumber nilai | Pengamanan keluaran |
| -------- | ------------------------ | ------------------- |
| Nama | `$nilaiForm["nama"]` | `bersihkan()` |
| Email | `$nilaiForm["email"]` | `bersihkan()` |
| Semester | `$nilaiForm["semester"]` | `bersihkan()` |
| Tanggal | `$nilaiForm["tanggal"]` | `bersihkan()` |
| Pesan | `$nilaiForm["pesan"]` | `bersihkan()` |

**Status pemeriksaan:** Sesuai

---

## G.4 Pengujian Prefill Radio, Checkbox, dan Select

**Data pilihan pada record yang diuji (ID `1` dan ID `4`):**
- ID `1`: Jenis pesan `saran`, Minat `HTML, CSS`, Program studi `TI` (`Teknik Informatika`)
- ID `4`: Jenis pesan `pertanyaan`, Minat `HTML, CSS`, Program studi `SI` (`Sistem Informasi`)

**Hasil pemeriksaan formulir edit (ID `1`):**

| Elemen | Data pada record | Hasil tampilan |
| -------------------- | ----------------------- | -------------- |
| Radio jenis pesan | `saran` | Sesuai |
| Checkbox HTML | Dipilih (`HTML`) | Sesuai |
| Checkbox CSS | Dipilih (`CSS`) | Sesuai |
| Select program studi | `TI` | Sesuai |

**Pemeriksaan formulir tambah:**
- Radio jenis pesan (`$oldInput`): Sesuai
- Checkbox minat (`$oldInput`): Sesuai
- Select program studi (`$oldInput`): Sesuai

**Status pengujian:** Berhasil

---

## G.5 Pengujian Mode Formulir Tambah dan Edit

### 1. Mode Tambah
- Judul formulir: `Formulir Kontak`
- Tombol Kirim: Ditampilkan
- Tombol Batal: Ditampilkan
- Atribut validasi JavaScript (`data-validation="contact"`): Diterapkan
- Operasi CREATE (`POST` + PRG session) dan old input: Berfungsi

### 2. Mode Edit
- Judul formulir: `Formulir Edit Data Kontak`
- Data awal formulir: Sesuai untuk ID valid yang ditemukan; formulir disembunyikan untuk ID tidak valid (`abc`, `0`) atau ID tidak ditemukan (`122`)
- Tombol Kirim & Batal: Tidak ditampilkan
- Keterangan penyimpanan perubahan P14: Ditampilkan (`Formulir edit sedang dalam tahap penyajian data. Penyimpanan perubahan akan diterapkan pada P14.`)
- Pengiriman formulir edit: Dicegah melalui `onsubmit="return false;"`

**Batas implementasi P13:**  
Formulir edit belum memiliki mekanisme penyimpanan perubahan. Operasi `UPDATE` akan dikembangkan pada P14.

**Status pengujian:** Berhasil

---

## H & I Penyempurnaan Mode Formulir dan Tampilan Kartu Data Kontak

- **Pemisahan tampilan formulir (`style.css`):** Mode tambah menggunakan kelas `.form-tambah`, sedangkan mode edit menggunakan kelas `.form-edit` dengan latar hangat (`#fffbeb`) dan batas amber (`#f59e0b`), serta tautan kembali ke `index.php#contact`.
- **Pencegahan tampil formulir saat error GET:** Menggunakan `$tampilkanForm = !$modeEdit || $recordDitemukan;` sehingga ID tidak valid atau tidak ditemukan hanya menampilkan pesan kesalahan tanpa menampilkan formulir edit kosong.
- **Kartu responsif (`.contact-cards` & `.contact-card`):** Menampilkan setiap record dalam bentuk kartu dengan grid responsif (1 kolom pada layar kecil, 2 kolom pada `>= 768px`, 3 kolom pada `>= 1024px`, dan 4 kolom pada `>= 1280px`) serta tombol `.btn-edit` pada setiap kartu.