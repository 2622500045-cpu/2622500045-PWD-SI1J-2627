# PWD – Pertemuan 14 (UPDATE II)

## Identitas Pengembangan

- Mata kuliah: Pemrograman Web Dasar (IS205)
- Program Studi: Sistem Informasi – Fakultas Teknologi Informasi
- Institut: Institut Sains dan Bisnis Atma Luhur
- NIM / Nama: `2622500045` / `Rian`
- Pertemuan: 14
- Topik: CRUD – UPDATE II: Validasi dan Penyimpanan Perubahan Data
- Direktori pengembangan: `pertemuan-14/`
- Baseline: Kode final P13 (`pertemuan-13/`)

## Ruang Lingkup P14

Pengembangan P14 melanjutkan aplikasi P13 dengan menambahkan proses validasi dan penyimpanan perubahan data melalui operasi `UPDATE` pada tabel `tbl_kontak_2622500045` di basis data `db_pertemuan11`.

Ruang lingkup pengembangan meliputi:

1. Pemrosesan formulir edit menggunakan metode `POST`.
2. Validasi primary key dan data masukan di sisi peladen.
3. Normalisasi masukan sebelum penyimpanan.
4. Penyimpanan perubahan menggunakan MySQLi Prepared Statement.
5. Penerapan PRG dan flash message berbasis session.
6. Pemertahanan nilai masukan ketika validasi atau `UPDATE` tidak berhasil.
7. Pengujian `UPDATE` dan verifikasi hasil melalui `READ`.
8. Dokumentasi dan pengelolaan perkembangan kode menggunakan Git/GitHub.

Operasi `CREATE` dan `READ` dari P13 tetap dipertahankan. Operasi `DELETE` tidak termasuk dalam pembahasan P14.

---

## Catatan Tahapan Pengembangan

**Tahap A – Pendahuluan**

- Posisi P14: Melanjutkan proses `UPDATE` dari pemilihan data dan formulir edit pada P13.
- Fokus pengembangan: Validasi dan penyimpanan perubahan data.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap ini.

---

## B.1 Pemeriksaan Artefak P13

- Direktori sumber: `pertemuan-13/`
- Status aplikasi: Dapat dijalankan
- Tampilan profil dan navigasi: Berfungsi
- Fitur READ: Data berhasil ditampilkan
- Formulir edit: Data record berhasil ditampilkan
- Fitur CREATE: Berhasil

**Catatan hasil pemeriksaan:**  
Artefak `pertemuan-13/` berisi `index.php`, `fungsi.php`, `koneksi.php`, `script.js`, `style.css`, `README.md`, `db_pwd_2622500045.sql`, dan `img/foto-profil.jpg`. Fitur READ, CREATE, serta penyajian data awal pada formulir edit berfungsi dengan baik.

**Status pemeriksaan:** Berhasil

**Catatan kendala:**  
Tidak ada.

---

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan

**Lokasi direktori proyek:**  
`C:\laragon\www\pwd\2627\si1j\2622500045-PWD-SI1J-2627\pertemuan-14\` (disiapkan juga salinan pada `C:\Users\riang\.gemini\antigravity\scratch\pertemuan-14\`)

**Hasil pemeriksaan struktur direktori:**
- `index.php`: Tersedia (dikembangkan pada P14)
- `fungsi.php`: Tersedia
- `koneksi.php`: Tersedia
- `script.js`: Tersedia
- `style.css`: Tersedia
- `README.md`: Tersedia (dokumentasi P14)
- `db_pwd_2622500045.sql`: Tersedia (ekspor basis data untuk P14)
- Direktori `img/` dan berkas `foto-profil.jpg`: Tersedia

**Hasil pemeriksaan layanan:**
- PHP CLI / Built-in Server: Berjalan (PHP 8.1.10)
- MySQL: Berjalan (MySQL 8.0.30)

**Alamat aplikasi P14:**  
`http://localhost/pwd/2627/si1j/2622500045-PWD-SI1J-2627/pertemuan-14/`

