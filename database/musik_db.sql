-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 23, 2025 at 09:41 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `musik_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `instruktur`
--

CREATE TABLE `instruktur` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kelas` enum('Vocal','Gitar Elektrik','Drum','Keyboard') NOT NULL,
  `harga_kelas` decimal(10,2) NOT NULL,
  `rating` decimal(3,2) DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `instruktur`
--

INSERT INTO `instruktur` (`id`, `nama`, `kelas`, `harga_kelas`, `rating`, `created_at`) VALUES
(3, 'Nadia Syifa', 'Vocal', 380000.00, 4.25, '2025-04-28 14:06:13'),
(4, 'Rio Mahendra', 'Vocal', 380000.00, 5.00, '2025-04-28 14:06:24'),
(5, 'Andi Pratama', 'Gitar Elektrik', 340000.00, 5.00, '2025-04-28 14:06:34'),
(6, 'Bayu Aditya', 'Drum', 400000.00, 5.00, '2025-04-28 14:06:47'),
(8, 'Sinta Lestari', 'Keyboard', 360000.00, 5.00, '2025-04-28 15:04:53');

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `instruktur_id` int(11) NOT NULL,
  `hari` enum('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu') NOT NULL,
  `jam` time NOT NULL CHECK (`jam` >= '11:00:00' and `jam` <= '17:00:00'),
  `status` enum('pending','disetujui','ditolak','dihapus') DEFAULT 'pending',
  `pesan_penolakan` text DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rating_instruktur`
--

CREATE TABLE `rating_instruktur` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `instruktur_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` between 1 and 5),
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `pendidikan` varchar(100) DEFAULT NULL,
  `nomor_hp` varchar(15) DEFAULT NULL,
  `role` enum('user','admin') NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `password`, `email`, `nama_lengkap`, `pendidikan`, `nomor_hp`, `role`, `created_at`) VALUES
(1, 'admin', '$2y$10$e3Ekfl5Yt0QWeCe2CocIZOs3zsV2FkTX88/nZLIux.4KT6P56qXcS', 'admin@gmail.com', NULL, NULL, NULL, 'admin', '2025-04-23 14:39:47'),
(2, 'CioLeo', '$2y$10$IOOrP8Maf2LB/cI4xFJVb.AYQ8D/Lfe/mqy5FQ2SXyZ0VcGvA.jmq', 'cio@gmail.com', 'Cio Putra Oyen', 'S1', '0826516231', 'user', '2025-04-23 14:46:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `instruktur`
--
ALTER TABLE `instruktur`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `instruktur_id` (`instruktur_id`);

--
-- Indexes for table `rating_instruktur`
--
ALTER TABLE `rating_instruktur`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `instruktur_id` (`instruktur_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `nama` (`nama`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `instruktur`
--
ALTER TABLE `instruktur`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `rating_instruktur`
--
ALTER TABLE `rating_instruktur`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `kelas`
--
ALTER TABLE `kelas`
  ADD CONSTRAINT `kelas_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `kelas_ibfk_2` FOREIGN KEY (`instruktur_id`) REFERENCES `instruktur` (`id`);

--
-- Constraints for table `rating_instruktur`
--
ALTER TABLE `rating_instruktur`
  ADD CONSTRAINT `rating_instruktur_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `rating_instruktur_ibfk_2` FOREIGN KEY (`instruktur_id`) REFERENCES `instruktur` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
