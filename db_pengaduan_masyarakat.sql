-- phpMyAdmin SQL Dump
-- version 6.0.0-dev+20260914.9e4dc5b5f4
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 13, 2026 at 01:39 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pengaduan_masyarakat`
--

-- --------------------------------------------------------

--
-- Table structure for table `kategori_pengaduan`
--
CREATE TABLE `kategori_pengaduan` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori_pengaduan`
--

INSERT INTO `kategori_pengaduan` (`id`, `nama_kategori`, `deskripsi`, `is_active`) VALUES
(1, 'Kebersihan', 'Pengaduan kebersihan lingkungan', 1),
(2, 'Infrastruktur', 'Pengaduan jalan dan infrastruktur', 1),
(3, 'Fasilitas Umum', 'Pengaduan fasilitas umum', 1),
(4, 'Keamanan', 'Pengaduan keamanan lingkungan', 1),
(5, 'Ketertiban', 'Pengaduan ketertiban masyarakat', 1);

-- --------------------------------------------------------

--
-- Table structure for table `pengaduan`
--
CREATE TABLE `pengaduan` (
  `id` bigint UNSIGNED NOT NULL,
  `kode_pengaduan` varchar(30) NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `kategori_id` bigint UNSIGNED NOT NULL,
  `judul` varchar(150) NOT NULL,
  `deskripsi` text NOT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `status` enum('menunggu','diproses','selesai') NOT NULL DEFAULT 'menunggu',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengaduan`
--

INSERT INTO `pengaduan` (`id`, `kode_pengaduan`, `user_id`, `kategori_id`, `judul`, `deskripsi`, `lokasi`, `foto`, `status`, `created_at`, `updated_at`) VALUES
(1, 'WC-20261208-74ECAAEE', 1, 1, 'Sampah Menumpuk di Lingkungan RT 02', 'Terjadi penumpukan sampah di pinggir jalan lingkungan RT 02/RW 05. Kondisi tersebut sudah berlangsung selama beberapa hari dan menimbulkan bau tidak sedap sehingga mengganggu kenyamanan warga sekitar.', 'Jalan Melati, RT 02/RW 05', NULL, 'selesai', '2026-12-08 13:56:14', '2026-12-09 05:05:52'),
(2, 'WC-20261210-81EA8CED', 1, 3, 'Lampu Penerangan Jalan Mati', 'Pengujian sistem WargaCare. Simulasi laporan mengenai lampu penerangan jalan yang tidak menyala di lingkungan RT 002/RW 005. Kondisi tersebut apabila terjadi secara nyata dapat mengurangi kenyamanan dan keamanan warga saat beraktivitas pada malam hari. Laporan ini dibuat khusus untuk menguji fitur pengaduan dan bukan merupakan laporan kejadian nyata', 'Jalan Melati, RT 002/RW 005.', 'uploads/pengaduan/laporan_fe30941a61eb7a11c2aaaa01.jpg', 'selesai', '2026-12-10 02:15:46', '2026-12-10 04:49:03');

-- --------------------------------------------------------

--
-- Table structure for table `tanggapan`
--
CREATE TABLE `tanggapan` (
  `id` bigint UNSIGNED NOT NULL,
  `pengaduan_id` bigint UNSIGNED NOT NULL,
  `admin_id` bigint UNSIGNED NOT NULL,
  `isi_tanggapan` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tanggapan`
--

INSERT INTO `tanggapan` (`id`, `pengaduan_id`, `admin_id`, `isi_tanggapan`, `created_at`) VALUES
(1, 1, 2, 'Terima kasih telah menyampaikan pengaduan terkait penumpukan sampah di lingkungan RT 02/RW 05. Laporan Anda telah kami terima dan saat ini sedang dalam proses penanganan. Pengurus RT/RW akan melakukan koordinasi untuk menindaklanjuti permasalahan tersebut agar kebersihan dan kenyamanan lingkungan warga tetap terjaga. Kami akan memberikan informasi lebih lanjut mengenai perkembangan penanganan laporan ini.', '2026-12-09 03:43:08'),
(2, 2, 2, 'Terima kasih telah menyampaikan laporan mengenai lampu penerangan jalan yang tidak menyala di Jalan Melati, RT 002/RW 005. Laporan Anda telah kami terima dan akan diteruskan kepada pihak terkait untuk dilakukan pemeriksaan serta tindak lanjut. Kami akan memberikan informasi perkembangan penanganan melalui WargaCare.', '2026-12-10 04:46:31');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--
CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('masyarakat','admin') NOT NULL DEFAULT 'masyarakat',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `no_hp`, `alamat`, `password_hash`, `role`, `created_at`) VALUES
(1, 'Andi Saputra', 'andi.warga@example.com', '081234567890', 'Jl. Melati No. 10, RT 002/RW 005', '$2y$10$07eW0r.pjGTBW9Clp/4Bc.rOJpicDvjczXg28qSB.yO0zvzLn/d2S', 'masyarakat', '2026-12-08 13:43:20'),
(2, 'Administrator WargaCare', 'admin.wargacare@example.com', '', '', '$2y$10$ruKoVeUh3s8NyOkYPL55WOTtMVfOlCcClOwmnEb/YB/QBrbMViNvu', 'admin', '2026-12-08 14:06:53');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `kategori_pengaduan`
--
ALTER TABLE `kategori_pengaduan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama_kategori` (`nama_kategori`);

--
-- Indexes for table `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_pengaduan` (`kode_pengaduan`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `kategori_id` (`kategori_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `tanggapan`
--
ALTER TABLE `tanggapan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengaduan_id` (`pengaduan_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kategori_pengaduan`
--
ALTER TABLE `kategori_pengaduan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pengaduan`
--
ALTER TABLE `pengaduan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tanggapan`
--
ALTER TABLE `tanggapan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD CONSTRAINT `pengaduan_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `pengaduan_ibfk_2` FOREIGN KEY (`kategori_id`) REFERENCES `kategori_pengaduan` (`id`);

--
-- Constraints for table `tanggapan`
--
ALTER TABLE `tanggapan`
  ADD CONSTRAINT `tanggapan_ibfk_1` FOREIGN KEY (`pengaduan_id`) REFERENCES `pengaduan` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tanggapan_ibfk_2` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