**Hasil pengujian aplikasi:**
- Halaman utama: Dapat diakses (HTTP 200)
- Tampilan profil dan navigasi: Sesuai
- Penyajian data kontak: Data berhasil ditampilkan

**Catatan hasil pemeriksaan:**  
Seluruh berkas baseline P13 berhasil disalin ke `pertemuan-14/` (tanpa menyertakan `README.md` dan SQL P13, serta menghapus templat awal `index.html`). Aplikasi dapat diakses dan menampilkan data kontak.

**Status pemeriksaan:** Berhasil

**Catatan kendala:**  
Tidak ada.

---

## B.3 Pemeriksaan Basis Data dan Tabel Kontak

- Nama basis data: `db_pertemuan11` (mengikuti `koneksi.php` dari P11–P13)
- Nama tabel: `tbl_kontak_2622500045`
- Atribut primary key: `id`
- Tipe data `id`: `INT`
- `AUTO_INCREMENT`: Ya
- Jumlah record saat pemeriksaan awal: 1 record (kemudian menjadi 2 record setelah pengujian CREATE pada P14)
- Record yang tersedia untuk pengujian: ID `1` (`Rian`)

**Hasil pemeriksaan:**
- Basis data tersedia: Ya
- Tabel kontak tersedia: Ya
- Struktur atribut sesuai: Ya (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`)
- Primary key dan `AUTO_INCREMENT` sesuai: Ya
- Record kontak tersedia: Ya

**Catatan hasil pemeriksaan:**  
Struktur tabel `tbl_kontak_2622500045` pada basis data `db_pertemuan11` telah sesuai dengan kebutuhan operasi `UPDATE` satu tabel pada P14.

**Status pemeriksaan:** Berhasil

**Catatan kendala:**  
Tidak ada.

---

## C. Pemahaman Alur Validasi dan Penyimpanan Perubahan Data

Materi yang telah dipelajari:

1. Alur UPDATE tahap kedua.
2. Pengiriman data formulir edit menggunakan POST.
3. Pemeriksaan metode permintaan dan aksi formulir.
4. Validasi primary key sebelum UPDATE.
5. Normalisasi dan validasi data masukan.
6. Penyimpanan perubahan menggunakan MySQLi Prepared Statement.
7. Pola Post-Redirect-Get (PRG) dan flash message.
8. Pemertahanan nilai masukan menggunakan session.
9. Verifikasi perubahan melalui operasi READ.

**Hasil pemahaman:**  
Alur `UPDATE` pada P14 dimulai dari pengiriman formulir edit melalui `POST` beserta `aksi=update` dan `id` record. Peladen memverifikasi metode `POST`, nilai `aksi`, validitas bilangan bulat positif `id`, menormalisasi dan memvalidasi seluruh masukan, lalu memastikan keberadaan record melalui `SELECT` berparameter sebelum menjalankan `UPDATE` dengan MySQLi Prepared Statement. Setelah selesai, aplikasi menerapkan PRG dengan flash message berbasis session; jika gagal pada `id` yang valid, pengguna diarahkan kembali ke `index.php?id={id}#contact` dengan mempertahankan masukan melalui `$_SESSION["old_input"]`, sedangkan jika berhasil diarahkan ke `index.php#contact` untuk verifikasi melalui `READ`.

**Status pembelajaran:** Selesai

**Perubahan kode:** Belum ada pada tahap C. Perubahan kode dimulai pada bagian D.

---

## D.1 Pemeriksaan Struktur Formulir Edit

- Berkas yang diperiksa: `index.php`
- Elemen formulir: `#contactForm`
- Metode formulir: `POST`
- Tujuan pengiriman: `index.php`
- Pencegahan pengiriman pada mode edit: Ditemukan (`onsubmit="return false;"` pada baseline P13)
- Data lama pada formulir edit: Ditampilkan
- Tombol formulir tambah: Tersedia

**Hasil pemeriksaan aktual:**  
Pada kondisi awal salinan P13, `<form id="contactForm">` menggunakan `method="post"`, `action="index.php"`, `novalidate`, serta `onsubmit="return false;"` saat `$modeEdit` aktif. Mode tambah menampilkan tombol `Kirim` dan `Batal`.

**Status pemeriksaan:** Selesai

---

## D.2 Mengaktifkan Pengiriman Formulir Edit

- Berkas: `index.php`
- Lokasi perubahan: Elemen pembuka `#contactForm`
- Metode pengiriman: `POST`
- Atribut `onsubmit="return false;"`: Sudah dihapus

**Hasil pemeriksaan aktual:**  
Atribut `onsubmit="return false;"` telah dihapus dari `<form id="contactForm">`, sedangkan kelas `.form-edit`/`.form-tambah` dan atribut `data-validation="contact"` (khusus mode tambah) tetap dipertahankan.

**Status:** Selesai

**Catatan:** Pengiriman formulir telah diaktifkan. Informasi aksi dan primary key ditambahkan pada tahap D.3.

---

## D.3 Menambahkan Aksi Formulir dan Primary Key

- Berkas: `index.php`
- Lokasi penambahan: Setelah elemen pembuka `<form>` dan sebelum `form-feedback`.
- Input tersembunyi `aksi`: Sudah ditambahkan
- Input tersembunyi `id` pada mode edit: Sudah ditambahkan

**Hasil pemeriksaan formulir edit:**
- Nilai `aksi`: `update`
- Nilai `id`: `1` (sesuai ID record yang dipilih)

**Hasil pemeriksaan formulir tambah:**
- Nilai `aksi`: `tambah`

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## D.4 Pemisahan Tombol Formulir Tambah dan Edit

**Hasil pemeriksaan formulir tambah:**
- Tombol Kirim: Ditampilkan
- Tombol Batal: Ditampilkan

**Hasil pemeriksaan formulir edit:**
- Tombol Simpan Perubahan: Ditampilkan
- Tautan Batal: Ditampilkan
- Tujuan tautan Batal: Sesuai (`index.php#contact`)

**Hasil pemeriksaan record tidak ditemukan:**
- Tombol pengiriman formulir: Tidak ditampilkan

**Catatan hasil pengujian:**  
Pada mode tambah muncul tombol `Kirim` dan `Batal`, pada mode edit dengan record ditemukan muncul tombol `Simpan Perubahan` dan tautan `Batal` menuju `index.php#contact`, dan pada mode edit dengan record tidak ditemukan tombol pengiriman tidak ditampilkan.

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## E.1 Pemeriksaan Metode Permintaan

- Berkas: `index.php`
- Pemeriksaan: `$_SERVER["REQUEST_METHOD"] === "POST"`
- Kondisi pemeriksaan: Tetap tersedia
- Posisi pemeriksaan: Sebelum pemrosesan data formulir.

**Hasil pemeriksaan aktual:**  
Blok pemrosesan formulir diawali oleh pemeriksaan `if ($_SERVER["REQUEST_METHOD"] === "POST")` sebelum pengambilan nilai `$_POST`.

**Status:** Selesai

---

## E.2 Pemeriksaan Aksi Formulir

- Berkas: `index.php`
- Variabel aksi: `$aksiForm`
- Nilai yang diizinkan: `tambah` dan `update`
- Pemeriksaan menggunakan: `in_array()`
- Penanganan aksi tidak valid: Session (`form_errors`, `blokir_form`), redirect, dan `exit`.

**Hasil pemeriksaan aktual:**  
Pemeriksaan `$aksiForm` dengan `in_array($aksiForm, ["tambah", "update"], true)` ditempatkan di awal blok `POST` dan sesuai dengan nilai input tersembunyi pada formulir tambah dan edit.

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## E.3 Validasi Primary Key

- Berkas: `index.php`
- Variabel masukan: `$idInput`
- Variabel hasil validasi: `$idUpdate`
- Sumber nilai: `$_POST["id"]`
- Fungsi validasi: `FILTER_VALIDATE_INT`
- Batas minimum: `1`
- Penanganan primary key tidak valid: Session (`form_errors`, `old_input`, `blokir_form`), redirect, dan `exit`.

**Hasil pemeriksaan aktual:**  
Validasi `$idUpdate` hanya dijalankan ketika `$aksiForm === "update"`, setelah pemeriksaan aksi dan sebelum pengambilan data formulir.

**Status:** Selesai

---

## E.4 Pemeriksaan Penanganan Permintaan Tidak Valid

**Hasil pemeriksaan kode:**
- Aksi formulir tidak valid: Ditangani
- Primary key tidak valid: Ditangani
- Pesan kesalahan disimpan melalui session: Ya
- Redirect dilakukan: Ya
- Pemrosesan dihentikan menggunakan `exit`: Ya
- Urutan pemeriksaan: Sesuai

**Catatan hasil pemeriksaan:**  
Aksi selain `tambah`/`update` serta `id` non-integer atau `< 1` pada aksi `update` langsung menyimpan pesan galat ke session, mengatur `$_SESSION["blokir_form"] = true`, mengarahkan ke `index.php#contact`, dan menghentikan eksekusi dengan `exit`.

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## F.1 Pengambilan Data Masukan Formulir

- Berkas: `index.php`
- Sumber data: `$_POST`
- Data teks: nama, email, semester, tanggal, jenis pesan, program studi, dan pesan.
- Data checkbox: `minat`
- Pemeriksaan tipe data: `is_string()` dan `is_array()`
- Pembatasan pilihan checkbox: `HTML` dan `CSS`
- Penghapusan pilihan ganda: `array_unique()`

**Hasil pemeriksaan aktual:**  
Seluruh data teks diperiksa dengan `is_string()` dan dibersihkan dengan `trim()`, sedangkan `minat` diperiksa dengan `is_array()` dan disaring hanya untuk nilai `HTML` dan `CSS`.

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## F.2 Normalisasi Data Masukan

- Normalisasi teks: `trim()`
- Pembatasan checkbox: `in_array()` dengan nilai `HTML` dan `CSS`
- Penghapusan duplikasi: `array_unique()`
- Penyusunan ulang indeks: `array_values()`

**Hasil pemeriksaan aktual:**  
Seluruh masukan teks telah melalui `trim()`, dan `$minatValid = array_values(array_unique($minatValid));` berada tepat setelah `foreach` di dalam blok `POST`.

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## F.3 Validasi Data Masukan

Validasi sisi peladen telah disesuaikan untuk memeriksa nama, email, semester, tanggal, jenis pesan, minat, program studi, dan pesan.

**Hasil pemeriksaan aktual:**
- Nama: Sesuai (3 sampai 50 karakter)
- Email: Sesuai (`FILTER_VALIDATE_EMAIL`)
- Semester: Sesuai (`FILTER_VALIDATE_INT`, 1 sampai 14)
- Tanggal: Sesuai (`preg_match` format `YYYY-MM-DD` dan `checkdate()`)
- Jenis pesan: Sesuai (`pertanyaan` atau `saran`)
- Minat: Sesuai (minimal 1 pilihan `HTML`/`CSS`)
- Program studi: Sesuai (`SI` atau `TI`)
- Pesan: Sesuai (wajib diisi dan maksimal 300 karakter)

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## F.4 Penyusunan Nilai Masukan

- Nama larik: `$oldInput`
- Jumlah elemen: 8
- Data yang disimpan: nama, email, semester, tanggal, jenis pesan, minat, program studi, dan pesan.

**Hasil pemeriksaan aktual:**  
Larik `$oldInput` memuat kedelapan kunci elemen formulir (`nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) dengan nilai yang sudah dinormalisasi.

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## F.5 Penanganan Kesalahan Validasi

- Pemeriksaan kesalahan: `count($errors) > 0`
- Session pesan kesalahan: `$_SESSION["form_errors"]`
- Session nilai masukan: `$_SESSION["old_input"]`
- Penghapusan pesan keberhasilan sebelumnya: `unset($_SESSION["status_validasi"])`
- Proses penyimpanan hanya dilanjutkan jika tidak terdapat kesalahan.

**Hasil pemeriksaan aktual:**  
Struktur percabangan `if (count($errors) > 0) { ... } elseif ($aksiForm === "update") { ... } else { ... }` memisahkan penanganan kesalahan, operasi `UPDATE`, dan operasi `CREATE`.

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## G.1 Pemeriksaan Keberadaan Record

- Berkas: `index.php`
- Variabel kueri: `$sqlCek`
- Tabel: `tbl_kontak_2622500045`
- Kondisi pencarian: `WHERE id = ?`
- Variabel statement: `$stmtCek`
- Variabel hasil pemeriksaan: `$recordAda`
- Parameter: `$idUpdate`
- Tipe parameter: `i`

**Hasil pemeriksaan aktual:**  
Keberadaan record diperiksa menggunakan `SELECT id FROM tbl_kontak_2622500045 WHERE id = ?` dan prepared statement dengan parameter integer `$idUpdate` sebelum menjalankan `UPDATE`.

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## G.2 Penyusunan Kueri UPDATE

- Nama tabel: `tbl_kontak_2622500045`
- Variabel kueri: `$sqlUpdate`
- Jumlah atribut yang diperbarui: 8
- Kondisi record: `WHERE id = ?`
- Penggabungan pilihan minat: `implode(", ", $minatValid)`

**Hasil pemeriksaan aktual:**  
Kueri `$sqlUpdate` memperbarui delapan kolom (`nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) pada tabel `tbl_kontak_2622500045` dengan klausa `WHERE id = ?`.

**Status:** Selesai

---

## G.3 Persiapan Kueri UPDATE

- Fungsi: `mysqli_prepare()`
- Koneksi: `$koneksi`
- Kueri: `$sqlUpdate`
- Variabel statement: `$stmtUpdate`

**Hasil pemeriksaan aktual:**  
Statement disiapkan menggunakan `$stmtUpdate = mysqli_prepare($koneksi, $sqlUpdate);`.

**Status:** Selesai

---

## G.4 Pengikatan Parameter UPDATE

- Fungsi: `mysqli_stmt_bind_param()`
- Statement: `$stmtUpdate`
- String tipe: `ssisssssi`
- Jumlah parameter: 9
- Primary key: `$idUpdate`

**Hasil pemeriksaan aktual:**  
Sembilan parameter diikat berurutan (`$nama`, `$email`, `$semesterValid`, `$tanggal`, `$jenisPesan`, `$minat`, `$prodi`, `$pesan`, `$idUpdate`) dengan string tipe `ssisssssi` sesuai urutan placeholder pada `$sqlUpdate`.

**Status:** Selesai

---

## G.5 Eksekusi Kueri UPDATE

- Fungsi eksekusi: `mysqli_stmt_execute()`
- Statement: `$stmtUpdate`
- Pesan keberhasilan: `$_SESSION["status_validasi"]`
- Pesan kegagalan: `$_SESSION["form_errors"]`
- Pemertahanan nilai masukan: `$_SESSION["old_input"]`
- Penutupan statement: `mysqli_stmt_close()`

**Hasil pemeriksaan aktual:**  
Eksekusi statement menghasilkan pesan keberhasilan `"Perubahan data berhasil disimpan."` atau pesan gagal ke session, lalu menutup `$stmtUpdate` menggunakan `mysqli_stmt_close($stmtUpdate)`.

**Status:** Selesai

---

## G.6 Penanganan Hasil dan Kegagalan UPDATE

**Hasil pemeriksaan kode:**
- Record tidak ditemukan atau tidak dapat diperiksa: Ditangani
- Kueri UPDATE gagal disiapkan: Ditangani
- Eksekusi UPDATE gagal: Ditangani
- Eksekusi UPDATE berhasil: Ditangani
- Nilai masukan dipertahankan ketika gagal: Ya
- Statement ditutup: Ya
- Kode CREATE P13 tetap dipertahankan: Ya

**Catatan hasil pemeriksaan:**  
Cabang `UPDATE` menangani kondisi `!$recordAda`, kegagalan `mysqli_prepare()`, kegagalan `mysqli_stmt_execute()`, serta keberhasilan eksekusi, sementara cabang `else` tetap mempertahankan kode `INSERT` (`CREATE`) dari P13.

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## H.1 Memahami Pola PRG

- Metode pengiriman formulir: `POST`
- Metode setelah redirect: `GET`
- Fungsi redirect: `header()`
- Penghentian pemrosesan: `exit`
- Penyimpanan pesan sementara: Session

**Hasil pemeriksaan aktual:**  
Formulir mengirim data melalui `POST`, seluruh pemrosesan berada sebelum output HTML, dan diakhiri dengan `header("Location: ...")` serta `exit`.

**Status:** Selesai

---

## H.2 Penentuan Tujuan Redirect

- Variabel pemeriksaan: `$updateGagal`
- Kondisi: Aksi `update` dan terdapat pesan kesalahan.
- Tujuan ketika UPDATE gagal: `index.php?id={id}#contact`
- Tujuan ketika UPDATE berhasil: `index.php#contact`
- Fungsi redirect: `header()`
- Penghentian pemrosesan: `exit`

**Hasil pemeriksaan aktual:**  
Variabel `$updateGagal = ($aksiForm === "update" && count($_SESSION["form_errors"] ?? []) > 0);` mengarahkan ke `index.php?id={$idUpdate}#contact` saat gagal `UPDATE` dan ke `index.php#contact` saat berhasil atau saat aksi `tambah`.

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## H.3 Pemertahanan Konteks Edit

**Hasil pemeriksaan kode:**
- Kondisi kegagalan UPDATE: Sesuai
- Primary key disertakan pada tujuan redirect ketika gagal: Ya
- Tujuan redirect ketika gagal: `index.php?id={id}#contact`
- Tujuan redirect ketika berhasil: `index.php#contact`

**Catatan hasil pemeriksaan:**  
Pengujian HTTP `POST` dengan validasi gagal maupun record tidak ditemukan pada `id` valid berhasil mengarahkan kembali (`302`) ke `index.php?id={id}#contact` sehingga konteks edit tetap terjaga.

**Status:** Selesai

---

## H.4 Penampilan Flash Message

- Variabel pesan kesalahan: `$errors`
- Variabel pesan keberhasilan: `$statusValidasi`
- Tampilan pesan kesalahan: `form-feedback-error`
- Tampilan pesan keberhasilan: `form-feedback-success`
- Fungsi penanganan keluaran: `bersihkan()`

**Hasil pemeriksaan aktual:**
- Pesan kesalahan: Tersedia
- Pesan keberhasilan: Tersedia
- Posisi pesan: Sebelum formulir

**Status:** Selesai

---

## H.5 Pengelolaan Flash Message dan Session

**Hasil pemeriksaan aktual:**
- Pengambilan `form_errors`: Sesuai
- Pengambilan `status_validasi`: Sesuai
- Pengambilan `old_input`: Sesuai
- Pemeriksaan `hasOldInput`: Sesuai
- Pengambilan `blokir_form`: Sesuai
- Penghapusan session setelah diambil: Sesuai

**Status:** Selesai

**Catatan kendala:**  
Tidak ada.

---

## I.1 Penyimpanan Nilai Masukan ke Session

**Hasil pemeriksaan kode:**
- Validasi gagal: Tersedia
- Record tidak ditemukan: Tersedia
- Kueri UPDATE gagal disiapkan: Tersedia
- Eksekusi UPDATE gagal: Tersedia

**Catatan hasil pemeriksaan:**  
Keempat kondisi kegagalan menyimpan `$oldInput` ke `$_SESSION["old_input"]` agar dapat ditampilkan kembali setelah redirect.

**Status pemeriksaan:** Sesuai

**Catatan kendala:**  
Tidak ada.

---

## I.2 Pengambilan Nilai Masukan dari Session

**Hasil pemeriksaan kode:**
- Pengambilan `$oldInput`: Sesuai
- Deklarasi `$hasOldInput`: Sesuai
- Penghapusan `$_SESSION["old_input"]`: Sesuai
- Urutan penempatan kode: Sesuai

**Catatan hasil pemeriksaan:**  
`$hasOldInput = isset($_SESSION["old_input"]);` dievaluasi sebelum `unset($_SESSION["old_input"]);` sehingga status keberadaan masukan lama terdeteksi akurat sebelum dibersihkan.

**Status pemeriksaan:** Sesuai

**Catatan kendala:**  
Tidak ada.

---

## I.3 Penentuan Sumber Nilai Formulir

**Hasil pemeriksaan kode:**
- `$nilaiForm` menggunakan `$dataEdit` ketika record ditemukan dan tidak terdapat old input: Sesuai
- `$nilaiForm` menggunakan `$oldInput` ketika old input tersedia: Sesuai
- `$minatForm` menggunakan sumber nilai yang sesuai: Sesuai

**Catatan hasil pemeriksaan:**  
`$nilaiForm` dan `$minatForm` memakai kondisi `($recordDitemukan && !$hasOldInput)` sehingga masukan gagal terbaru milik pengguna tetap diprioritaskan di atas data awal basis data.

**Status pemeriksaan:** Sesuai

**Catatan kendala:**  
Tidak ada.

---

## I.4 Pengujian Pemertahanan Nilai Formulir

**Data record yang diuji:**
- ID record: `1`
- Nama: `Rian` (diubah sementara menjadi `Rian Uji Validasi` dengan `semester=0` untuk memicu gagal validasi)

**Hasil pengujian:**

| Elemen formulir | Hasil tampilan |
| -------------------- | --------------------- |
| Nama | Sesuai (`Rian Uji Validasi`) |
| Email | Sesuai (`rian.uji@example.com`) |
| Semester | Sesuai (`0`) |
| Tanggal | Sesuai (`2026-12-15`) |
| Radio jenis pesan | Sesuai (`pertanyaan` terpilih) |
| Checkbox minat | Sesuai (`CSS` terpilih, `HTML` tidak) |
| Select program studi | Sesuai (`SI` terpilih) |
| Pesan | Sesuai (`Pesan uji validasi gagal`) |

**Catatan hasil pengujian:**  
Setelah `POST` gagal validasi pada `semester=0`, browser diarahkan ke `index.php?id=1#contact`, pesan error `Semester harus berupa angka 1 sampai 14.` ditampilkan, dan kedelapan elemen formulir mempertahankan nilai masukan yang dikirim sebelumnya.

**Status pengujian:** Berhasil

**Catatan kendala:**  
Tidak ada.

---

## I.5 Pengujian Primary Key dan Record Tidak Ditemukan

**Hasil pengujian primary key tidak valid:**
- ID yang diuji: `0` (melalui `POST` dengan `aksi=update&id=0`, serta `GET ?id=0`)
- Pesan kesalahan: Ditampilkan (`ID data tidak valid. Perubahan tidak dapat disimpan.` pada `POST`; `ID data tidak valid.` pada `GET`)
- Formulir: Diblokir pada `POST` (`$blokirForm = true`); pada `GET ?id=0` tombol `Simpan Perubahan` tidak ditampilkan

**Hasil pengujian record tidak ditemukan:**
- ID yang diuji: `9999` (pada `GET ?id=9999` dan `POST` dengan `aksi=update&id=9999`)
- Pesan kesalahan: Ditampilkan (`Data dengan ID tersebut tidak ditemukan.` pada `GET`; `Data yang akan diubah tidak ditemukan atau tidak dapat diperiksa.` pada `POST`)
- Formulir edit: Ditampilkan (tanpa input tersembunyi `aksi`/`id`)
- Tombol Simpan Perubahan: Tidak ditampilkan

**Catatan hasil pengujian:**  
Kedua kondisi ditangani sesuai alur P14: primary key tidak valid pada `POST` memblokir formulir, sedangkan record tidak ditemukan tetap menampilkan pesan galat tanpa tombol penyimpanan perubahan.

**Status pengujian:** Berhasil

**Catatan kendala:**  
Tidak ada.

---

## J.1 Memastikan Pemisahan Aksi Formulir

**Hasil pemeriksaan formulir tambah:**
- Nilai `aksi`: `tambah`
- Primary key: Tidak dikirimkan

**Hasil pemeriksaan formulir edit:**
- Nilai `aksi`: `update`
- Primary key: `1` (sesuai ID record yang dipilih)

**Hasil pemeriksaan record tidak ditemukan:**
- Aksi UPDATE: Tidak dikirimkan
- Primary key UPDATE: Tidak dikirimkan

**Catatan hasil pemeriksaan:**  
Elemen input tersembunyi pada `<form id="contactForm">` memisahkan mode tambah, mode edit record ditemukan, dan mode edit record tidak ditemukan secara tepat.

**Status:** Selesai

---

## J.2 Memastikan Formulir Edit Berdasarkan Record

**Hasil pemeriksaan record ditemukan:**
- Data awal formulir: Ditampilkan
- Tombol Simpan Perubahan: Ditampilkan
- Tautan Batal: Ditampilkan

**Hasil pemeriksaan record tidak ditemukan:**
- Pesan data tidak ditemukan: Ditampilkan
- Tombol pengiriman formulir: Tidak ditampilkan

**Hasil pemeriksaan mode tambah:**
- Tombol Kirim: Ditampilkan
- Tombol Batal: Ditampilkan

**Catatan hasil pengujian:**  
Seluruh kondisi penampilan tombol dan data pada mode edit ditemukan, tidak ditemukan, serta mode tambah berjalan sesuai rancangan.

**Status:** Selesai

---

## J.3 Menerapkan dan Menguji Kondisi Penampilan Formulir

- Kondisi penampilan: `if (!$blokirForm)`
- Pengujian kondisi normal: Formulir ditampilkan
- Pengujian kondisi `$blokirForm = true` (melalui POST `aksi=hapus` dan `aksi=update&id=0`): Formulir disembunyikan setelah redirect
- Setelah reload berikutnya (`session` telah di-unset): Formulir ditampilkan kembali
- Perintah pengujian sementara pada kode: Tidak ada (kode bersih)

**Catatan hasil pengujian:**  
Kondisi `if (!$blokirForm)` menyembunyikan `<form id="contactForm">` ketika `$_SESSION["blokir_form"]` bernilai `true` dan menampilkannya kembali pada permintaan `GET` normal berikutnya.

**Status:** Selesai

---

## J.4 Memverifikasi Hasil UPDATE melalui READ

**Data record yang diuji:**
- ID record: `1` (pengujian HTTP end-to-end: `Rian` → `Sujono Pratama`, kemudian dikembalikan ke `Rian`) dan `2` (`Dewi Lestari` → `Dewi Lestari Putri`)
- Nama sebelum UPDATE (uji HTTP ID 1): `Rian`
- Nama setelah UPDATE (uji HTTP ID 1): `Sujono Pratama`

**Hasil pengujian:**
- Proses UPDATE: Berhasil
- Pesan keberhasilan: Ditampilkan (`Perubahan data berhasil disimpan.`)
- Data terbaru pada READ: Ditampilkan
- Kesesuaian data hasil READ: Sesuai

**Catatan hasil pengujian:**  
Setelah `POST` `UPDATE` berhasil, aplikasi mengarahkan kembali (`302`) ke `index.php#contact`, menampilkan flash message `Perubahan data berhasil disimpan.`, dan daftar `Data Kontak dari Basis Data` (`READ`) langsung menampilkan nilai terbaru (nama, email, dan pesan) untuk record yang diperbarui. Fitur `CREATE` (`aksi=tambah`) juga diuji dan berhasil menambahkan record baru (`Dewi Lestari`).

**Status:** Berhasil

**Catatan kendala:**  
Tidak ada.
