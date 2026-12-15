CREATE DATABASE IF NOT EXISTS db_pertemuan11
  CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE db_pertemuan11;

CREATE TABLE IF NOT EXISTS tbl_kontak_2622500045 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL,
  semester INT NOT NULL,
  tanggal DATE NOT NULL,
  jenis_pesan VARCHAR(20) NOT NULL,
  minat VARCHAR(100) DEFAULT NULL,
  prodi VARCHAR(5) NOT NULL,
  pesan TEXT NOT NULL
);

INSERT INTO `tbl_kontak_2622500045` (`nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES
('Yohanes Setiawan Japriadi', 'ysetiawanj@atmaluhur.ac.id', 2, '2026-11-15', 'saran', 'HTML, CSS', 'TI', 'rajin-rajin lah belajar, jangan sampai menyesal kemudian atau ngeribetin dosen'),
('Andi', 'andi@example.com', 2, '2026-11-15', 'pertanyaan', 'HTML, CSS', 'TI', 'Saya ingin belajar pemrograman web.'),
('Citra Kirana', 'citra@cit.com', 2, '2026-11-15', 'saran', 'HTML, CSS', 'TI', 'Hore saya bersinar cerah'),
('Sujono', 'sujono@atmaluhur.ac.id', 3, '2026-11-24', 'pertanyaan', 'HTML, CSS', 'SI', 'Lanjutkan proses yang diperlukan agar semangat');