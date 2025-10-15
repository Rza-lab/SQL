-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 15, 2025 at 08:07 AM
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
-- Database: `tabungan`
--

-- --------------------------------------------------------

--
-- Table structure for table `pemasukan`
--

CREATE TABLE `pemasukan` (
  `id_pemasuk` char(11) NOT NULL,
  `Tanggal_Waktu` datetime NOT NULL,
  `No_Rekening` varchar(15) NOT NULL,
  `Saldo_Masuk` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pemasukan`
--

INSERT INTO `pemasukan` (`id_pemasuk`, `Tanggal_Waktu`, `No_Rekening`, `Saldo_Masuk`) VALUES
('1', '2024-07-01 11:38:13', '001-01-0001', 1000000),
('2', '2024-07-08 11:36:13', '001-01-0003', 500000),
('3', '2024-07-17 11:37:45', '001-01-0002', 15000),
('4', '2024-08-21 06:37:45', '001-01-0004', 1000000),
('5', '2024-08-22 06:40:42', '001-01-0006', 50000),
('6', '2024-08-22 06:40:42', '001-01-0003', 250000),
('7', '2024-08-22 06:41:18', '001-01-0005', 300000),
('8', '2025-10-14 06:41:16', '001-01-0004', 400000);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pemasukan`
--
ALTER TABLE `pemasukan`
  ADD PRIMARY KEY (`id_pemasuk`),
  ADD KEY `No_Rekening` (`No_Rekening`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pemasukan`
--
ALTER TABLE `pemasukan`
  ADD CONSTRAINT `pemasukan_ibfk_1` FOREIGN KEY (`No_Rekening`) REFERENCES `nasabah` (`No_rekening`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
