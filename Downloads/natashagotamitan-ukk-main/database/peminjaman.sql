-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 26, 2026 at 06:43 AM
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
-- Database: `peminjaman`
--

-- --------------------------------------------------------

--
-- Table structure for table `alat`
--

CREATE TABLE `alat` (
  `id_alat` int(11) NOT NULL,
  `kode_alat` varchar(50) NOT NULL,
  `nama_alat` varchar(100) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `stok` int(50) DEFAULT NULL,
  `id_kategori` int(11) NOT NULL,
  `kapasitas` varchar(50) DEFAULT NULL,
  `kondisi` enum('Baik','Rusak','Maintenance') DEFAULT 'Baik',
  `status` enum('tersedia','dipinjam') DEFAULT 'tersedia',
  `lokasi` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `alat`
--

INSERT INTO `alat` (`id_alat`, `kode_alat`, `nama_alat`, `foto`, `stok`, `id_kategori`, `kapasitas`, `kondisi`, `status`, `lokasi`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'PB5001', 'Mini Robot', '1772035447_6e4d0edae6e43bac2be4.jpg', 5, 1, '5000 mAh', 'Baik', 'tersedia', 'Rak 1', '2026-02-24 20:44:12', '2026-02-26 05:09:31', NULL),
(2, 'PB10001', 'Havit', '1772035483_a25ad3efae71a04e4088.webp', 15, 2, '10000 mAh', 'Baik', 'tersedia', 'Rak 2', '2026-02-25 03:44:39', '2026-02-26 05:09:31', NULL),
(3, 'PB20001', 'Iniu', '1772035566_5036d9d4eed3748adb13.jpg', 17, 3, '20000 mAh', 'Baik', 'tersedia', 'Rak 3', '2026-02-25 03:44:39', '2026-02-26 05:09:31', NULL),
(4, 'PB10002', 'Baseus Airpow', '1772035602_78b2bb4ad35849459221.png', 3, 2, '10000 mAh', 'Rusak', 'tersedia', 'Rak 4', '2026-02-25 03:44:39', '2026-02-26 05:09:31', NULL),
(5, 'PB5002', 'Vivian', '1772035655_a8658b8cffc617dd891c.avif', 15, 1, '5000 mAh', 'Baik', 'dipinjam', 'Rak 1', '2026-02-25 03:44:39', '2026-02-25 22:33:57', NULL),
(6, 'PB0004', 'Vention Wireless', '1772035402_49139aa0c19b71129c38.jpg', 12, 2, '10000 mAh', 'Baik', 'tersedia', 'Rak 1', '2026-02-25 09:03:22', '2026-02-26 05:09:31', NULL),
(7, 'PB0009', 'Click Wireless', '1772035765_49d66fe00d3ed333ce54.webp', 1, 3, '20000 mAh', 'Baik', 'tersedia', 'Rak 3', '2026-02-25 09:09:25', '2026-02-26 05:09:31', NULL),
(8, 'PB10007', 'Xundd Metal Wireless', '1772035813_01d9213d84ea1de9d15a.webp', 7, 2, '10000 mAh', 'Baik', 'tersedia', 'Rak 4', '2026-02-25 09:10:13', '2026-02-26 05:09:31', NULL),
(9, 'PB5005', 'Lifelong', '1772035869_230dce6ec1b0eae5064a.jpg', 10, 1, '5000 mAh', 'Baik', 'tersedia', 'Rak 2', '2026-02-25 09:11:09', '2026-02-25 22:22:08', NULL),
(10, 'PB20008', 'Xiaomi 33W', '1772035924_f8a2d42ecb60c95b5cb1.webp', 4, 2, '10000 mAh', 'Baik', 'tersedia', 'Rak 1', '2026-02-25 09:12:04', '2026-02-26 05:09:31', NULL),
(11, 'PB9003', 'Acmic Digimax', '1772072722_cb68b63c0962e35fd9ce.webp', 17, 2, '10000mAh', 'Baik', 'dipinjam', 'Rak 4', '2026-02-25 19:25:22', '2026-02-26 05:09:31', NULL),
(31, 'PB000000001', 'Vivian 2', NULL, 16, 3, '10000 mAh', 'Maintenance', 'dipinjam', 'Rak 3', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(32, 'PB000000002', 'Mini Robot 3', NULL, 8, 2, '20000 mAh', 'Rusak', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(33, 'PB000000003', 'Iniu 3', NULL, 10, 1, '5000 mAh', 'Rusak', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(34, 'PB000000004', 'Baseus 3', NULL, 7, 3, '5000 mAh', 'Baik', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(35, 'PB000000005', 'Vivian 2', NULL, 5, 1, '20000 mAh', 'Maintenance', 'tersedia', 'Rak 3', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(36, 'PB000000006', 'Mini Robot 3', NULL, 2, 3, '20000 mAh', 'Rusak', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(37, 'PB000000007', 'Iniu 3', NULL, 15, 2, '5000 mAh', 'Rusak', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(38, 'PB000000008', 'Baseus 3', NULL, 10, 1, '10000 mAh', 'Baik', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(39, 'PB000000009', 'Vivian 2', NULL, 3, 1, '20000 mAh', 'Maintenance', 'dipinjam', 'Rak 3', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(40, 'PB000000010', 'Mini Robot 3', NULL, 6, 3, '20000 mAh', 'Rusak', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(41, 'PB000000011', 'Iniu 3', NULL, 19, 2, '5000 mAh', 'Rusak', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(42, 'PB000000012', 'Baseus 3', NULL, 17, 1, '10000 mAh', 'Baik', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(43, 'PB000000013', 'Vivian 2', NULL, 6, 2, '20000 mAh', 'Maintenance', 'tersedia', 'Rak 3', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(44, 'PB000000014', 'Mini Robot 3', NULL, 1, 1, '5000 mAh', 'Maintenance', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(45, 'PB000000015', 'Iniu 3', NULL, 3, 3, '5000 mAh', 'Rusak', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(46, 'PB000000016', 'Baseus 3', NULL, 15, 2, '10000 mAh', 'Baik', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(47, 'PB000000017', 'Vivian 2', NULL, 5, 2, '20000 mAh', 'Maintenance', 'dipinjam', 'Rak 3', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(48, 'PB000000018', 'Mini Robot 3', NULL, 18, 1, '5000 mAh', 'Maintenance', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(49, 'PB000000019', 'Iniu 3', NULL, 16, 3, '5000 mAh', 'Rusak', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(50, 'PB000000020', 'Baseus 3', NULL, 3, 2, '10000 mAh', 'Baik', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(51, 'PB000000021', 'Vivian 2', NULL, 8, 3, '20000 mAh', 'Maintenance', 'tersedia', 'Rak 3', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(52, 'PB000000022', 'Mini Robot 3', NULL, 11, 2, '5000 mAh', 'Maintenance', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(53, 'PB000000023', 'Iniu 3', NULL, 12, 1, '10000 mAh', 'Rusak', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(54, 'PB000000024', 'Baseus 3', NULL, 5, 3, '10000 mAh', 'Baik', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(55, 'PB000000025', 'Vivian 2', NULL, 10, 3, '20000 mAh', 'Maintenance', 'dipinjam', 'Rak 3', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(56, 'PB000000026', 'Mini Robot 3', NULL, 12, 2, '5000 mAh', 'Maintenance', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(57, 'PB000000027', 'Iniu 3', NULL, 11, 1, '10000 mAh', 'Rusak', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(58, 'PB000000028', 'Baseus 3', NULL, 20, 3, '10000 mAh', 'Baik', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(59, 'PB000000029', 'Vivian 2', NULL, 3, 1, '5000 mAh', 'Baik', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(60, 'PB000000030', 'Mini Robot 3', NULL, 17, 3, '5000 mAh', 'Maintenance', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(61, 'PB000000031', 'Iniu 3', NULL, 15, 2, '10000 mAh', 'Rusak', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(62, 'PB000000032', 'Baseus 3', NULL, 3, 1, '20000 mAh', 'Baik', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(63, 'PB000000033', 'Vivian 2', NULL, 11, 1, '5000 mAh', 'Baik', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(64, 'PB000000034', 'Mini Robot 3', NULL, 6, 3, '5000 mAh', 'Maintenance', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(65, 'PB000000035', 'Iniu 3', NULL, 17, 2, '10000 mAh', 'Rusak', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(66, 'PB000000036', 'Baseus 3', NULL, 5, 1, '20000 mAh', 'Baik', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(67, 'PB000000037', 'Vivian 2', NULL, 15, 2, '5000 mAh', 'Baik', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(68, 'PB000000038', 'Mini Robot 3', NULL, 17, 1, '10000 mAh', 'Maintenance', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(69, 'PB000000039', 'Iniu 3', NULL, 1, 3, '10000 mAh', 'Rusak', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(70, 'PB000000040', 'Baseus 3', NULL, 13, 2, '20000 mAh', 'Baik', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(71, 'PB000000041', 'Vivian 2', NULL, 20, 2, '5000 mAh', 'Baik', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(72, 'PB000000042', 'Mini Robot 3', NULL, 3, 1, '10000 mAh', 'Maintenance', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(73, 'PB000000043', 'Iniu 3', NULL, 14, 3, '10000 mAh', 'Rusak', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(74, 'PB000000044', 'Baseus 3', NULL, 2, 2, '20000 mAh', 'Baik', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(75, 'PB000000045', 'Vivian 2', NULL, 4, 3, '5000 mAh', 'Baik', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(76, 'PB000000046', 'Mini Robot 3', NULL, 16, 2, '10000 mAh', 'Maintenance', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(77, 'PB000000047', 'Iniu 3', NULL, 6, 1, '20000 mAh', 'Rusak', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(78, 'PB000000048', 'Baseus 3', NULL, 3, 3, '20000 mAh', 'Baik', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(79, 'PB000000049', 'Vivian 2', NULL, 15, 3, '5000 mAh', 'Baik', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(80, 'PB000000050', 'Mini Robot 3', NULL, 6, 2, '10000 mAh', 'Maintenance', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(81, 'PB000000051', 'Iniu 3', NULL, 6, 1, '20000 mAh', 'Rusak', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(82, 'PB000000052', 'Baseus 3', NULL, 11, 3, '20000 mAh', 'Baik', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(83, 'PB000000053', 'Vivian 2', NULL, 16, 1, '10000 mAh', 'Baik', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(84, 'PB000000054', 'Mini Robot 3', NULL, 5, 3, '10000 mAh', 'Maintenance', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(85, 'PB000000055', 'Iniu 3', NULL, 19, 2, '20000 mAh', 'Rusak', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(86, 'PB000000056', 'Baseus 3', NULL, 17, 1, '5000 mAh', 'Rusak', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(87, 'PB000000057', 'Vivian 2', NULL, 10, 1, '10000 mAh', 'Baik', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(88, 'PB000000058', 'Mini Robot 3', NULL, 18, 3, '10000 mAh', 'Maintenance', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(89, 'PB000000059', 'Iniu 3', NULL, 1, 2, '20000 mAh', 'Rusak', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(90, 'PB000000060', 'Baseus 3', NULL, 10, 1, '5000 mAh', 'Rusak', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(91, 'PB000000061', 'Vivian 2', NULL, 7, 2, '10000 mAh', 'Baik', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(92, 'PB000000062', 'Mini Robot 3', NULL, 5, 1, '20000 mAh', 'Maintenance', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(93, 'PB000000063', 'Iniu 3', NULL, 4, 3, '20000 mAh', 'Rusak', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(94, 'PB000000064', 'Baseus 3', NULL, 5, 2, '5000 mAh', 'Rusak', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(95, 'PB000000065', 'Vivian 2', NULL, 13, 2, '10000 mAh', 'Baik', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(96, 'PB000000066', 'Mini Robot 3', NULL, 9, 1, '20000 mAh', 'Maintenance', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(97, 'PB000000067', 'Iniu 3', NULL, 5, 3, '20000 mAh', 'Rusak', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(98, 'PB000000068', 'Baseus 3', NULL, 18, 2, '5000 mAh', 'Rusak', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(99, 'PB000000069', 'Vivian 2', NULL, 16, 3, '10000 mAh', 'Baik', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(100, 'PB000000070', 'Mini Robot 3', NULL, 4, 2, '20000 mAh', 'Maintenance', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(101, 'PB000000071', 'Iniu 3', NULL, 10, 1, '5000 mAh', 'Maintenance', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(102, 'PB000000072', 'Baseus 3', NULL, 20, 3, '5000 mAh', 'Rusak', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(103, 'PB000000073', 'Vivian 2', NULL, 8, 3, '10000 mAh', 'Baik', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(104, 'PB000000074', 'Mini Robot 3', NULL, 19, 2, '20000 mAh', 'Maintenance', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(105, 'PB000000075', 'Iniu 3', NULL, 9, 1, '5000 mAh', 'Maintenance', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(106, 'PB000000076', 'Baseus 3', NULL, 9, 3, '5000 mAh', 'Rusak', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(107, 'PB000000077', 'Vivian 2', NULL, 19, 1, '20000 mAh', 'Baik', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(108, 'PB000000078', 'Mini Robot 3', NULL, 6, 3, '20000 mAh', 'Maintenance', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(109, 'PB000000079', 'Iniu 3', NULL, 14, 2, '5000 mAh', 'Maintenance', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(110, 'PB000000080', 'Baseus 3', NULL, 11, 1, '10000 mAh', 'Rusak', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(111, 'PB000000081', 'Vivian 2', NULL, 14, 1, '20000 mAh', 'Baik', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(112, 'PB000000082', 'Mini Robot 3', NULL, 17, 3, '20000 mAh', 'Maintenance', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(113, 'PB000000083', 'Iniu 3', NULL, 1, 2, '5000 mAh', 'Maintenance', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(114, 'PB000000084', 'Baseus 3', NULL, 15, 1, '10000 mAh', 'Rusak', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(115, 'PB000000085', 'Vivian 2', NULL, 9, 2, '20000 mAh', 'Baik', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(116, 'PB000000086', 'Havit 3', NULL, 20, 1, '5000 mAh', 'Baik', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(117, 'PB000000087', 'Iniu 3', NULL, 11, 3, '5000 mAh', 'Maintenance', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(118, 'PB000000088', 'Baseus 3', NULL, 18, 2, '10000 mAh', 'Rusak', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(119, 'PB000000089', 'Vivian 2', NULL, 13, 2, '20000 mAh', 'Baik', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(120, 'PB000000090', 'Havit 3', NULL, 13, 1, '5000 mAh', 'Baik', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(121, 'PB000000091', 'Iniu 3', NULL, 6, 3, '5000 mAh', 'Maintenance', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(122, 'PB000000092', 'Baseus 3', NULL, 10, 2, '10000 mAh', 'Rusak', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(123, 'PB000000093', 'Vivian 2', NULL, 11, 3, '20000 mAh', 'Baik', 'tersedia', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(124, 'PB000000094', 'Havit 3', NULL, 5, 2, '5000 mAh', 'Baik', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(125, 'PB000000095', 'Iniu 3', NULL, 13, 1, '10000 mAh', 'Maintenance', 'tersedia', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(126, 'PB000000096', 'Baseus 3', NULL, 8, 3, '10000 mAh', 'Rusak', 'tersedia', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(127, 'PB000000097', 'Vivian 2', NULL, 20, 3, '20000 mAh', 'Baik', 'dipinjam', 'Rak 4', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(128, 'PB000000098', 'Havit 3', NULL, 15, 2, '5000 mAh', 'Baik', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(129, 'PB000000099', 'Iniu 3', NULL, 16, 1, '10000 mAh', 'Maintenance', 'dipinjam', 'Rak 1', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL),
(130, 'PB000000100', 'Baseus 3', NULL, 14, 3, '10000 mAh', 'Rusak', 'dipinjam', 'Rak 2', '2026-02-26 04:41:01', '2026-02-26 05:09:31', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `detail_peminjaman`
--

CREATE TABLE `detail_peminjaman` (
  `id_detail` int(11) NOT NULL,
  `id_peminjaman` int(11) NOT NULL,
  `id_alat` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `kondisi_saat_pinjam` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_peminjaman`
--

INSERT INTO `detail_peminjaman` (`id_detail`, `id_peminjaman`, `id_alat`, `jumlah`, `kondisi_saat_pinjam`, `created_at`) VALUES
(6, 11, 1, 0, 'Baik', '2026-02-26 00:07:58'),
(7, 12, 11, 0, 'Baik', '2026-02-26 09:28:25'),
(8, 13, 5, 0, 'Baik', '2026-02-26 11:50:26'),
(9, 14, 9, 3, 'Baik', '2026-02-26 12:22:08'),
(10, 15, 5, 5, 'Baik', '2026-02-26 12:33:12');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`, `deskripsi`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Powerbank 5000 mAh', 'bagus', '2026-02-25 03:42:55', '2026-02-24 20:59:14', NULL),
(2, 'Powerbank 10000 mAh', 'laku keras', '2026-02-25 03:42:55', '2026-02-24 20:59:27', NULL),
(3, 'Powerbank 20000 mAh', 'bgs', '2026-02-25 03:42:55', '2026-02-24 20:59:38', NULL),
(4, 'Charger', 'type c dan lightning', '2026-02-24 21:00:07', '2026-02-24 21:00:07', NULL),
(5, 'Kabel USB', 'bgs', '2026-02-24 21:00:25', '2026-02-24 21:00:25', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `log_aktivitas`
--

CREATE TABLE `log_aktivitas` (
  `id_log` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `aktivitas` varchar(100) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `log_aktivitas`
--

INSERT INTO `log_aktivitas` (`id_log`, `id_user`, `aktivitas`, `keterangan`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-24 23:25:51'),
(2, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-24 23:27:41'),
(3, 2, 'Berhasil Login', 'Email: adm@1, Role: Admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-24 23:50:46'),
(4, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-24 23:50:46'),
(5, 2, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:03:36'),
(6, 2, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:05:53'),
(7, 2, 'Mengunjungi detail pengembalian', 'ID Pengembalian: 1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:05:56'),
(8, 2, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:14:16'),
(9, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:14:41'),
(10, 2, 'Berhasil Login', 'Email: adm@1, Role: Admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:15:48'),
(11, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:15:48'),
(12, 2, 'Mengunjungi halaman daftar user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:15:53'),
(13, 2, 'Mengunjungi halaman tambah user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:15:55'),
(14, 2, 'Menambahkan user baru', 'ID User: 14, Email: ria@sw', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:16:32'),
(15, 2, 'Mengunjungi halaman daftar user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:16:32'),
(16, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:16:35'),
(17, 2, 'Berhasil Login', 'Email: adm@1, Role: Admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:18:43'),
(18, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:18:43'),
(19, 2, 'Mengunjungi halaman daftar user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:18:45'),
(20, 2, 'Mengunjungi halaman tambah user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:19:00'),
(21, 2, 'Menambahkan user baru', 'ID User: 15, Email: ria@sw', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:19:34'),
(22, 2, 'Mengunjungi halaman daftar user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:19:34'),
(23, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:19:38'),
(24, NULL, 'Gagal Login', 'Akun belum aktif: ria@sw', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:19:56'),
(25, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:23:08'),
(26, 2, 'Mengunjungi halaman daftar user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:23:10'),
(27, 2, 'Mengunjungi halaman tambah user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:24:44'),
(28, 2, 'Menambahkan user baru', 'ID User: 16, Email: ria@sw', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:24:58'),
(29, 2, 'Mengunjungi halaman daftar user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:24:59'),
(30, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:25:12'),
(31, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:26:17'),
(32, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:26:18'),
(33, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 00:27:53'),
(34, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 08:18:22'),
(35, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 08:18:29'),
(36, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 08:53:42'),
(37, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 08:53:53'),
(38, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 08:53:57'),
(39, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:01:48'),
(40, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:01:50'),
(41, 2, 'Menambahkan Alat', 'Data: {\"kode_alat\":\"PB0004\",\"nama_alat\":\"Vention Wireless\",\"id_kategori\":\"1\",\"kapasitas\":\"10000 mAh\",\"kondisi\":\"Baik\",\"status\":\"Tersedia\",\"lokasi\":\"Rak 1\",\"foto\":\"1772035402_49139aa0c19b71129c38.jpg\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:03:22'),
(42, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:03:22'),
(43, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:03:55'),
(44, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:03:57'),
(45, 2, 'Memperbarui Alat', 'ID: 1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:04:07'),
(46, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:04:07'),
(47, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:04:28'),
(48, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:04:29'),
(49, 2, 'Memperbarui Alat', 'ID: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:04:43'),
(50, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:04:43'),
(51, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 3', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:05:57'),
(52, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 3', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:05:58'),
(53, 2, 'Memperbarui Alat', 'ID: 3', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:06:06'),
(54, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:06:06'),
(55, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 4', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:06:27'),
(56, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 4', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:06:29'),
(57, 2, 'Memperbarui Alat', 'ID: 4', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:06:43'),
(58, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:06:43'),
(59, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 5', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:07:23'),
(60, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 5', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:07:24'),
(61, 2, 'Memperbarui Alat', 'ID: 5', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:07:35'),
(62, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:07:36'),
(63, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:07:45'),
(64, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:07:46'),
(65, 2, 'Menambahkan Alat', 'Data: {\"kode_alat\":\"PB0009\",\"nama_alat\":\"Click Wireless\",\"id_kategori\":\"1\",\"kapasitas\":\"20000 mAh\",\"kondisi\":\"Baik\",\"status\":\"Tersedia\",\"lokasi\":\"Rak 3\",\"foto\":\"1772035765_49d66fe00d3ed333ce54.webp\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:09:25'),
(66, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:09:25'),
(67, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:09:30'),
(68, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:09:31'),
(69, 2, 'Menambahkan Alat', 'Data: {\"kode_alat\":\"PB10007\",\"nama_alat\":\"Xundd Metal Wireless\",\"id_kategori\":\"1\",\"kapasitas\":\"10000 mAh\",\"kondisi\":\"Baik\",\"status\":\"Tersedia\",\"lokasi\":\"Rak 4\",\"foto\":\"1772035813_01d9213d84ea1de9d15a.webp\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:10:13'),
(70, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:10:14'),
(71, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:10:47'),
(72, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:10:48'),
(73, 2, 'Menambahkan Alat', 'Data: {\"kode_alat\":\"PB5005\",\"nama_alat\":\"Lifelong\",\"id_kategori\":\"1\",\"kapasitas\":\"5000 mAh\",\"kondisi\":\"Baik\",\"status\":\"Tersedia\",\"lokasi\":\"Rak 2\",\"foto\":\"1772035869_230dce6ec1b0eae5064a.jpg\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:11:09'),
(74, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:11:09'),
(75, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:11:41'),
(76, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:11:42'),
(77, 2, 'Menambahkan Alat', 'Data: {\"kode_alat\":\"PB20008\",\"nama_alat\":\"Xiaomi 33W\",\"id_kategori\":\"1\",\"kapasitas\":\"10000 mAh\",\"kondisi\":\"Baik\",\"status\":\"Tersedia\",\"lokasi\":\"Rak 1\",\"foto\":\"1772035924_f8a2d42ecb60c95b5cb1.webp\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:12:04'),
(78, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:12:04'),
(79, 2, 'Mengunjungi Halaman Data Kategori', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:12:11'),
(80, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:12:26'),
(81, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:14:04'),
(82, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:14:25'),
(83, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:14:26'),
(84, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:17:41'),
(85, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:17:42'),
(86, 2, 'Memperbarui Alat', 'ID: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:17:54'),
(87, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:17:54'),
(88, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 4', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:14'),
(89, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 4', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:15'),
(90, 2, 'Memperbarui Alat', 'ID: 4', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:18'),
(91, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:18'),
(92, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 6', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:23'),
(93, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 6', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:24'),
(94, 2, 'Memperbarui Alat', 'ID: 6', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:27'),
(95, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:27'),
(96, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 7', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:33'),
(97, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 7', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:34'),
(98, 2, 'Memperbarui Alat', 'ID: 7', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:36'),
(99, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:37'),
(100, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 8', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:43'),
(101, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 8', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:44'),
(102, 2, 'Memperbarui Alat', 'ID: 8', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:47'),
(103, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:47'),
(104, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:52'),
(105, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:53'),
(106, 2, 'Memperbarui Alat', 'ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:55'),
(107, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:56'),
(108, 2, 'Mengunjungi Halaman Data Kategori', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:18:57'),
(109, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:19:00'),
(110, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:19:14'),
(111, 2, 'Mengunjungi Halaman Data Kategori', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:19:15'),
(112, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:19:23'),
(113, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:19:27'),
(114, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:19:31'),
(115, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:07'),
(116, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:18'),
(117, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:20'),
(118, 2, 'Menghapus peminjaman', 'ID Peminjaman: 6', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:30'),
(119, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:30'),
(120, 2, 'Menghapus peminjaman', 'ID Peminjaman: 7', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:34'),
(121, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:34'),
(122, 2, 'Mengunjungi detail peminjaman', 'ID Peminjaman: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:37'),
(123, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:46'),
(124, 2, 'Menghapus peminjaman', 'ID Peminjaman: 8', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:51'),
(125, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:51'),
(126, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:39:53'),
(127, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:40:15'),
(128, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:40:17'),
(129, 10, 'Menolak peminjaman', 'ID Peminjaman: 9, Ditolak oleh User ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:40:22'),
(130, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:40:22'),
(131, 10, 'Menghapus peminjaman', 'ID Peminjaman: 9', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:40:26'),
(132, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:40:26'),
(133, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:40:38'),
(134, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:40:48'),
(135, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:40:50'),
(136, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:41:14'),
(137, 2, 'Mengunjungi detail peminjaman', 'ID Peminjaman: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:41:16'),
(138, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:41:20'),
(139, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:42:26'),
(140, 2, 'Menghapus peminjaman', 'ID Peminjaman: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:42:30'),
(141, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:42:30'),
(142, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:42:32'),
(143, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:51:25'),
(144, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:51:43'),
(145, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:51:45'),
(146, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:51:48'),
(147, 2, 'Mengunjungi detail peminjaman', 'ID Peminjaman: 11', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:51:51'),
(148, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:51:53'),
(149, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:51:55'),
(150, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:52:08'),
(151, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:52:09'),
(152, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:54:49'),
(153, 10, 'Menyetujui peminjaman & update status alat', 'ID Peminjaman: 11, Disetujui oleh User ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:54:53'),
(154, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:54:53'),
(155, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:55:04'),
(156, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:56:16'),
(157, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:56:28'),
(158, 2, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:56:31'),
(159, 2, 'Mengunjungi halaman tambah pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:56:38'),
(160, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:57:16'),
(161, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:57:28'),
(162, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 09:57:31'),
(163, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:01:53'),
(164, 10, 'Menyelesaikan peminjaman & mengembalikan alat', 'ID Peminjaman: 11 oleh User ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:02:22'),
(165, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:02:22'),
(166, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:02:31'),
(167, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:03:14'),
(168, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:03:24'),
(169, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:03:27'),
(170, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:03:30'),
(171, 2, 'Mengunjungi halaman edit peminjaman', 'ID Peminjaman: 11', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:03:38'),
(172, 2, 'Memperbarui peminjaman', 'ID Peminjaman: 11', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:03:43'),
(173, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:03:43'),
(174, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:03:45'),
(175, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:03:48'),
(176, 2, 'Mengunjungi halaman edit peminjaman', 'ID Peminjaman: 11', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:25'),
(177, 2, 'Memperbarui peminjaman + sinkron status alat', 'ID Peminjaman: 11, Status: menunggu', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:33'),
(178, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:34'),
(179, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:37'),
(180, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:39'),
(181, 2, 'Mengunjungi halaman edit peminjaman', 'ID Peminjaman: 11', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:42'),
(182, 2, 'Memperbarui peminjaman + sinkron status alat', 'ID Peminjaman: 11, Status: disetujui', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:45'),
(183, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:46'),
(184, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:48'),
(185, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:51'),
(186, 2, 'Mengunjungi halaman edit peminjaman', 'ID Peminjaman: 11', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:53'),
(187, 2, 'Memperbarui peminjaman + sinkron status alat', 'ID Peminjaman: 11, Status: selesai', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:58'),
(188, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:07:58'),
(189, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:08:00'),
(190, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:08:03'),
(191, 2, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:08:07'),
(192, 2, 'Mengunjungi halaman tambah pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:08:16'),
(193, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:15:33'),
(194, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:20:35'),
(195, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:21:08'),
(196, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 10:21:13'),
(197, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 11:05:15'),
(198, 16, 'Menambahkan pengembalian', 'ID Pengembalian: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:35:13'),
(199, 16, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:35:13'),
(200, 16, 'Mengunjungi detail pengembalian', 'ID Pengembalian: 2', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:35:24'),
(201, 16, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:35:26'),
(202, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:37:22'),
(203, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:42:22'),
(204, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:42:37'),
(205, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:42:39'),
(206, 10, 'Mengunjungi detail pengembalian', 'ID Pengembalian: 3', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:42:45'),
(207, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:42:47'),
(208, 10, 'Memverifikasi pengembalian', 'ID Pengembalian: 3, Diverifikasi oleh User ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:42:50'),
(209, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:42:50'),
(210, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:43:20'),
(211, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:43:21'),
(212, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:43:27'),
(213, 2, 'Mengunjungi halaman daftar user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:43:29'),
(214, 2, 'Mengunjungi Halaman Data Kategori', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:43:30'),
(215, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:43:32'),
(216, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:43:38'),
(217, 2, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:43:42'),
(218, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 18:57:34'),
(219, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:21:25'),
(220, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:23:34'),
(221, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:23:36'),
(222, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:23:46'),
(223, 2, 'Mengunjungi Halaman Tambah Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:23:47'),
(224, 2, 'Menambahkan Alat', 'Data: {\"kode_alat\":\"PB9003\",\"nama_alat\":\"Acmic Digimax\",\"id_kategori\":\"2\",\"kapasitas\":\"10000mAh\",\"kondisi\":\"Baik\",\"status\":\"Tersedia\",\"lokasi\":\"Rak 4\",\"foto\":\"1772072722_cb68b63c0962e35fd9ce.webp\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:25:22'),
(225, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:25:22'),
(226, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:26:18'),
(227, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:30:27'),
(228, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:30:37'),
(229, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:30:39'),
(230, 10, 'Menyetujui peminjaman & update status alat', 'ID Peminjaman: 12, Disetujui oleh User ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:30:44'),
(231, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:30:44'),
(232, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:30:47'),
(233, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:34:16'),
(234, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:34:29'),
(235, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:35:55'),
(236, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:35:59'),
(237, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:37:35'),
(238, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:38:12'),
(239, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:38:32'),
(240, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:39:32'),
(241, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:40:05'),
(242, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 19:41:03'),
(243, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 20:05:39'),
(244, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 20:05:53');
INSERT INTO `log_aktivitas` (`id_log`, `id_user`, `aktivitas`, `keterangan`, `ip_address`, `user_agent`, `created_at`) VALUES
(245, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 20:13:02'),
(246, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36', '2026-02-25 21:09:58'),
(247, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36', '2026-02-25 21:10:17'),
(248, 2, 'Mengunjungi halaman daftar user', NULL, '::1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36', '2026-02-25 21:10:21'),
(249, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36', '2026-02-25 21:10:25'),
(250, 2, 'Mengunjungi detail peminjaman', 'ID Peminjaman: 12', '::1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36', '2026-02-25 21:10:42'),
(251, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36', '2026-02-25 21:10:45'),
(252, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:16:52'),
(253, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:43:07'),
(254, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:46:58'),
(255, 2, 'Mengunjungi halaman daftar user', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:47:01'),
(256, 2, 'Mengunjungi Halaman Data Kategori', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:47:09'),
(257, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:47:11'),
(258, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:47:25'),
(259, 2, 'Mengunjungi detail peminjaman', 'ID Peminjaman: 12', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:47:30'),
(260, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:47:34'),
(261, 2, 'Mengunjungi detail peminjaman', 'ID Peminjaman: 12', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:47:37'),
(262, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:47:41'),
(263, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:47:42'),
(264, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:48:19'),
(265, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:50:50'),
(266, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:51:34'),
(267, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:51:46'),
(268, 10, 'Mengunjungi detail peminjaman', 'ID Peminjaman: 13', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:51:55'),
(269, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:52:01'),
(270, 10, 'Menyetujui peminjaman & update status alat', 'ID Peminjaman: 13, Disetujui oleh User ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:52:06'),
(271, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:52:06'),
(272, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-02-25 21:52:09'),
(273, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:54:47'),
(274, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:11'),
(275, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:13'),
(276, 10, 'Mengunjungi detail pengembalian', 'ID Pengembalian: 5', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:16'),
(277, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:18'),
(278, 10, 'Memverifikasi pengembalian', 'ID Pengembalian: 5, Diverifikasi oleh User ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:25'),
(279, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:25'),
(280, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:28'),
(281, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:42'),
(282, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:44'),
(283, 2, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:51'),
(284, 2, 'Mengunjungi detail pengembalian', 'ID Pengembalian: 5', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:53'),
(285, 2, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:55:55'),
(286, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:56:39'),
(287, 2, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:56:43'),
(288, 2, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:56:46'),
(289, 2, 'Mengunjungi detail peminjaman', 'ID Peminjaman: 13', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:56:49'),
(290, 2, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:56:54'),
(291, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:57:40'),
(292, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:57:53'),
(293, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:57:55'),
(294, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:57:59'),
(295, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 21:58:36'),
(296, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:03:15'),
(297, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:03:16'),
(298, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:03:19'),
(299, 10, 'Memverifikasi pengembalian', 'ID Pengembalian: 5, Diverifikasi oleh User ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:03:43'),
(300, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:03:44'),
(301, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:03:55'),
(302, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:05:21'),
(303, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:05:23'),
(304, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:05:23'),
(305, 10, 'Memverifikasi pengembalian', 'ID Pengembalian: 5, Diverifikasi oleh User ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:05:27'),
(306, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:05:27'),
(307, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:05:30'),
(308, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:10:57'),
(309, 2, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:11:12'),
(310, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:11:20'),
(311, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:14:25'),
(312, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:14:31'),
(313, 2, 'Mengunjungi Halaman Edit Alat', 'ID Alat: 1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:14:32'),
(314, 2, 'Mengunjungi Halaman Data Alat', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:14:54'),
(315, 2, 'Logout', 'Pengguna Erik (ID: 2) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:15:07'),
(316, 16, 'Logout', 'Pengguna Ria (ID: 16) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:33:22'),
(317, 10, 'Mengunjungi Halaman Dashboard', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:33:50'),
(318, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:33:52'),
(319, 10, 'Menyetujui peminjaman & update status alat', 'ID Peminjaman: 15, Disetujui oleh User ID: 10', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:33:57'),
(320, 10, 'Mengunjungi halaman daftar peminjaman', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:33:57'),
(321, 10, 'Mengunjungi halaman daftar pengembalian', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:34:22'),
(322, 10, 'Logout', 'Pengguna Jihyo (ID: 10) melakukan logout', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', '2026-02-25 22:34:25');

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id_peminjaman` int(11) NOT NULL,
  `kode_peminjaman` varchar(50) NOT NULL,
  `id_user` int(11) NOT NULL,
  `tanggal_pengajuan` datetime DEFAULT current_timestamp(),
  `tanggal_pinjam` date NOT NULL,
  `tanggal_rencana_kembali` date NOT NULL,
  `status` enum('menunggu','disetujui','ditolak','selesai') DEFAULT 'menunggu',
  `disetujui_oleh` int(11) DEFAULT NULL,
  `tanggal_persetujuan` datetime DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `peminjaman`
--

INSERT INTO `peminjaman` (`id_peminjaman`, `kode_peminjaman`, `id_user`, `tanggal_pengajuan`, `tanggal_pinjam`, `tanggal_rencana_kembali`, `status`, `disetujui_oleh`, `tanggal_persetujuan`, `catatan`, `created_at`, `updated_at`, `deleted_at`) VALUES
(5, 'PMJ-20260225042017', 2, '2026-02-25 11:20:17', '2026-02-25', '2026-02-27', 'disetujui', 10, '2026-02-25 04:40:20', 'oklkk', '2026-02-25 04:20:17', '2026-02-25 04:40:20', NULL),
(11, 'PMJ-20260225164301', 16, '2026-02-25 23:43:01', '2026-02-25', '2026-02-27', 'selesai', 10, '2026-02-25 16:54:53', 'ok', '2026-02-25 16:43:01', '2026-02-26 01:40:46', NULL),
(12, 'PMJ-20260226022825', 16, '2026-02-26 09:28:25', '2026-02-26', '2026-02-28', 'selesai', 10, '2026-02-26 02:30:44', '.', '2026-02-26 02:28:25', '2026-02-26 02:32:26', NULL),
(13, 'PMJ-20260226045026', 16, '2026-02-26 11:50:26', '2026-02-26', '2026-03-05', 'selesai', 10, '2026-02-26 04:52:06', 'ok', '2026-02-26 04:50:26', '2026-02-26 05:05:27', NULL),
(14, 'PMJ-20260226052208', 16, '2026-02-26 12:22:08', '2026-02-26', '2026-02-26', 'menunggu', NULL, NULL, 'ok', '2026-02-26 05:22:08', '2026-02-26 05:22:08', NULL),
(15, 'PMJ-20260226053312', 16, '2026-02-26 12:33:12', '2026-02-26', '2026-02-28', 'disetujui', 10, '2026-02-26 05:33:57', 'ok', '2026-02-26 05:33:12', '2026-02-26 05:33:57', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pengembalian`
--

CREATE TABLE `pengembalian` (
  `id_pengembalian` int(11) NOT NULL,
  `id_peminjaman` int(11) NOT NULL,
  `tanggal_kembali` datetime NOT NULL,
  `diterima_oleh` int(11) DEFAULT NULL,
  `kondisi_saat_kembali` varchar(100) DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `status_verifikasi` enum('menunggu','selesai') DEFAULT 'menunggu',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengembalian`
--

INSERT INTO `pengembalian` (`id_pengembalian`, `id_peminjaman`, `tanggal_kembali`, `diterima_oleh`, `kondisi_saat_kembali`, `catatan`, `status_verifikasi`, `created_at`) VALUES
(1, 5, '2026-02-27 12:00:00', 2, 'buruk', 'iy', 'menunggu', '2026-02-25 04:59:10'),
(3, 11, '2026-02-26 01:40:00', 10, 'Rusak Berat', 'p', 'selesai', '2026-02-26 01:40:46'),
(4, 12, '2026-02-26 02:30:00', NULL, 'Baik', '.', 'menunggu', '2026-02-26 02:32:26'),
(5, 13, '2026-02-26 04:53:00', 10, 'Rusak Ringan', 'ok', 'selesai', '2026-02-26 04:54:42');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(50) NOT NULL,
  `role` enum('Admin','Petugas','Peminjam') NOT NULL DEFAULT 'Peminjam',
  `no_hp` varchar(20) NOT NULL,
  `alamat` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) NOT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `status_delete` tinyint(1) NOT NULL DEFAULT 0,
  `status_aktif` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `nama`, `email`, `password`, `role`, `no_hp`, `alamat`, `created_at`, `created_by`, `updated_at`, `updated_by`, `status_delete`, `status_aktif`) VALUES
(2, 'Erik', 'adm@1', 'c4ca4238a0b923820dcc509a6f75849b', 'Admin', '085456453687', 'Kantor pusat', '2026-02-25 03:27:10', 0, '2025-09-15 01:44:22', NULL, 0, 1),
(10, 'Jihyo', 'ptg@2', 'c4ca4238a0b923820dcc509a6f75849b', 'Petugas', '084576983487', 'Bandung Residence', '2026-02-25 04:37:26', 0, '2025-10-21 07:52:59', NULL, 0, 1),
(16, 'Ria', 'ria@sw', 'c4ca4238a0b923820dcc509a6f75849b', 'Peminjam', '088823949900', 'Beverly Hills', '2026-02-25 00:24:58', 0, NULL, NULL, 0, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alat`
--
ALTER TABLE `alat`
  ADD PRIMARY KEY (`id_alat`),
  ADD UNIQUE KEY `kode_alat` (`kode_alat`),
  ADD KEY `fk_alat_kategori` (`id_kategori`),
  ADD KEY `nama_alat` (`nama_alat`),
  ADD KEY `lokasi` (`lokasi`),
  ADD KEY `foto` (`foto`),
  ADD KEY `kapasitas` (`kapasitas`),
  ADD KEY `kondisi` (`kondisi`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `fk_detail_peminjaman` (`id_peminjaman`),
  ADD KEY `fk_detail_alat` (`id_alat`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`),
  ADD KEY `nama_kategori` (`nama_kategori`);

--
-- Indexes for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD PRIMARY KEY (`id_log`),
  ADD KEY `fk_log_user` (`id_user`),
  ADD KEY `aktivitas` (`aktivitas`);

--
-- Indexes for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id_peminjaman`),
  ADD UNIQUE KEY `kode_peminjaman` (`kode_peminjaman`),
  ADD KEY `fk_peminjaman_user` (`id_user`),
  ADD KEY `fk_peminjaman_petugas` (`disetujui_oleh`),
  ADD KEY `tanggal_pengajuan` (`tanggal_pengajuan`),
  ADD KEY `tanggal_pinjam` (`tanggal_pinjam`),
  ADD KEY `status` (`status`),
  ADD KEY `tanggal_persetujuan` (`tanggal_persetujuan`);

--
-- Indexes for table `pengembalian`
--
ALTER TABLE `pengembalian`
  ADD PRIMARY KEY (`id_pengembalian`),
  ADD KEY `fk_pengembalian_peminjaman` (`id_peminjaman`),
  ADD KEY `fk_pengembalian_petugas` (`diterima_oleh`),
  ADD KEY `status_verifikasi` (`status_verifikasi`),
  ADD KEY `tanggal_kembali` (`tanggal_kembali`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD KEY `role` (`role`),
  ADD KEY `status_aktif` (`status_aktif`),
  ADD KEY `nama` (`nama`),
  ADD KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `alat`
--
ALTER TABLE `alat`
  MODIFY `id_alat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=158;

--
-- AUTO_INCREMENT for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=323;

--
-- AUTO_INCREMENT for table `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id_peminjaman` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `pengembalian`
--
ALTER TABLE `pengembalian`
  MODIFY `id_pengembalian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `alat`
--
ALTER TABLE `alat`
  ADD CONSTRAINT `fk_alat_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON UPDATE CASCADE;

--
-- Constraints for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  ADD CONSTRAINT `fk_detail_alat` FOREIGN KEY (`id_alat`) REFERENCES `alat` (`id_alat`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_peminjaman` FOREIGN KEY (`id_peminjaman`) REFERENCES `peminjaman` (`id_peminjaman`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD CONSTRAINT `fk_log_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `fk_peminjaman_petugas` FOREIGN KEY (`disetujui_oleh`) REFERENCES `users` (`id_user`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_peminjaman_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
