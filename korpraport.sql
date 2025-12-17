-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 17, 2025 at 06:32 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `korpraport`
--

-- --------------------------------------------------------

--
-- Table structure for table `gender`
--

CREATE TABLE `gender` (
  `kd_gender` char(1) NOT NULL,
  `gender` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `gender`
--

INSERT INTO `gender` (`kd_gender`, `gender`) VALUES
('L', 'Laki-laki'),
('P', 'Perempuan');

-- --------------------------------------------------------

--
-- Table structure for table `history_log`
--

CREATE TABLE `history_log` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `aksi` varchar(50) NOT NULL,
  `keterangan` text,
  `waktu` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `history_log`
--

INSERT INTO `history_log` (`id`, `user_id`, `aksi`, `keterangan`, `waktu`) VALUES
(1, 2, 'TAMBAH DATA DIRI', 'User 000001 melengkapi data diri', '2025-10-01 16:09:27'),
(2, 3, 'TAMBAH DATA DIRI', 'User 000002 melengkapi data diri', '2025-10-01 16:16:41'),
(3, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 13:04:32'),
(4, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 13:04:39'),
(5, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 13:04:42'),
(6, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-04 13:04:49'),
(7, 1, 'LOGOUT', 'User 123456 logout', '2025-10-04 13:10:00'),
(8, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 13:10:04'),
(9, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 13:10:16'),
(10, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-04 13:10:25'),
(11, 1, 'LOGOUT', 'User 123456 logout', '2025-10-04 13:14:19'),
(12, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 13:14:23'),
(13, 2, 'UPDATE FOTO', 'User mengupdate foto profil', '2025-10-04 13:15:12'),
(14, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-04 13:16:18'),
(15, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 13:17:39'),
(16, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-04 13:17:45'),
(17, 1, 'LOGOUT', 'User 123456 logout', '2025-10-04 13:35:38'),
(18, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 13:37:07'),
(19, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 13:37:48'),
(20, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 13:39:21'),
(21, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 13:40:44'),
(22, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 13:40:59'),
(23, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 13:43:18'),
(24, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 13:43:31'),
(25, 3, 'LOGIN', 'User 000002 berhasil login', '2025-10-04 18:04:34'),
(26, 3, 'LOGOUT', 'User 000002 logout', '2025-10-04 18:04:57'),
(27, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 18:05:21'),
(28, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 18:06:09'),
(29, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-04 18:06:14'),
(30, 1, 'LOGOUT', 'User 123456 logout', '2025-10-04 18:07:39'),
(31, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 18:07:43'),
(32, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 18:12:33'),
(33, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 18:16:18'),
(34, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 18:21:33'),
(35, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-04 18:21:38'),
(36, 1, 'LOGOUT', 'User 123456 logout', '2025-10-04 18:23:08'),
(37, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 18:23:14'),
(38, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 18:23:41'),
(39, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-04 18:23:45'),
(40, 1, 'LOGOUT', 'User 123456 logout', '2025-10-04 18:28:14'),
(41, 3, 'LOGIN', 'User 000002 berhasil login', '2025-10-04 18:28:18'),
(42, 3, 'TAMBAH DATA DIRI', 'User 000002 melengkapi data diri', '2025-10-04 18:30:37'),
(43, 3, 'LOGOUT', 'User 000002 logout', '2025-10-04 18:33:16'),
(44, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-04 18:33:21'),
(45, 1, 'TAMBAH USER', 'Admin menambahkan user baru dengan NRP: 000003', '2025-10-04 18:33:50'),
(46, 1, 'LOGOUT', 'User 123456 logout', '2025-10-04 18:33:59'),
(47, 4, 'LOGIN', 'User 000003 berhasil login', '2025-10-04 18:34:04'),
(48, 4, 'TAMBAH DATA DIRI', 'User 000003 melengkapi data diri', '2025-10-04 18:36:40'),
(49, 4, 'UPDATE DATA DIRI', 'User 000003 mengupdate data diri', '2025-10-04 18:45:00'),
(50, 4, 'LOGOUT', 'User 000003 logout', '2025-10-04 18:45:15'),
(51, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-04 18:45:21'),
(52, 1, 'LOGOUT', 'User 123456 logout', '2025-10-04 18:46:47'),
(53, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-04 18:46:52'),
(54, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-04 18:48:41'),
(55, 2, 'LOGOUT', 'User 000001 logout', '2025-10-04 18:48:47'),
(56, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-04 18:48:51'),
(57, 3, 'LOGOUT', 'User 000002 logout', '2025-10-06 01:59:08'),
(58, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-06 01:59:15'),
(59, 1, 'UPDATE DATA', 'Admin mengupdate data personel NRP: 000001', '2025-10-06 02:04:39'),
(60, 1, 'LOGOUT', 'User 123456 logout', '2025-10-06 02:06:55'),
(61, 3, 'LOGIN', 'User 000002 berhasil login', '2025-10-06 02:08:20'),
(62, 3, 'LOGOUT', 'User 000002 logout', '2025-10-06 02:09:33'),
(63, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-06 02:09:38'),
(64, 1, 'UPDATE DATA', 'Admin mengupdate data personel NRP: 000003', '2025-10-06 02:10:11'),
(65, 1, 'LOGOUT', 'User 123456 logout', '2025-10-06 02:41:40'),
(66, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-06 02:41:45'),
(67, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-06 02:44:21'),
(68, 2, 'LOGOUT', 'User 000001 logout', '2025-10-06 02:44:36'),
(69, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-06 02:44:42'),
(70, 1, 'LOGOUT', 'User 123456 logout', '2025-10-06 02:56:34'),
(71, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-06 02:56:49'),
(72, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-06 02:57:39'),
(73, 2, 'LOGOUT', 'User 000001 logout', '2025-10-06 03:10:00'),
(74, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-06 03:10:07'),
(75, 1, 'LOGOUT', 'User 123456 logout', '2025-10-06 03:15:27'),
(76, 3, 'LOGIN', 'User 000002 berhasil login', '2025-10-06 03:15:38'),
(77, 3, 'LOGOUT', 'User 000002 logout', '2025-10-06 03:17:16'),
(78, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-06 03:17:23'),
(79, 1, 'LOGOUT', 'User 123456 logout', '2025-10-06 03:25:57'),
(80, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-06 04:02:25'),
(81, 1, 'LOGOUT', 'User 123456 logout', '2025-10-06 04:03:03'),
(82, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-06 04:03:10'),
(83, 2, 'LOGOUT', 'User 000001 logout', '2025-10-06 04:03:23'),
(84, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-06 04:14:59'),
(85, 1, 'UPDATE DATA', 'Admin mengupdate data personel NRP: 000003', '2025-10-06 04:17:24'),
(86, 1, 'LOGOUT', 'User 123456 logout', '2025-10-06 04:17:29'),
(87, 4, 'LOGIN', 'User 000003 berhasil login', '2025-10-06 04:17:37'),
(88, 4, 'UPDATE FOTO', 'User mengupdate foto profil', '2025-10-06 04:18:08'),
(89, 4, 'UPDATE DATA DIRI', 'User 000003 mengupdate data diri', '2025-10-06 04:20:50'),
(90, 4, 'LOGOUT', 'User 000003 logout', '2025-10-06 04:20:52'),
(91, 3, 'LOGIN', 'User 000002 berhasil login', '2025-10-06 04:20:56'),
(92, 3, 'UPDATE DATA DIRI', 'User 000002 mengupdate data diri', '2025-10-06 04:22:32'),
(93, 3, 'UPDATE FOTO', 'User mengupdate foto profil', '2025-10-06 04:24:03'),
(94, 3, 'UPDATE FOTO', 'User mengupdate foto profil', '2025-10-06 04:24:10'),
(95, 3, 'UPDATE FOTO', 'User mengupdate foto profil', '2025-10-06 04:24:50'),
(96, 3, 'UPDATE FOTO', 'User mengupdate foto profil', '2025-10-06 04:24:55'),
(97, 3, 'LOGOUT', 'User 000002 logout', '2025-10-06 04:25:10'),
(98, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-06 04:25:14'),
(99, 1, 'LOGOUT', 'User 123456 logout', '2025-10-06 04:26:30'),
(100, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-06 04:26:37'),
(101, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-09 03:02:29'),
(102, 2, 'LOGOUT', 'User 000001 logout', '2025-10-09 03:03:11'),
(103, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-09 03:03:23'),
(104, 1, 'LOGOUT', 'User 123456 logout', '2025-10-09 03:08:27'),
(105, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-09 03:08:56'),
(106, 1, 'LOGOUT', 'User 123456 logout', '2025-10-09 03:09:01'),
(107, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-09 03:09:06'),
(108, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-09 03:13:27'),
(109, 1, 'LOGOUT', 'User 123456 logout', '2025-10-09 03:18:19'),
(110, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-09 03:22:33'),
(111, 1, 'LOGOUT', 'User 123456 logout', '2025-10-09 03:22:48'),
(112, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-09 03:24:22'),
(113, 2, 'LOGOUT', 'User 000001 logout', '2025-10-09 03:24:40'),
(114, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-20 03:56:06'),
(115, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:05:42'),
(116, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:09:22'),
(117, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:09:58'),
(118, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:10:03'),
(119, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:10:30'),
(120, 2, 'LOGOUT', 'User 000001 logout', '2025-10-20 04:10:31'),
(121, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-20 04:10:38'),
(122, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:19:52'),
(123, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:20:32'),
(124, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:20:38'),
(125, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:24:02'),
(126, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:24:09'),
(127, 2, 'LOGOUT', 'User 000001 logout', '2025-10-20 04:24:11'),
(128, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-20 04:24:20'),
(129, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:24:37'),
(130, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-20 04:24:55'),
(131, 2, 'LOGOUT', 'User 000001 logout', '2025-10-20 04:25:42'),
(132, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-23 03:18:24'),
(133, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-23 03:22:43'),
(134, 2, 'LOGOUT', 'User 000001 logout', '2025-10-23 03:22:47'),
(135, 3, 'LOGIN', 'User 000002 berhasil login', '2025-10-23 03:23:15'),
(136, 3, 'UPDATE DATA DIRI', 'User 000002 mengupdate data diri', '2025-10-23 03:23:41'),
(137, 3, 'UPDATE DATA DIRI', 'User 000002 mengupdate data diri', '2025-10-23 03:24:09'),
(138, 3, 'LOGOUT', 'User 000002 logout', '2025-10-23 03:24:46'),
(139, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-23 04:08:56'),
(140, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-23 04:13:40'),
(141, 2, 'UPDATE FOTO', 'User mengupdate foto profil', '2025-10-23 04:14:06'),
(142, 2, 'LOGOUT', 'User 000001 logout', '2025-10-23 04:20:42'),
(143, 3, 'LOGIN', 'User 000002 berhasil login', '2025-10-23 04:21:10'),
(144, 3, 'LOGIN', 'User 000002 berhasil login', '2025-10-27 02:26:26'),
(145, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-27 03:16:14'),
(146, 2, 'LOGOUT', 'User 000001 logout', '2025-10-27 03:16:42'),
(147, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-27 03:16:49'),
(148, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-29 17:16:30'),
(149, 2, 'LOGOUT', 'User 000001 logout', '2025-10-29 17:22:46'),
(150, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-29 17:23:01'),
(151, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-10-29 17:36:45'),
(152, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-10-29 18:00:15'),
(153, 1, 'LOGOUT', 'User 123456 logout', '2025-10-29 18:00:50'),
(154, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-29 18:00:56'),
(155, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-29 18:20:37'),
(156, 2, 'UPDATE DATA DIRI', 'User 000001 mengupdate data diri', '2025-10-29 18:21:28'),
(157, 2, 'UPDATE FOTO', 'User mengupdate foto profil', '2025-10-29 18:23:08'),
(158, 2, 'LOGOUT', 'User 000001 logout', '2025-10-29 18:23:31'),
(159, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-29 18:23:36'),
(160, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-10-29 18:25:21'),
(161, 1, 'UPDATE DATA', 'Admin mengupdate data personel NRP: 000002', '2025-10-29 18:26:12'),
(162, 1, 'LOGOUT', 'User 123456 logout', '2025-10-29 18:30:26'),
(163, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-29 18:30:37'),
(164, 1, 'LOGOUT', 'User 123456 logout', '2025-10-29 18:43:35'),
(165, 2, 'LOGIN', 'User 000001 berhasil login', '2025-10-29 19:00:28'),
(166, 2, 'LOGOUT', 'User 000001 logout', '2025-10-29 19:00:35'),
(167, 1, 'LOGIN', 'User 123456 berhasil login', '2025-10-29 19:00:40'),
(168, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-10-29 19:00:50'),
(169, 1, 'LOGOUT', 'User 123456 logout', '2025-10-29 19:01:29'),
(170, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-09 04:42:17'),
(171, 2, 'LOGOUT', 'User 000001 logout', '2025-11-09 04:42:25'),
(172, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-09 04:42:35'),
(173, 1, 'TAMBAH USER', 'Admin menambahkan user baru dengan NRP: 000004', '2025-11-09 04:46:20'),
(174, 1, 'LOGOUT', 'User 123456 logout', '2025-11-09 04:46:29'),
(177, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-09 04:48:13'),
(178, 2, 'LOGOUT', 'User 000001 logout', '2025-11-09 04:55:57'),
(179, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-09 04:56:02'),
(180, 1, 'LOGOUT', 'User 123456 logout', '2025-11-09 05:00:33'),
(183, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-09 05:01:05'),
(184, 2, 'LOGOUT', 'User 000001 logout', '2025-11-09 05:45:42'),
(185, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-09 05:45:47'),
(186, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-11-09 05:47:18'),
(187, 1, 'LOGOUT', 'User 123456 logout', '2025-11-09 05:47:38'),
(190, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-09 05:48:21'),
(191, 1, 'LOGOUT', 'User 123456 logout', '2025-11-09 05:48:39'),
(192, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-09 05:48:58'),
(193, 2, 'LOGOUT', 'User 000001 logout', '2025-11-09 05:49:02'),
(194, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-09 05:49:06'),
(195, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-11-09 05:49:20'),
(196, 1, 'LOGOUT', 'User 123456 logout', '2025-11-09 05:49:42'),
(199, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-23 17:44:42'),
(200, 2, 'LOGOUT', 'User 000001 logout', '2025-11-23 17:44:50'),
(201, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-23 17:44:56'),
(202, 1, 'LOGOUT', 'User 123456 logout', '2025-11-23 17:45:29'),
(203, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-23 17:45:37'),
(204, 1, 'LOGOUT', 'User 123456 logout', '2025-11-23 17:46:05'),
(205, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-23 17:46:12'),
(206, 1, 'LOGOUT', 'User 123456 logout', '2025-11-23 17:46:44'),
(207, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-23 17:46:50'),
(208, 2, 'LOGOUT', 'User 000001 logout', '2025-11-23 17:47:07'),
(213, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-23 17:49:10'),
(214, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-11-23 18:10:05'),
(215, 1, 'IMPORT DATA', 'Admin mengimport 0 data personel dan membuat 0 user baru.', '2025-11-23 18:19:27'),
(216, 1, 'IMPORT DATA', 'Admin import excel: 0 sukses, 0 gagal.', '2025-11-23 18:22:48'),
(217, 1, 'IMPORT DATA', 'Admin import excel: 1 sukses, 0 gagal.', '2025-11-23 18:24:59'),
(218, 1, 'HAPUS DATA', 'Admin menghapus data personel NRP: 111111', '2025-11-23 18:25:08'),
(219, 1, 'IMPORT DATA', 'Admin import excel: 1 sukses, 0 gagal.', '2025-11-23 18:25:33'),
(220, 1, 'UPDATE DATA', 'Admin mengupdate data personel NRP: 000002', '2025-11-23 18:26:17'),
(221, 1, 'UPDATE DATA', 'Admin mengupdate data personel NRP: 000003', '2025-11-23 18:26:49'),
(222, 1, 'HAPUS DATA', 'Admin menghapus data personel NRP: 111111', '2025-11-23 18:26:58'),
(223, 1, 'TAMBAH USER', 'Admin menambahkan user baru dengan NRP: 000004', '2025-11-23 18:28:22'),
(224, 1, 'LOGOUT', 'User 123456 logout', '2025-11-23 18:28:37'),
(227, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-23 18:45:07'),
(228, 2, 'LOGOUT', 'User 000001 logout', '2025-11-23 18:57:37'),
(229, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-30 12:56:48'),
(230, 2, 'LOGOUT', 'User 000001 logout', '2025-11-30 12:57:56'),
(231, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-30 12:58:03'),
(232, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-11-30 12:58:57'),
(233, 1, 'IMPORT DATA', 'Admin import excel: 1 sukses, 0 gagal.', '2025-11-30 13:00:01'),
(234, 1, 'LOGOUT', 'User 123456 logout', '2025-11-30 13:00:07'),
(237, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-30 13:00:37'),
(238, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-11-30 13:09:00'),
(239, 1, 'LOGOUT', 'User 123456 logout', '2025-11-30 13:10:13'),
(244, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-30 13:11:19'),
(245, 2, 'LOGOUT', 'User 000001 logout', '2025-11-30 13:11:25'),
(246, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-30 13:11:41'),
(247, 2, 'LOGOUT', 'User 000001 logout', '2025-11-30 13:27:02'),
(248, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-30 13:27:08'),
(249, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-30 17:54:03'),
(250, 1, 'LOGOUT', 'User 123456 logout', '2025-11-30 17:54:08'),
(251, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-30 17:54:29'),
(252, 1, 'TAMBAH USER', 'Admin menambahkan user baru dengan NRP: 121212', '2025-11-30 18:06:35'),
(253, 1, 'LOGOUT', 'User 123456 logout', '2025-11-30 18:06:38'),
(257, 1, 'LOGOUT', 'User 123456 logout', '2025-11-30 18:14:18'),
(258, 4, 'LOGIN', 'User 000003 berhasil login', '2025-11-30 18:14:24'),
(259, 4, 'LOGOUT', 'User 000003 logout', '2025-11-30 18:14:30'),
(260, 3, 'LOGIN', 'User 000002 berhasil login', '2025-11-30 18:14:42'),
(261, 3, 'LOGOUT', 'User 000002 logout', '2025-11-30 18:14:45'),
(262, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-30 18:14:49'),
(263, 1, 'LOGOUT', 'User 123456 logout', '2025-11-30 18:18:58'),
(264, 2, 'LOGIN', 'User 000001 berhasil login', '2025-11-30 18:19:03'),
(265, 2, 'LOGOUT', 'User 000001 logout', '2025-11-30 18:19:05'),
(266, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-30 18:19:10'),
(267, 1, 'LOGOUT', 'User 123456 logout', '2025-11-30 18:27:03'),
(268, 4, 'LOGIN', 'User 000003 berhasil login', '2025-11-30 18:27:09'),
(269, 4, 'LOGOUT', 'User 000003 logout', '2025-11-30 18:27:11'),
(270, 3, 'LOGIN', 'User 000002 berhasil login', '2025-11-30 18:27:20'),
(271, 3, 'LOGOUT', 'User 000002 logout', '2025-11-30 18:27:22'),
(272, 1, 'LOGIN', 'User 123456 berhasil login', '2025-11-30 18:27:27'),
(273, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-10 16:24:52'),
(274, 1, 'LOGOUT', 'User 123456 logout', '2025-12-10 16:47:19'),
(275, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-10 16:47:25'),
(276, 1, 'LOGOUT', 'User 123456 logout', '2025-12-10 16:56:49'),
(277, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-10 16:56:59'),
(278, 2, 'LOGOUT', 'User 000001 logout', '2025-12-10 17:07:54'),
(279, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-10 17:07:58'),
(280, 1, 'LOGOUT', 'User 123456 logout', '2025-12-10 17:51:15'),
(281, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-10 17:51:20'),
(282, 2, 'UPDATE DATA DIRI', 'User 000001 update data', '2025-12-10 17:51:28'),
(283, 2, 'LOGOUT', 'User 000001 logout', '2025-12-10 17:51:29'),
(284, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-10 17:51:34'),
(285, 1, 'LOGOUT', 'User 123456 logout', '2025-12-10 18:17:42'),
(286, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-10 18:17:48'),
(287, 2, 'LOGOUT', 'User 000001 logout', '2025-12-10 18:23:45'),
(288, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-10 18:23:52'),
(289, 1, 'LOGOUT', 'User 123456 logout', '2025-12-10 18:25:22'),
(290, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-10 18:25:27'),
(291, 2, 'UPDATE DATA DIRI', 'User 000001 update data', '2025-12-10 18:26:25'),
(292, 2, 'LOGOUT', 'User 000001 logout', '2025-12-10 18:28:05'),
(293, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-10 18:28:15'),
(294, 2, 'LOGOUT', 'User 000001 logout', '2025-12-10 18:28:29'),
(295, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-10 18:28:33'),
(296, 1, 'IMPORT DATA', 'Admin import excel: 2 sukses, 0 gagal.', '2025-12-10 18:44:37'),
(297, 1, 'LOGOUT', 'User 123456 logout', '2025-12-10 18:44:57'),
(300, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-10 18:45:18'),
(301, 1, 'IMPORT DATA', 'Admin import excel: 2 sukses, 0 gagal.', '2025-12-10 18:45:56'),
(302, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-12-10 18:54:01'),
(303, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-12-10 18:54:31'),
(304, 1, 'LOGOUT', 'User 123456 logout', '2025-12-10 18:57:49'),
(305, 3, 'LOGIN', 'User 000002 berhasil login', '2025-12-10 18:57:54'),
(306, 3, 'LOGOUT', 'User 000002 logout', '2025-12-10 18:57:56'),
(307, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-10 18:58:01'),
(308, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-15 11:00:44'),
(309, 2, 'LOGOUT', 'User 000001 logout', '2025-12-15 11:02:49'),
(310, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-15 11:03:01'),
(311, 2, 'LOGOUT', 'User 000001 logout', '2025-12-15 11:03:20'),
(312, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-15 11:04:16'),
(313, 1, 'LOGOUT', 'User 123456 logout', '2025-12-15 11:07:16'),
(314, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-15 11:07:27'),
(315, 2, 'LOGOUT', 'User 000001 logout', '2025-12-15 11:13:03'),
(316, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-15 11:13:08'),
(317, 1, 'EXPORT DATA', 'Admin export data personel ke Excel', '2025-12-15 11:20:42'),
(318, 1, 'IMPORT DATA', 'Admin import excel main_data: 2 sukses, 0 gagal.', '2025-12-15 12:36:19'),
(319, 1, 'LOGOUT', 'User 123456 logout', '2025-12-15 13:11:31'),
(320, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-15 15:03:29'),
(321, 2, 'UPDATE DATA DIRI', 'User 000001 update data', '2025-12-15 15:23:11'),
(322, 2, 'LOGOUT', 'User 000001 logout', '2025-12-15 15:23:21'),
(323, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-15 15:23:46'),
(324, 1, 'LOGOUT', 'User 123456 logout', '2025-12-15 15:26:22'),
(325, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-15 15:26:27'),
(326, 2, 'LOGOUT', 'User 000001 logout', '2025-12-15 15:26:30'),
(327, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-15 15:26:37'),
(328, 1, 'LOGOUT', 'User 123456 logout', '2025-12-15 16:05:54'),
(329, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-15 16:06:04'),
(330, 2, 'UPDATE DATA DIRI', 'User 000001 update data', '2025-12-15 16:06:21'),
(331, 2, 'LOGOUT', 'User 000001 logout', '2025-12-15 16:06:25'),
(332, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-15 16:06:30'),
(333, 1, 'EXPORT MAIN DATA', 'Admin export main data ke Excel: Main_Data_Export_2025-12-15_165239.xlsx', '2025-12-15 16:52:39'),
(334, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 1 sukses, 0 gagal.', '2025-12-15 16:53:58'),
(335, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 1 sukses, 0 gagal.', '2025-12-15 16:55:08'),
(336, 1, 'LOGOUT', 'User 123456 logout', '2025-12-15 16:55:38'),
(337, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-16 03:03:43'),
(338, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 0 sukses, 2 gagal.', '2025-12-16 03:04:23'),
(339, 1, 'LOGOUT', 'User 123456 logout', '2025-12-16 03:04:39'),
(340, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-16 03:04:44'),
(341, 2, 'UPDATE DATA DIRI', 'User 000001 update data', '2025-12-16 03:05:02'),
(342, 2, 'LOGOUT', 'User 000001 logout', '2025-12-16 03:05:09'),
(343, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-16 03:05:14'),
(344, 1, 'LOGOUT', 'User 123456 logout', '2025-12-16 03:05:35'),
(345, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-16 03:05:40'),
(346, 2, 'LOGOUT', 'User 000001 logout', '2025-12-16 03:05:42'),
(347, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-16 03:05:48'),
(348, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 0 sukses, 2 gagal.', '2025-12-16 03:06:46'),
(349, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 1 sukses, 1 gagal.', '2025-12-16 03:12:42'),
(350, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 0 sukses, 50 gagal.', '2025-12-16 03:58:21'),
(351, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 51 sukses, 0 gagal.', '2025-12-16 04:17:40'),
(352, 1, 'EXPORT MAIN DATA', 'Admin export main data ke Excel: Main_Data_Export_2025-12-16_041810.xlsx', '2025-12-16 04:18:10'),
(353, 1, 'LOGOUT', 'User 123456 logout', '2025-12-16 04:21:11'),
(354, 2, 'LOGIN', 'User 000001 berhasil login', '2025-12-16 04:21:16'),
(355, 2, 'UPDATE DATA DIRI', 'User 000001 update data', '2025-12-16 04:21:33'),
(356, 2, 'LOGOUT', 'User 000001 logout', '2025-12-16 04:21:37'),
(357, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-16 04:21:46'),
(358, 1, 'LOGOUT', 'User 123456 logout', '2025-12-16 04:24:06'),
(359, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-16 04:28:22'),
(360, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-16 17:35:18'),
(361, 1, 'LOGOUT', 'User 123456 logout', '2025-12-17 05:34:09'),
(362, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-17 05:40:12'),
(363, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 0 sukses. Created Users: 10', '2025-12-17 05:42:42'),
(364, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 51 sukses, 0 gagal.', '2025-12-17 05:43:20'),
(365, 1, 'LOGOUT', 'User 123456 logout', '2025-12-17 05:53:13'),
(366, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-17 06:00:11'),
(367, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 0 sukses. Created Users: 50', '2025-12-17 06:00:49'),
(368, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 0 sukses. Failed: 51', '2025-12-17 06:14:48'),
(369, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 49 sukses. Failed: 2', '2025-12-17 06:16:45'),
(370, 1, 'IMPORT MAIN DATA', 'Admin import excel main_data: 50 sukses. Failed: 1', '2025-12-17 06:18:34'),
(371, 1, 'LOGOUT', 'User 123456 logout', '2025-12-17 06:21:53'),
(372, 28, 'LOGIN', 'User 11930074710470 berhasil login', '2025-12-17 06:22:19'),
(373, 28, 'LOGOUT', 'User 11930074710470 logout', '2025-12-17 06:22:32'),
(374, 28, 'LOGIN', 'User 11930074710470 berhasil login', '2025-12-17 06:22:49'),
(375, 28, 'LOGOUT', 'User 11930074710470 logout', '2025-12-17 06:23:19'),
(376, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-17 06:23:24'),
(377, 1, 'LOGOUT', 'User 123456 logout', '2025-12-17 06:24:11'),
(378, 1, 'LOGIN', 'User 123456 berhasil login', '2025-12-17 06:29:10'),
(379, 1, 'LOGOUT', 'User 123456 logout', '2025-12-17 06:29:49'),
(380, 39, 'LOGIN', 'User 19250/P berhasil login', '2025-12-17 06:30:07'),
(381, 39, 'LOGOUT', 'User 19250/P logout', '2025-12-17 06:30:14');

-- --------------------------------------------------------

--
-- Table structure for table `korp`
--

CREATE TABLE `korp` (
  `KORPSID` varchar(2) NOT NULL,
  `SEBUTAN` varchar(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `korp`
--

INSERT INTO `korp` (`KORPSID`, `SEBUTAN`) VALUES
('12', 'P'),
('13', 'Pnb'),
('22', 'T'),
('23', 'Nav'),
('32', 'E'),
('33', 'Tek'),
('42', 'S'),
('43', 'Lek'),
('52', 'MAR'),
('53', 'Kal'),
('62', 'K'),
('63', 'Adm'),
('72', 'KH'),
('73', 'Kes'),
('82', 'PM'),
('83', 'Pas'),
('93', 'Sus'),
('A1', 'Inf'),
('A3', 'Pom'),
('B1', 'Kav'),
('C1', 'Arm'),
('D1', 'Arh'),
('E1', 'Czi'),
('F1', 'Cpm'),
('G1', 'Cba'),
('H1', 'CHK'),
('K1', 'Ckm'),
('M1', 'Cpl'),
('N1', 'Chb'),
('P1', 'Caj'),
('Q1', 'Cku'),
('R1', 'Ctp'),
('X1', 'TIT'),
('Y1', 'CPN'),
('Z1', 'TNI');

-- --------------------------------------------------------

--
-- Table structure for table `main_data`
--

CREATE TABLE `main_data` (
  `id` int NOT NULL,
  `nrp` varchar(20) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `korp` varchar(2) DEFAULT NULL,
  `pangkat` varchar(5) DEFAULT NULL,
  `matra` int DEFAULT NULL,
  `kd_satker` varchar(5) DEFAULT NULL,
  `alamat` text,
  `nik` char(16) DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `no_kep` varchar(20) DEFAULT NULL,
  `no_sprint` varchar(20) DEFAULT NULL,
  `kd_gender` char(1) DEFAULT NULL,
  `satker_lama` varchar(100) DEFAULT NULL,
  `no_kep_lama` varchar(20) DEFAULT NULL,
  `no_sprint_lama` varchar(20) DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  `tmt_kep` date DEFAULT NULL,
  `tmt_sprint` date DEFAULT NULL,
  `tmt_kep_lama` date DEFAULT NULL,
  `tmt_sprint_lama` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `main_data`
--

INSERT INTO `main_data` (`id`, `nrp`, `nama`, `tempat_lahir`, `tanggal_lahir`, `korp`, `pangkat`, `matra`, `kd_satker`, `alamat`, `nik`, `no_hp`, `no_kep`, `no_sprint`, `kd_gender`, `satker_lama`, `no_kep_lama`, `no_sprint_lama`, `foto_profil`, `tmt_kep`, `tmt_sprint`, `tmt_kep_lama`, `tmt_sprint_lama`) VALUES
(107, '9598/P', 'YOOS SURYONO HADI', NULL, '1990-01-01', 'C1', '83', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'D01', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(108, '11930074710470', 'ZULKIFLI', 'PANGKAJENE', NULL, NULL, '83', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D01', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(109, '31010467990582', 'AFRIANTO', NULL, NULL, NULL, '54', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(110, '101528', 'AAN ENDRIYANTO', NULL, NULL, NULL, '53', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(111, '31040612820685', 'YUSMAN SUDARSO', NULL, NULL, NULL, '53', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(112, '31060314570885', 'MOKHAMAD HAMIM', NULL, NULL, NULL, '53', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(113, '31090039820387', 'SYAHRUL HIDAYAT', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(114, '196902211994031009', 'SLAMET DIRYANTO', NULL, NULL, NULL, '33', 0, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(115, '11050017110170', 'M AFFAN HARIYANTO', NULL, NULL, NULL, '81', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(116, '11950057540372', 'UNWI DANURYANTO, S.E.', NULL, NULL, NULL, '81', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(117, '535091', 'FAUZI RAHMAN', NULL, NULL, NULL, '73', 3, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(118, '21960234080276', 'DWIJO WANTORO, S.Kom', NULL, NULL, NULL, '72', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(119, '19250/P', 'REZA ARENTAMA', NULL, NULL, NULL, '72', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(120, '31110039130691', 'RIKO JUNIKIA S', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(121, '522743', 'AGUNG BUDI S.', NULL, NULL, NULL, '73', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D04', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(122, '15815/P', 'MOHAMMAD ZEIN', NULL, NULL, NULL, '73', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D04', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(123, '15830/P', 'RIANTO AGUNG GUNAWAN', 'PALEMBANG', NULL, NULL, '81', 2, NULL, 'JL. KESTURI NO 47 AEK HABIL SIBOLGA', '7171052707680001', '081260321427', NULL, NULL, 'L', 'D04', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(124, '603974', 'RUSMAN', 'PATI', NULL, NULL, '81', 1, NULL, 'JLN.KENOKO F-14 RT.04 RW.10 KEL.GELANGAN KEC. MAGELANG TENGAH JAWA TENGAH', NULL, NULL, NULL, NULL, 'L', 'D04', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(125, '31110400970691', 'RIAN AKBAR PRATAMA', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(126, '31110195051288', 'ISMAIL', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(127, '31110316740892', 'AGUS HARI BEKTI', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(128, '31110592790589', 'ARWANTO', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(129, '31110595430989', 'DEDEK SUSANTO', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(130, '31110597581289', 'SANGGRA RIZKY ARDIANSYAH', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(131, '118257', 'RIZKI REZSA', NULL, NULL, NULL, '51', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(132, '31120002720590', 'ISKANDAR ZULKARNAIN', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(133, '31120064021092', 'OKTARIANSYAH', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(134, '31120101960790', 'FENDI FUAD SUTADI', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(135, '31120123680593', 'ARIF NAWAWI', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(136, '31120133661290', 'IVAN AGUS TARMUJI', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(137, '31120193301090', 'HERFANTO', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(138, '31120246860792', 'AHMAD SABARUDDIN', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(139, '31140245280695', 'TRIYUDHA BAGUS AGUNG S', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(140, '31140280590995', 'NUR AKHSAN HAMZAH', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(141, '31140287840592', 'RUSTAN', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(142, '30621', 'SULENDRA, S.H', 'BLITAR', NULL, NULL, '83', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'B11', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(143, '31140287920793', 'MUH ASYARI HIDAYAT', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(144, '31140288000494', 'ASHAR', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(145, '31140288260595', 'KARMAN', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(146, '8350/P', 'BAMBANG SUGIARTO, SE', NULL, NULL, NULL, '91', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(147, '31000375910479', 'ALI ERSAN', NULL, NULL, NULL, '61', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D19', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(148, '31010853751180', 'UMARUDIN', NULL, NULL, NULL, '61', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D19', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(149, '12792/P', 'I KETUT SUNARBA', NULL, NULL, NULL, '82', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(150, '21970014290375', 'DWI KUSUMA HADI LAKSONO', 'BANDUNG', NULL, NULL, '72', 1, NULL, 'KOMPLEK INKOPAD BLOK M 15 NO 3 PARUNG KAB BOGOR', NULL, NULL, NULL, NULL, 'L', 'C03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(151, '31960124661274', 'DIDIK SUMARSONO', 'GROBOGAN', NULL, NULL, '62', 1, NULL, 'GG. PEMBINA 1 RT 01/01 NO 9', NULL, '081220009494', NULL, NULL, 'L', 'C03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(152, '31090088820288', 'AHMAD YUSUF', 'JEMBER', NULL, NULL, '52', 1, NULL, 'CIANGSANA GUNUNG PUTERI BOGOR JAWA BARAT', '3201010602880006', '082114125835', NULL, NULL, 'L', 'C03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(153, '11970020641071', 'M CHOIRUN,S.E.,M.Hum', NULL, NULL, NULL, '81', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(154, '31930562570672', 'HIDAYAT', NULL, NULL, NULL, '62', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D20', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(155, '520226', 'WAWAN GUNAWAN', NULL, NULL, NULL, '61', 3, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D20', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(156, '9818/P', 'EKO WAHYONO, SE', NULL, '1990-01-02', NULL, '83', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'D01', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `matra`
--

CREATE TABLE `matra` (
  `MTR` int NOT NULL,
  `Nama` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `matra`
--

INSERT INTO `matra` (`MTR`, `Nama`) VALUES
(0, 'PNS'),
(1, 'TNI AD'),
(2, 'TNI AL'),
(3, 'TNI AU');

-- --------------------------------------------------------

--
-- Table structure for table `pangkat`
--

CREATE TABLE `pangkat` (
  `kd_pkt` varchar(5) NOT NULL,
  `sebutan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pangkat`
--

INSERT INTO `pangkat` (`kd_pkt`, `sebutan`) VALUES
('11', 'I/A'),
('12', 'I/B'),
('13', 'I/C'),
('14', 'I/D'),
('21', 'II/A'),
('22', 'II/B'),
('23', 'II/C'),
('24', 'II/D'),
('31', 'III/A'),
('32', 'III/B'),
('33', 'III/C'),
('34', 'III/D'),
('41', 'IV/A'),
('42', 'IV/B'),
('43', 'IV/C'),
('44', 'IV/D'),
('45', 'IV/E'),
('51', 'Prada'),
('52', 'Pratu'),
('53', 'Praka'),
('54', 'Kopda'),
('55', 'Koptu'),
('56', 'Kopka'),
('61', 'Serda'),
('62', 'Sertu'),
('63', 'Serka'),
('64', 'Serma'),
('65', 'Pelda'),
('66', 'Peltu'),
('67', 'CAPA'),
('71', 'Letda'),
('72', 'Lettu'),
('73', 'Kapten'),
('81', 'Mayor'),
('82', 'Letkol'),
('83', 'Kolonel'),
('91', 'Brigjen TNI'),
('92', 'Mayjen TNI'),
('93', 'Letjen TNI'),
('94', 'Jenderal TNI');

-- --------------------------------------------------------

--
-- Table structure for table `personel`
--

CREATE TABLE `personel` (
  `id` int NOT NULL,
  `nrp` char(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `nama` varchar(100) NOT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `korp` varchar(2) DEFAULT NULL,
  `pangkat` varchar(5) DEFAULT NULL,
  `matra` int DEFAULT NULL,
  `kd_satker` varchar(5) DEFAULT NULL,
  `alamat` text,
  `nik` char(16) DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `no_kep` varchar(20) DEFAULT NULL,
  `no_sprint` varchar(20) DEFAULT NULL,
  `kd_gender` char(1) DEFAULT NULL,
  `satker_lama` varchar(100) DEFAULT NULL,
  `no_kep_lama` varchar(20) DEFAULT NULL,
  `no_sprint_lama` varchar(20) DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  `tmt_kep` date DEFAULT NULL,
  `tmt_sprint` date DEFAULT NULL,
  `tmt_kep_lama` date DEFAULT NULL,
  `tmt_sprint_lama` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `personel`
--

INSERT INTO `personel` (`id`, `nrp`, `nama`, `tempat_lahir`, `tanggal_lahir`, `korp`, `pangkat`, `matra`, `kd_satker`, `alamat`, `nik`, `no_hp`, `no_kep`, `no_sprint`, `kd_gender`, `satker_lama`, `no_kep_lama`, `no_sprint_lama`, `foto_profil`, `tmt_kep`, `tmt_sprint`, `tmt_kep_lama`, `tmt_sprint_lama`) VALUES
(1, '000001', 'ARTHURITO LIANDO SIMANJUNTAK', 'Jakarta', '1998-05-03', 'C1', '72', 1, 'D13', 'Jl Dahlan Raya No 46, Harjamukti, Cimanggis, Depok', '3175051410031001', '089682564616', NULL, NULL, 'L', 'Balog TNI', NULL, NULL, '000001_1761762188.jpg', NULL, NULL, NULL, NULL),
(3, '000002', 'RYAN DWI KURNIAWAN', 'Bogor', '1999-10-27', 'E1', '45', 1, 'D13', 'jl cileungsi', '3219011237183012', '081221714167', NULL, NULL, 'L', 'D05', NULL, NULL, '000002_1759724695.jpg', NULL, NULL, NULL, NULL),
(4, '000003', 'ADITYA PRATAMA', 'Padang', '2000-02-20', '62', '73', 2, 'D13', 'Jl raya AL Jatimakmur', '3275012312312312', '085778606564', NULL, NULL, 'L', 'C06', NULL, NULL, '000003_1759724288.jpg', NULL, NULL, NULL, NULL),
(14, '9598/P', 'YOOS SURYONO HADI', NULL, '1990-01-01', 'C1', '83', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'D01', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(16, '11930074710470', 'ZULKIFLI', 'PANGKAJENE', NULL, NULL, '83', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D01', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(17, '31010467990582', 'AFRIANTO', NULL, NULL, NULL, '54', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(18, '101528', 'AAN ENDRIYANTO', NULL, NULL, NULL, '53', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(19, '31040612820685', 'YUSMAN SUDARSO', NULL, NULL, NULL, '53', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(20, '31060314570885', 'MOKHAMAD HAMIM', NULL, NULL, NULL, '53', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(21, '31090039820387', 'SYAHRUL HIDAYAT', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(22, '196902211994031009', 'SLAMET DIRYANTO', NULL, NULL, NULL, '33', 0, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(23, '11050017110170', 'M AFFAN HARIYANTO', NULL, NULL, NULL, '81', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(24, '11950057540372', 'UNWI DANURYANTO, S.E.', NULL, NULL, NULL, '81', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(25, '535091', 'FAUZI RAHMAN', NULL, NULL, NULL, '73', 3, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(26, '21960234080276', 'DWIJO WANTORO, S.Kom', NULL, NULL, NULL, '72', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(27, '19250/P', 'REZA ARENTAMA', NULL, NULL, NULL, '72', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(28, '31110039130691', 'RIKO JUNIKIA S', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(29, '522743', 'AGUNG BUDI S.', NULL, NULL, NULL, '73', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D04', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(30, '15815/P', 'MOHAMMAD ZEIN', NULL, NULL, NULL, '73', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D04', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(31, '15830/P', 'RIANTO AGUNG GUNAWAN', 'PALEMBANG', NULL, NULL, '81', 2, NULL, 'JL. KESTURI NO 47 AEK HABIL SIBOLGA', '7171052707680001', '081260321427', NULL, NULL, 'L', 'D04', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(32, '603974', 'RUSMAN', 'PATI', NULL, NULL, '81', 1, NULL, 'JLN.KENOKO F-14 RT.04 RW.10 KEL.GELANGAN KEC. MAGELANG TENGAH JAWA TENGAH', NULL, NULL, NULL, NULL, 'L', 'D04', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(33, '31110400970691', 'RIAN AKBAR PRATAMA', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(34, '31110195051288', 'ISMAIL', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(35, '31110316740892', 'AGUS HARI BEKTI', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(36, '31110592790589', 'ARWANTO', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(37, '31110595430989', 'DEDEK SUSANTO', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(38, '31110597581289', 'SANGGRA RIZKY ARDIANSYAH', NULL, NULL, NULL, '52', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(39, '118257', 'RIZKI REZSA', NULL, NULL, NULL, '51', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(40, '31120002720590', 'ISKANDAR ZULKARNAIN', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(41, '31120064021092', 'OKTARIANSYAH', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(42, '31120101960790', 'FENDI FUAD SUTADI', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(43, '31120123680593', 'ARIF NAWAWI', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(44, '31120133661290', 'IVAN AGUS TARMUJI', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(45, '31120193301090', 'HERFANTO', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(46, '31120246860792', 'AHMAD SABARUDDIN', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(47, '31140245280695', 'TRIYUDHA BAGUS AGUNG S', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(48, '31140280590995', 'NUR AKHSAN HAMZAH', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(49, '31140287840592', 'RUSTAN', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(50, '30621', 'SULENDRA, S.H', 'BLITAR', NULL, NULL, '83', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'B11', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(51, '31140287920793', 'MUH ASYARI HIDAYAT', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(52, '31140288000494', 'ASHAR', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(53, '31140288260595', 'KARMAN', NULL, NULL, NULL, '51', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D05', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(54, '8350/P', 'BAMBANG SUGIARTO, SE', NULL, NULL, NULL, '91', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(55, '31000375910479', 'ALI ERSAN', NULL, NULL, NULL, '61', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D19', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(56, '31010853751180', 'UMARUDIN', NULL, NULL, NULL, '61', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D19', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(57, '12792/P', 'I KETUT SUNARBA', NULL, NULL, NULL, '82', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D09', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(58, '21970014290375', 'DWI KUSUMA HADI LAKSONO', 'BANDUNG', NULL, NULL, '72', 1, NULL, 'KOMPLEK INKOPAD BLOK M 15 NO 3 PARUNG KAB BOGOR', NULL, NULL, NULL, NULL, 'L', 'C03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(59, '31960124661274', 'DIDIK SUMARSONO', 'GROBOGAN', NULL, NULL, '62', 1, NULL, 'GG. PEMBINA 1 RT 01/01 NO 9', NULL, '081220009494', NULL, NULL, 'L', 'C03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(60, '31090088820288', 'AHMAD YUSUF', 'JEMBER', NULL, NULL, '52', 1, NULL, 'CIANGSANA GUNUNG PUTERI BOGOR JAWA BARAT', '3201010602880006', '082114125835', NULL, NULL, 'L', 'C03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(61, '11970020641071', 'M CHOIRUN,S.E.,M.Hum', NULL, NULL, NULL, '81', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D03', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(62, '31930562570672', 'HIDAYAT', NULL, NULL, NULL, '62', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D20', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(63, '520226', 'WAWAN GUNAWAN', NULL, NULL, NULL, '61', 3, NULL, NULL, NULL, NULL, NULL, NULL, 'L', 'D20', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(64, '9818/P', 'EKO WAHYONO, SE', NULL, '1990-01-02', NULL, '83', 2, 'D13', NULL, NULL, NULL, NULL, NULL, 'L', 'D01', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

--
-- Triggers `personel`
--
DELIMITER $$
CREATE TRIGGER `personel_after_insert` AFTER INSERT ON `personel` FOR EACH ROW BEGIN
    -- Cek apakah data sudah ada di main_data
    IF NOT EXISTS (SELECT 1 FROM main_data WHERE nrp = NEW.nrp) THEN
        -- Insert data baru ke main_data
        INSERT INTO main_data (
            nrp, nama, nik, kd_gender, 
            tempat_lahir, tanggal_lahir,
            pangkat, korp, matra, kd_satker,
            satker_lama, no_kep_lama, tmt_kep_lama, 
            no_sprint_lama, tmt_sprint_lama,
            no_kep, tmt_kep, no_sprint, tmt_sprint,
            alamat, no_hp, foto_profil
        ) VALUES (
            NEW.nrp, NEW.nama, NEW.nik, NEW.kd_gender,
            NEW.tempat_lahir, NEW.tanggal_lahir,
            NEW.pangkat, NEW.korp, NEW.matra, NEW.kd_satker,
            NEW.satker_lama, NEW.no_kep_lama, NEW.tmt_kep_lama,
            NEW.no_sprint_lama, NEW.tmt_sprint_lama,
            NEW.no_kep, NEW.tmt_kep, NEW.no_sprint, NEW.tmt_sprint,
            NEW.alamat, NEW.no_hp, NEW.foto_profil
        );
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `personel_after_update` AFTER UPDATE ON `personel` FOR EACH ROW BEGIN
    -- Update data di main_data jika ada
    UPDATE main_data SET
        nama = NEW.nama,
        nik = NEW.nik,
        kd_gender = NEW.kd_gender,
        tempat_lahir = NEW.tempat_lahir,
        tanggal_lahir = NEW.tanggal_lahir,
        pangkat = NEW.pangkat,
        korp = NEW.korp,
        matra = NEW.matra,
        kd_satker = NEW.kd_satker,
        satker_lama = NEW.satker_lama,
        no_kep_lama = NEW.no_kep_lama,
        tmt_kep_lama = NEW.tmt_kep_lama,
        no_sprint_lama = NEW.no_sprint_lama,
        tmt_sprint_lama = NEW.tmt_sprint_lama,
        no_kep = NEW.no_kep,
        tmt_kep = NEW.tmt_kep,
        no_sprint = NEW.no_sprint,
        tmt_sprint = NEW.tmt_sprint,
        alamat = NEW.alamat,
        no_hp = NEW.no_hp,
        foto_profil = NEW.foto_profil
    WHERE nrp = NEW.nrp;
    
    -- Jika data belum ada di main_data, insert baru
    IF ROW_COUNT() = 0 THEN
        INSERT INTO main_data (
            nrp, nama, nik, kd_gender, 
            tempat_lahir, tanggal_lahir,
            pangkat, korp, matra, kd_satker,
            satker_lama, no_kep_lama, tmt_kep_lama, 
            no_sprint_lama, tmt_sprint_lama,
            no_kep, tmt_kep, no_sprint, tmt_sprint,
            alamat, no_hp, foto_profil
        ) VALUES (
            NEW.nrp, NEW.nama, NEW.nik, NEW.kd_gender,
            NEW.tempat_lahir, NEW.tanggal_lahir,
            NEW.pangkat, NEW.korp, NEW.matra, NEW.kd_satker,
            NEW.satker_lama, NEW.no_kep_lama, NEW.tmt_kep_lama,
            NEW.no_sprint_lama, NEW.tmt_sprint_lama,
            NEW.no_kep, NEW.tmt_kep, NEW.no_sprint, NEW.tmt_sprint,
            NEW.alamat, NEW.no_hp, NEW.foto_profil
        );
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `satker`
--

CREATE TABLE `satker` (
  `kd_satker` varchar(5) NOT NULL,
  `nama_satker` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `satker`
--

INSERT INTO `satker` (`kd_satker`, `nama_satker`) VALUES
('A00', 'SMIN PANGLIMA TNI'),
('A01', 'SMIN WAPANG TNI'),
('B01', 'SMIN KASUNG TNI'),
('B02', 'ITJEN TNI'),
('B03', 'STAF AHLI TNI'),
('B04', 'SRENUM TNI'),
('B05', 'SINTEL TNI'),
('B06', 'SOPS TNI'),
('B07', 'SPERS TNI'),
('B08', 'SLOG TNI'),
('B09', 'STER TNI'),
('B10', 'SKOMLEK TNI'),
('B11', 'PUSPOM TNI'),
('B12', 'PUSMINPERS TNI'),
('C01', 'SATKOMLEK TNI'),
('C02', 'PUSDALOPS TNI'),
('C03', 'SETUM TNI'),
('C04', 'DENMA MABES TNI'),
('C05', 'PUSJASPERMILDAS'),
('C06', 'KOOPSSUS TNI'),
('C07', 'PUS RB TNI'),
('C08', 'PUSPI TNI'),
('D01', 'SESKO TNI'),
('D02', 'KODIKLAT TNI'),
('D03', 'AKADEMI TNI'),
('D04', 'BAIS TNI'),
('D05', 'PASPAMPRES'),
('D06', 'BABINKUM TNI'),
('D07', 'PUSPEN TNI'),
('D08', 'PUSKES TNI'),
('D10', 'PUSBINTAL TNI'),
('D11', 'PUSKU TNI'),
('D12', 'PUSJARAH TNI'),
('D13', 'PUSINFOLAHTA TNI'),
('D14', 'PMPP TNI'),
('D15', 'PUSJIANGSTRALITBANG TNI'),
('D16', 'PUSKERSIN TNI'),
('D17', 'SATSIBER TNI'),
('D18', 'PUSINFOMAR'),
('D19', 'KOGARTAP I/JKT'),
('D20', 'KOGARTAP II/BDG'),
('D21', 'KOGARTAP III/SBY'),
('D22', 'KOGABWILHAN I'),
('D23', 'KOGABWILHAN II'),
('D24', 'KOGABWILHAN III'),
('D25', 'PUSADA TNI'),
('D26', 'BALOG TNI');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `nrp` char(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nrp`, `password`, `role`) VALUES
(1, '123456', '$2y$10$anPDSC5ximN0LYplAu6FquHAQFUzVJG.89.pI.J1qUvicbweiCwda', 'admin'),
(2, '000001', '$2y$10$anPDSC5ximN0LYplAu6FquHAQFUzVJG.89.pI.J1qUvicbweiCwda', 'user'),
(3, '000002', '$2y$10$anPDSC5ximN0LYplAu6FquHAQFUzVJG.89.pI.J1qUvicbweiCwda', 'user'),
(4, '000003', '$2y$10$/69MTLJzdmDgFMHj8aEW2eDPr8eya20c64vkldjM2s6nmK0NPVT.u', 'user'),
(26, '9598/P', '$2y$10$rpw7K6oEJ1uGSBjMRyOFa.7jgURxuJvBw9qOBE6Oj0fNfOyCUnpyC', 'user'),
(27, '9818/P', '$2y$10$5/KDqH82GJx1TqZU00kWuO0nGtRAiXSSC838s.eWGHXGYqf7ESDCC', 'user'),
(28, '11930074710470', '$2y$10$3WGfczUNQ.xIQcxUXZX29e8sapi8paButd9hbLWAo6Bs5QFbh/pbq', 'user'),
(29, '31010467990582', '$2y$10$9wdrAGxLQvI5n3Rs0jr3MeM2CS7buK/3tAHC1BLkcNQ40ahf5fUoa', 'user'),
(30, '101528', '$2y$10$6W8p4rcc9e19g8OKLF9HD.VG7FAC0Tzd4sOctx/.pWRk5V163RTNW', 'user'),
(31, '31040612820685', '$2y$10$OTkt9t0XoFiBRE2ZQAP2euH58Fd04HCFEnNj7s6Dd81Cg44TbzUzS', 'user'),
(32, '31060314570885', '$2y$10$2w19MEKSmjLYIi9VmFdHRukLroBu4iwn4eIhbkn.lrVCuk2DJDG.q', 'user'),
(33, '31090039820387', '$2y$10$SWakF8ktUx4pZF3F8H9KsuZkEOWE4/Y/bFxymHr51DexsESTlKfqm', 'user'),
(34, '196902211994031009', '$2y$10$KfHv4qg.5Ug7/9IkRxYjEuaCHmdDMJncfzMpti2tFn8jnk4pO90CO', 'user'),
(35, '11050017110170', '$2y$10$eG7rldvStgVpZEn7UaMybe73BjhCFhhsB2up9IDbfWbMgkToGLc5C', 'user'),
(36, '11950057540372', '$2y$10$rZr1x4r4oRMOZsbAVvGKi..sFbvWt6OL6lVVeds300zUGy.6Qed5i', 'user'),
(37, '535091', '$2y$10$mT5Apj.R6AKJx8BlsZQQAuTqJX42kXdGG0rLPPbAID27Ia15c2X1m', 'user'),
(38, '21960234080276', '$2y$10$M5KjsJgG2pTJMwHPvXEuhu313vMs2FIK4sMoNwqdrUyh69HZAeN.e', 'user'),
(39, '19250/P', '$2y$10$0ucxKH8VdQ8o.1KolTS0tOd1L.TpDABtRPdZ1KefXZ/RgqZkkXE06', 'user'),
(40, '31110039130691', '$2y$10$ETGNhFchnWza9NvDwnGpAefDEV1PuIov/to22j/ezZTYhR6quIYtq', 'user'),
(41, '522743', '$2y$10$7WXczHrp.tfIlU3Ps4keneS47oJ/9pyz8xSAjfx5VcMITVVmnOhLW', 'user'),
(42, '15815/P', '$2y$10$56OBXVxGDcNZ3VkRuL79UO9pW4j9CP5fwqM4v3PUYM0JeAkzdgmxa', 'user'),
(43, '15830/P', '$2y$10$prh.ifvbq.TShzKnAi/bjuNndely42evJ7ygaHXSTiO8vTyjcGDO.', 'user'),
(44, '603974', '$2y$10$KyH3GT3AFiooSEctwMjcE.sxC5gMpNOTxZaIIPa8kUrdZ0FElY9iO', 'user'),
(45, '31110400970691', '$2y$10$gZWb3M/Ho42kk3s9kQo5luqsTOCaP5TkCt1NPWvQ.YuCHiI721kTy', 'user'),
(46, '31110195051288', '$2y$10$CrLkwbFvHmNA8QPo9W8Bte/TUDlPBFQ6CQLd6kEva3JoqcLEsR0u6', 'user'),
(47, '31110316740892', '$2y$10$h.v8mSyGHB79/X8YBmQIWOh/PhXlrSkoPX7OA8ESIWna64bhwVZvm', 'user'),
(48, '31110592790589', '$2y$10$FVs6nsVVAC6mLMwT9obTGeTBWFmrQLi4PH70034VS.vT7E5AkJgHu', 'user'),
(49, '31110595430989', '$2y$10$TlxdIN7Vbk1RVB3Bq0j2vuKmRSXKxkZrtCN4WXzJ1gQAuEYA0QnGm', 'user'),
(50, '31110597581289', '$2y$10$qD8nhqaemKbVXCY6LKnbseOb.uKjIABVLt12bBRL3gsD9a/ZdKp6K', 'user'),
(51, '118257', '$2y$10$/whkHUhqoWGj.c710gwlVu0b9agqiV2.N7bhJO.EDDopIHjp1CNa6', 'user'),
(52, '31120002720590', '$2y$10$rkftrc3.VLonKrxMTdMpKOlSyv.nLathJ.RRJTeoaEnYhR5bMP.6G', 'user'),
(53, '31120064021092', '$2y$10$518YuIeNyEQUF/6HHdZoRenlyFSZLNLTE/vmMD0Kc4dG/.U8.24Be', 'user'),
(54, '31120101960790', '$2y$10$yMAoJXdhHMI5IGZ6lbmgjeiuSYYx8TIFV2r/Xz0NQGgf14.wD8DJy', 'user'),
(55, '31120123680593', '$2y$10$T9jVBqlvBryrZNipRJkr5uV1IDu0/YBVZ51JH5BqbKiUfmF1603CC', 'user'),
(56, '31120133661290', '$2y$10$BIYhrzWgwZGNGq9ZDTjzGOXEq.1Ho/9bp7p8hg3JY0fz2jJ1.msEi', 'user'),
(57, '31120193301090', '$2y$10$4qMBO345325Nn.cYXBXkkOaOoZEKpcvBrp66HOZ.xN6yvHhDkFfrC', 'user'),
(58, '31120246860792', '$2y$10$L.Net7QgjvG/1uS5Q.t2ceQNfaGheSsKtct1LEEQsQ7jxaeIN3XC.', 'user'),
(59, '31140245280695', '$2y$10$LlaXjDVU.q/AXVb1YWGF.etHCONYXkRZSm0MYWMOF1wrjZGHE1bNq', 'user'),
(60, '31140280590995', '$2y$10$oMVuEu7osDIAEcV2Gm32YejoPyp9vsiJn4rrywfqNmHaeD7Bs9CVS', 'user'),
(61, '31140287840592', '$2y$10$ZOgbssH1V2XdKmVyYLl5FOHQBGy7gnIEzwNgSXBA3cvuO76hcWxAu', 'user'),
(62, '30621', '$2y$10$VdNfDjAXPoNKuTMYkmWPs.GQ.Esyg0f6MALTDuSPOM54h68zAFi3i', 'user'),
(63, '31140287920793', '$2y$10$PhNTleCoi2R1d8YQVivDOuCiVbG5i53At92pemnscnR.3GHUwkwj.', 'user'),
(64, '31140288000494', '$2y$10$lCDk5C0C1P.f.ItMg2Dsd.DWjoWePDwF42fvfqZGBxd7CNjo7YcAe', 'user'),
(65, '31140288260595', '$2y$10$8mm2Hw1FWWxCwcCKk5s3d.YRDhjoleRX1jKIwFSWZ73o6cOyuABRK', 'user'),
(66, '8350/P', '$2y$10$TL7RLpv01mRWkormVxq8IOiHHne1r8YtWtBKb6jSTuubQJRjjjWHK', 'user'),
(67, '31000375910479', '$2y$10$fMHY8X1HmJBMf2i3kOXq4uFcSiI/sSsrTefvWkFmdYlg.oq4keQrK', 'user'),
(68, '31010853751180', '$2y$10$Ir4G1H832zs7BpPz8LWt4eQ6tvkzSFENbB7BNDGC/AY1nlL7i4Hp.', 'user'),
(69, '12792/P', '$2y$10$4abJbAQMFgDQ.52sbyBmwOjV9MiIh5vMDqYj43CKJMzyylF/FgzSO', 'user'),
(70, '21970014290375', '$2y$10$CrnBp8yKMMAkNjM9Hv8Qa.93s8.UPAGFWt2YlYa4F9.iS0/Mnqugq', 'user'),
(71, '31960124661274', '$2y$10$PgL/L0W4qVjlPKzZ7PpyFuj3w8/NHlg7hMaQ.1zijS1FKI3zZCYpK', 'user'),
(72, '31090088820288', '$2y$10$FI3IYDOUMoK41l7SrFB4QOtqHmKDRIyxd2vTB0334LbDg8z7W6ED6', 'user'),
(73, '11970020641071', '$2y$10$vTbSc2HSEWILDI1dB3wYmeYiOpgcsKDKY5TQ1hmZrrAa.nw6OhhWG', 'user'),
(74, '31930562570672', '$2y$10$fVUNx6RMv6KX9O9xtcgi0.O0TiZWcvIOgjYNNbQ8KDA9u1lXZy8jm', 'user'),
(75, '520226', '$2y$10$IHLR5nfoWWe.Ei7SfEUSGuUKHacNOt1mZ9G2fdT27CMrfgJflyIZy', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `gender`
--
ALTER TABLE `gender`
  ADD PRIMARY KEY (`kd_gender`);

--
-- Indexes for table `history_log`
--
ALTER TABLE `history_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `korp`
--
ALTER TABLE `korp`
  ADD PRIMARY KEY (`KORPSID`);

--
-- Indexes for table `main_data`
--
ALTER TABLE `main_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `matra`
--
ALTER TABLE `matra`
  ADD PRIMARY KEY (`MTR`);

--
-- Indexes for table `pangkat`
--
ALTER TABLE `pangkat`
  ADD PRIMARY KEY (`kd_pkt`);

--
-- Indexes for table `personel`
--
ALTER TABLE `personel`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nrp` (`nrp`),
  ADD KEY `korp` (`korp`),
  ADD KEY `pangkat` (`pangkat`),
  ADD KEY `matra` (`matra`),
  ADD KEY `satker` (`kd_satker`),
  ADD KEY `fk_personel_gender` (`kd_gender`);

--
-- Indexes for table `satker`
--
ALTER TABLE `satker`
  ADD PRIMARY KEY (`kd_satker`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nrp` (`nrp`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `history_log`
--
ALTER TABLE `history_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=382;

--
-- AUTO_INCREMENT for table `main_data`
--
ALTER TABLE `main_data`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=157;

--
-- AUTO_INCREMENT for table `personel`
--
ALTER TABLE `personel`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `history_log`
--
ALTER TABLE `history_log`
  ADD CONSTRAINT `history_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `personel`
--
ALTER TABLE `personel`
  ADD CONSTRAINT `fk_personel_gender` FOREIGN KEY (`kd_gender`) REFERENCES `gender` (`kd_gender`),
  ADD CONSTRAINT `personel_ibfk_1` FOREIGN KEY (`nrp`) REFERENCES `users` (`nrp`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `personel_ibfk_2` FOREIGN KEY (`korp`) REFERENCES `korp` (`KORPSID`),
  ADD CONSTRAINT `personel_ibfk_3` FOREIGN KEY (`pangkat`) REFERENCES `pangkat` (`kd_pkt`),
  ADD CONSTRAINT `personel_ibfk_4` FOREIGN KEY (`matra`) REFERENCES `matra` (`MTR`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
