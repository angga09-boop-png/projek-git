-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 24, 2025 at 09:03 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_thalasemia`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_admin`
--

CREATE TABLE `tb_admin` (
  `id_admin` int NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `level` enum('superadmin','admin','operator') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_admin`
--

INSERT INTO `tb_admin` (`id_admin`, `nama`, `username`, `password`, `level`) VALUES
(1, 'Nuha', 'superpower', 'superpower', 'superadmin'),
(2, 'Ulin', 'Ulin', 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `tb_blaspesan`
--

CREATE TABLE `tb_blaspesan` (
  `id_kirim` int DEFAULT NULL,
  `jenis_pesan` varchar(160) DEFAULT NULL,
  `kirim_ke` varchar(100) DEFAULT NULL,
  `trigger_waktu` datetime DEFAULT NULL,
  `nomor_hp_alternatif` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_operator`
--

CREATE TABLE `tb_operator` (
  `id_operator` int NOT NULL,
  `id_admin` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `pendonor_masuk` int NOT NULL,
  `jadwal_screening` date NOT NULL,
  `hasil_screening` text NOT NULL,
  `pasien_tujuan` int NOT NULL,
  `tanggal_donor` date NOT NULL,
  `tanggal_transfusi` date NOT NULL,
  `kendala` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_pasien`
--

CREATE TABLE `tb_pasien` (
  `id_pasien` int NOT NULL,
  `nama_pasien` varchar(100) NOT NULL,
  `alamat` text NOT NULL,
  `umur` int NOT NULL,
  `golongan_darah` char(2) NOT NULL,
  `kebutuhan_transfusi` varchar(50) NOT NULL,
  `jadwal_transfusi_terdekat` date NOT NULL,
  `kondisi` text NOT NULL,
  `no_hp` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_pendonor`
--

CREATE TABLE `tb_pendonor` (
  `id_pendonor` int NOT NULL,
  `nama_pendonor` varchar(100) NOT NULL,
  `alamat` text NOT NULL,
  `umur` int NOT NULL,
  `golongan_darah` char(2) NOT NULL,
  `berat_badan` decimal(5,2) NOT NULL,
  `tanggal_terakhir_donor` date NOT NULL,
  `kesediaan_dicarikan_pasien` enum('Yes','No') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `no_hp` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_pendonor`
--

INSERT INTO `tb_pendonor` (`id_pendonor`, `nama_pendonor`, `alamat`, `umur`, `golongan_darah`, `berat_badan`, `tanggal_terakhir_donor`, `kesediaan_dicarikan_pasien`, `no_hp`) VALUES
(1, 'Reihan', 'Jl Sayung Demak', 18, 'O', 45.00, '2025-11-12', 'Yes', '081111111111'),
(2, 'Nouval', 'Jl Loireng', 19, 'AB', 55.00, '2025-11-18', 'No', '0811111111232323'),
(3, 's', 'Sana', 77, 'AB', 77.00, '2025-11-04', 'Yes', '123'),
(5, 's', 'Sana', 77, 'AB', 77.00, '2025-11-04', 'No', '123'),
(6, 'Bayu', 'Mranggen', 99, 'B', 66.00, '2025-11-05', 'Yes', '123');

-- --------------------------------------------------------

--
-- Table structure for table `tb_reward`
--

CREATE TABLE `tb_reward` (
  `id_reward` int NOT NULL,
  `id_pendonor` int NOT NULL,
  `point_reward` int NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_rewardd`
--

CREATE TABLE `tb_rewardd` (
  `id_reward` int NOT NULL,
  `id_pendonor` int NOT NULL,
  `point_reward` int NOT NULL,
  `tanggal` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `tb_operator`
--
ALTER TABLE `tb_operator`
  ADD PRIMARY KEY (`id_operator`),
  ADD KEY `id_admin` (`id_admin`),
  ADD KEY `pendonor_masuk` (`pendonor_masuk`),
  ADD KEY `pasien_tujuan` (`pasien_tujuan`);

--
-- Indexes for table `tb_pasien`
--
ALTER TABLE `tb_pasien`
  ADD PRIMARY KEY (`id_pasien`);

--
-- Indexes for table `tb_pendonor`
--
ALTER TABLE `tb_pendonor`
  ADD PRIMARY KEY (`id_pendonor`);

--
-- Indexes for table `tb_reward`
--
ALTER TABLE `tb_reward`
  ADD PRIMARY KEY (`id_reward`),
  ADD KEY `id_pendonor` (`id_pendonor`);

--
-- Indexes for table `tb_rewardd`
--
ALTER TABLE `tb_rewardd`
  ADD PRIMARY KEY (`id_reward`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `id_admin` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tb_operator`
--
ALTER TABLE `tb_operator`
  MODIFY `id_operator` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tb_pasien`
--
ALTER TABLE `tb_pasien`
  MODIFY `id_pasien` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tb_pendonor`
--
ALTER TABLE `tb_pendonor`
  MODIFY `id_pendonor` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tb_reward`
--
ALTER TABLE `tb_reward`
  MODIFY `id_reward` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tb_rewardd`
--
ALTER TABLE `tb_rewardd`
  MODIFY `id_reward` int NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tb_operator`
--
ALTER TABLE `tb_operator`
  ADD CONSTRAINT `tb_operator_ibfk_1` FOREIGN KEY (`id_admin`) REFERENCES `tb_admin` (`id_admin`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tb_operator_ibfk_2` FOREIGN KEY (`pendonor_masuk`) REFERENCES `tb_pendonor` (`id_pendonor`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tb_operator_ibfk_3` FOREIGN KEY (`pasien_tujuan`) REFERENCES `tb_pasien` (`id_pasien`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tb_reward`
--
ALTER TABLE `tb_reward`
  ADD CONSTRAINT `tb_reward_ibfk_1` FOREIGN KEY (`id_pendonor`) REFERENCES `tb_pendonor` (`id_pendonor`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
