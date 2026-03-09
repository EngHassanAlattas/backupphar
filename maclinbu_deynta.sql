-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Feb 16, 2026 at 06:39 AM
-- Server version: 10.11.15-MariaDB-cll-lve
-- PHP Version: 8.4.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `maclinbu_deynta`
--

-- --------------------------------------------------------

--
-- Table structure for table `blocked_ips`
--

CREATE TABLE `blocked_ips` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(50) DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `blocked_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `buugga_deynta`
--

CREATE TABLE `buugga_deynta` (
  `id` int(11) NOT NULL,
  `macmiil_id` int(11) DEFAULT NULL,
  `nooca` enum('deyn','bixin') NOT NULL,
  `lacagta` decimal(10,2) NOT NULL,
  `faahfaahin` text DEFAULT NULL,
  `taariikhda` datetime DEFAULT current_timestamp(),
  `is_deleted` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buugga_deynta`
--

INSERT INTO `buugga_deynta` (`id`, `macmiil_id`, `nooca`, `lacagta`, `faahfaahin`, `taariikhda`, `is_deleted`) VALUES
(45, 2, 'deyn', 15.00, 'الباقي من الاوله', '2026-02-01 02:37:07', 0),
(46, 4, 'deyn', 38.00, 'الاوله', '2026-02-01 02:37:29', 0),
(47, 4, 'deyn', 5.50, 'عشاء بيجر ٤ حبات ورز مع السمك', '2026-02-01 02:38:01', 0),
(48, 11, 'deyn', 17.75, 'الاوله', '2026-02-01 02:38:26', 0),
(49, 11, 'deyn', 2.00, 'العيال', '2026-02-01 02:38:35', 0),
(50, 12, 'deyn', 0.80, 'نت', '2026-02-01 02:39:15', 0),
(51, 12, 'deyn', 0.80, 'نت', '2026-02-01 02:39:27', 0),
(52, 12, 'deyn', 0.80, 'نت', '2026-02-01 02:39:39', 0),
(53, 12, 'deyn', 1.25, 'سجاره', '2026-02-01 02:39:50', 0),
(54, 21, 'deyn', 10.00, 'الاوله', '2026-02-01 02:43:57', 0),
(55, 22, 'deyn', 6.50, 'الاوله', '2026-02-01 02:45:00', 0),
(56, 22, 'deyn', 1.50, 'غداء', '2026-02-01 02:45:11', 0),
(57, 9, 'deyn', 7.25, 'الاوله', '2026-02-01 02:45:41', 0),
(58, 9, 'deyn', 1.50, 'عشاء', '2026-02-01 02:45:52', 0),
(59, 1, 'deyn', 31.00, 'سمك', '2026-02-01 02:46:13', 0),
(60, 6, 'deyn', 3.50, 'بيجر', '2026-02-01 02:47:12', 0),
(61, 6, 'deyn', 3.25, 'عشاء', '2026-02-01 02:47:22', 0),
(62, 23, 'deyn', 1.25, 'غداء', '2026-02-01 02:49:53', 0),
(63, 8, 'deyn', 2.50, 'عشاء', '2026-02-01 02:50:25', 0),
(64, 22, 'deyn', 1.50, 'غداء', '2026-02-01 02:51:14', 0),
(65, 5, 'deyn', 2.75, 'غداء', '2026-02-01 02:56:39', 0),
(66, 5, 'deyn', 1.00, 'عشاء', '2026-02-01 02:56:47', 0),
(67, 8, 'deyn', 90.00, 'الاوله من حق المنظمه', '2026-02-01 02:57:57', 0),
(68, 8, 'deyn', 110.50, 'الحساب الاوله', '2026-02-01 02:58:23', 0),
(69, 25, 'deyn', 109.50, 'الحساب الاول', '2026-02-01 03:16:00', 0),
(70, 26, 'deyn', 140.00, 'الاوله', '2026-02-01 03:16:53', 0),
(71, 6, 'deyn', 36.75, 'الحساب الاوله', '2026-02-01 03:18:02', 0),
(72, 29, 'deyn', 26.50, 'الاوله', '2026-02-01 03:23:15', 0),
(73, 30, 'deyn', 60.00, 'الاوله', '2026-02-01 04:13:50', 0),
(74, 30, 'deyn', 6.00, 'جديد', '2026-02-01 04:14:21', 0),
(75, 32, 'deyn', 42.00, 'الاوله', '2026-02-01 04:27:07', 0),
(76, 41, 'deyn', 30.75, 'الاجمالي', '2026-02-01 04:27:55', 0),
(77, 42, 'deyn', 214.00, 'الاوله', '2026-02-01 04:28:29', 0),
(78, 31, 'deyn', 10.75, 'الكل', '2026-02-01 04:29:24', 0),
(79, 7, 'deyn', 21.00, 'الكل', '2026-02-01 04:30:45', 0),
(81, 34, 'deyn', 30.00, 'الاجمالي', '2026-02-01 04:35:51', 0),
(82, 32, 'deyn', 4.50, 'الجمالي', '2026-02-01 04:36:13', 0),
(83, 37, 'deyn', 300.00, 'الاوله', '2026-02-01 04:36:57', 0),
(84, 33, 'deyn', 2.00, 'الاوله', '2026-02-01 04:37:30', 0),
(85, 39, 'deyn', 55.00, 'الاوله', '2026-02-01 04:38:45', 0),
(86, 38, 'deyn', 60.00, 'الاوله', '2026-02-01 04:39:05', 0),
(89, 12, 'deyn', 1.50, 'سجائر', '2026-02-01 12:23:36', 0),
(90, 5, 'deyn', 1.75, 'غداء', '2026-02-01 12:26:52', 0),
(94, 43, 'deyn', 1.00, 'غداء', '2026-02-01 14:03:18', 0),
(95, 25, 'deyn', 2.50, 'غداء', '2026-02-01 15:13:20', 0),
(96, 35, 'deyn', 0.00, 'الاوله', '2026-02-01 18:05:59', 0),
(97, 35, 'deyn', 6.00, 'الاوله', '2026-02-01 18:06:05', 0),
(98, 35, 'bixin', 6.00, 'Evs', '2026-02-01 18:06:40', 0),
(99, 35, 'deyn', 6.00, 'Evs', '2026-02-01 18:07:58', 0),
(100, 7, 'deyn', 5.00, 'كيك', '2026-02-01 19:09:15', 0),
(101, 7, 'deyn', 3.00, 'الاوله', '2026-02-01 20:04:33', 0),
(104, 54, 'deyn', 10.00, 'cash', '2026-02-01 20:43:50', 0),
(105, 55, 'deyn', 15.00, 'الاوله', '2026-02-01 21:11:39', 0),
(107, 6, 'bixin', 43.50, 'Evc', '2026-02-01 22:24:07', 0),
(108, 9, 'deyn', 2.00, 'عشاء', '2026-02-01 22:49:54', 0),
(109, 21, 'deyn', 1.00, 'عصير وكيك', '2026-02-02 02:27:38', 0),
(118, 42, 'deyn', 1.75, 'غداء', '2026-02-02 19:22:35', 0),
(119, 5, 'bixin', 5.50, 'Evc', '2026-02-02 21:12:34', 0),
(120, 5, 'deyn', 3.00, '٢عشاء', '2026-02-02 21:12:53', 0),
(121, 9, 'deyn', 1.50, 'عشاء', '2026-02-02 21:47:09', 0),
(122, 38, 'bixin', 10.00, 'Evc', '2026-02-02 21:59:15', 0),
(123, 11, 'deyn', 0.75, 'امك عشاء', '2026-02-02 23:31:31', 0),
(124, 11, 'bixin', 4.50, 'عاي وانا', '2026-02-02 23:31:56', 0),
(125, 38, 'bixin', 10.00, 'جديد', '2026-02-02 23:32:19', 0),
(126, 38, 'deyn', 10.00, 'جديد', '2026-02-02 23:33:25', 0),
(127, 9, 'deyn', 1.00, 'Qado', '2026-02-03 16:57:01', 0),
(128, 43, 'deyn', 1.00, 'Qado', '2026-02-03 17:08:23', 0),
(129, 12, 'deyn', 0.80, 'نت', '2026-02-03 18:55:58', 0),
(130, 42, 'deyn', 1.75, 'عشاء', '2026-02-03 19:01:04', 0),
(131, 22, 'bixin', 9.50, 'Evc', '2026-02-03 19:06:53', 0),
(132, 5, 'deyn', 1.50, 'عشاء', '2026-02-03 20:30:05', 0),
(133, 12, 'deyn', 1.50, 'سجاره', '2026-02-03 21:16:22', 0),
(134, 69, 'deyn', 1.75, 'عشاء', '2026-02-03 21:34:09', 0),
(135, 69, 'deyn', 1.00, 'سمك', '2026-02-04 12:20:42', 0),
(136, 9, 'deyn', 2.00, 'عشاء', '2026-02-04 12:21:01', 0),
(137, 5, 'deyn', 0.50, 'عصير', '2026-02-04 12:21:28', 0),
(138, 5, 'deyn', 1.75, 'غداء', '2026-02-04 14:28:17', 0),
(139, 71, 'deyn', 2.50, 'الاوله', '2026-02-04 14:29:07', 0),
(140, 71, 'deyn', 2.00, 'دجاج', '2026-02-04 14:29:19', 0),
(141, 12, 'deyn', 1.50, 'سجاره', '2026-02-04 20:21:45', 0),
(142, 12, 'deyn', 1.50, 'سجاره', '2026-02-04 20:21:45', 0),
(143, 12, 'deyn', 0.80, 'نت', '2026-02-04 20:22:10', 0),
(145, 42, 'deyn', 2.00, 'غداء', '2026-02-04 22:03:58', 0),
(146, 74, 'deyn', 2.00, 'الاوله', '2026-02-04 22:04:43', 0),
(147, 74, 'deyn', 2.00, 'الاوله', '2026-02-04 22:04:53', 0),
(148, 74, 'bixin', 2.00, 'Evc', '2026-02-04 22:05:51', 0),
(149, 9, 'deyn', 1.50, 'عشاء', '2026-02-04 22:10:44', 0),
(151, 42, 'bixin', 2.00, 'Evc', '2026-02-04 23:05:43', 0),
(153, 21, 'deyn', 1.50, 'عشاء', '2026-02-04 23:58:17', 0),
(158, 4, 'deyn', 6.00, 'غداء', '2026-02-05 15:02:53', 0),
(159, 9, 'deyn', 1.75, 'غداء', '2026-02-05 15:03:22', 0),
(161, 6, 'deyn', 1.75, 'عشاء', '2026-02-05 20:55:53', 0),
(162, 9, 'deyn', 2.00, 'عشاءامس ب لليل', '2026-02-06 05:39:01', 0),
(163, 22, 'deyn', 0.00, 'غداء', '2026-02-06 13:10:30', 0),
(164, 22, 'deyn', 0.00, 'غداء', '2026-02-06 13:10:30', 0),
(165, 22, 'deyn', 1.50, 'غداء', '2026-02-06 13:10:30', 0),
(166, 2, 'deyn', 3.00, 'بيجر', '2026-02-06 13:15:23', 0),
(167, 35, 'deyn', 1.75, 'غداء', '2026-02-06 16:23:14', 0),
(168, 35, 'deyn', 0.75, 'غداء', '2026-02-06 16:23:19', 0),
(169, 41, 'bixin', 30.00, 'Evc', '2026-02-07 20:48:56', 0),
(170, 8, 'deyn', 3.00, 'عشاء', '2026-02-07 21:45:01', 0),
(171, 8, 'deyn', 1.00, 'بيجر', '2026-02-07 21:45:11', 0),
(172, 5, 'deyn', 4.50, 'غداء', '2026-02-07 23:10:01', 0),
(173, 5, 'bixin', 11.25, 'Evc', '2026-02-07 23:11:21', 0),
(174, 9, 'deyn', 1.75, 'عشاء', '2026-02-07 23:14:00', 0),
(175, 43, 'bixin', 17.00, 'مطروح', '2026-02-08 12:10:42', 0),
(176, 9, 'deyn', 1.25, 'غداء', '2026-02-08 15:18:30', 0),
(177, 3, 'deyn', 3.00, 'عشاء', '2026-02-08 20:29:13', 0),
(178, 3, 'deyn', 1.00, 'بيجر', '2026-02-08 20:29:20', 0),
(179, 3, 'deyn', 1.50, 'بيض وسمك', '2026-02-08 20:29:35', 0),
(180, 9, 'deyn', 2.50, 'غداء شخصين', '2026-02-09 16:38:56', 0),
(181, 4, 'deyn', 4.00, 'بيجر', '2026-02-09 22:05:58', 0),
(182, 6, 'deyn', 4.00, 'عشاء', '2026-02-09 22:29:02', 0),
(183, 22, 'deyn', 1.50, 'عشاء', '2026-02-09 22:29:29', 0),
(184, 9, 'deyn', 1.50, 'عشاء', '2026-02-09 22:29:50', 0),
(185, 12, 'deyn', 10.00, 'قات', '2026-02-10 16:59:41', 0),
(186, 43, 'deyn', 2.00, 'غداء', '2026-02-10 17:00:47', 0),
(187, 9, 'deyn', 1.75, 'عشاء', '2026-02-11 05:49:08', 0),
(188, 5, 'deyn', 1.00, 'غداء', '2026-02-11 12:12:20', 0),
(189, 86, 'deyn', 8.50, 'غداء', '2026-02-11 12:18:22', 0),
(190, 43, 'deyn', 3.00, 'بيجر', '2026-02-11 22:21:27', 0),
(191, 22, 'deyn', 1.50, 'عشاء', '2026-02-11 22:21:47', 0),
(192, 55, 'bixin', 15.00, 'Evc', '2026-02-11 22:30:34', 0),
(193, 9, 'deyn', 1.75, 'عشاء', '2026-02-11 22:31:08', 0),
(194, 8, 'deyn', 2.50, 'غداء', '2026-02-12 15:28:42', 0),
(195, 8, 'deyn', 2.00, 'غداء', '2026-02-12 15:28:52', 0),
(196, 9, 'deyn', 1.75, 'غداء', '2026-02-12 15:29:25', 0),
(197, 38, 'bixin', 10.00, 'Evc', '2026-02-12 15:30:12', 0),
(198, 69, 'deyn', 4.00, 'عشاء', '2026-02-12 21:30:03', 0),
(199, 12, 'deyn', 1.50, 'سجاره', '2026-02-12 22:43:03', 0),
(200, 12, 'deyn', 20.00, 'كاش', '2026-02-12 22:43:13', 0),
(201, 22, 'deyn', 1.75, 'غداء', '2026-02-13 20:39:13', 0),
(202, 22, 'deyn', 1.00, 'عشاء', '2026-02-13 20:39:27', 0),
(203, 9, 'deyn', 2.00, 'Caaho', '2026-02-13 20:56:47', 0),
(204, 34, 'bixin', 30.00, 'Evc', '2026-02-13 21:05:12', 0),
(205, 34, 'deyn', 4.75, 'غداء', '2026-02-13 21:05:40', 0),
(206, 43, 'deyn', 2.00, 'غداء', '2026-02-14 13:29:23', 0),
(207, 41, 'deyn', 1.75, 'غداء', '2026-02-14 13:30:56', 0),
(208, 41, 'deyn', 1.50, 'عشاء', '2026-02-14 13:31:19', 0),
(209, 12, 'deyn', 3.00, 'كاش سجاره', '2026-02-14 13:32:35', 0),
(210, 2, 'deyn', 4.00, 'باقي', '2026-02-14 13:33:01', 0),
(211, 4, 'deyn', 4.00, 'سمك', '2026-02-14 13:33:29', 0),
(212, 4, 'deyn', 1.50, 'عشاء', '2026-02-14 13:33:37', 0),
(213, 8, 'deyn', 1.75, 'عشاء', '2026-02-14 13:50:26', 0),
(214, 8, 'deyn', 5.00, 'غداء', '2026-02-14 14:10:06', 0),
(215, 5, 'deyn', 1.75, 'غداء', '2026-02-15 12:17:25', 0),
(216, 5, 'deyn', 1.75, 'غداء', '2026-02-15 12:31:02', 0),
(217, 34, 'deyn', 2.75, 'عشاء', '2026-02-15 12:32:10', 0),
(218, 12, 'deyn', 2.25, 'سجاره مع نت', '2026-02-15 12:32:52', 0),
(219, 8, 'deyn', 1.75, 'غداء', '2026-02-15 12:54:39', 0),
(220, 41, 'deyn', 2.00, 'غداء', '2026-02-15 14:54:59', 0),
(221, 74, 'deyn', 1.00, 'عشاء', '2026-02-15 20:35:01', 0);

-- --------------------------------------------------------

--
-- Table structure for table `creditors`
--

CREATE TABLE `creditors` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `total_debt` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `creditors`
--

INSERT INTO `creditors` (`id`, `name`, `phone`, `total_debt`) VALUES
(12, 'مختار', '0616256565', 6655.00),
(15, 'شيخ عمر', '061 7611372', 1650.00),
(17, 'صاحب الرز عبدالله', '+252 61 5030263', 294.00),
(21, 'صاحب السمك', '062714155', 18.00),
(22, 'نور الشبس', '0615137043', 0.00),
(23, 'الجعص الدكان', '0618444379', 600.00),
(24, 'خالد عبد القادر', '0617023009', 70.50);

-- --------------------------------------------------------

--
-- Table structure for table `debts`
--

CREATE TABLE `debts` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `food_details` text DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT 0.00,
  `paid_amount` decimal(10,2) DEFAULT 0.00,
  `due_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `debt_history`
--

CREATE TABLE `debt_history` (
  `id` int(11) NOT NULL,
  `creditor_id` int(11) DEFAULT NULL,
  `type` enum('qaaday','bixiyey') DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `debt_history`
--

INSERT INTO `debt_history` (`id`, `creditor_id`, `type`, `amount`, `note`, `created_at`) VALUES
(16, 12, 'qaaday', 6800.00, 'Evc', '2026-02-01 19:59:27'),
(21, 12, 'bixiyey', 29.00, '0617904680', '2026-02-01 23:15:00'),
(23, 12, 'bixiyey', 29.00, '0616256565', '2026-02-02 10:25:46'),
(24, 22, 'qaaday', 10.00, 'لحم', '2026-02-02 15:34:49'),
(25, 15, 'bixiyey', 200.00, 'Evc', '2026-02-02 17:13:22'),
(26, 17, 'qaaday', 294.00, 'باقي من الحساب الاول', '2026-02-02 21:31:06'),
(27, 23, 'qaaday', 600.00, 'باقي من الاوله', '2026-02-02 21:32:42'),
(28, 21, 'bixiyey', 40.00, 'Edhp', '2026-02-02 21:33:59'),
(29, 21, 'qaaday', 61.50, 'سمك', '2026-02-02 21:35:01'),
(30, 24, 'qaaday', 47.00, 'سمك تونه', '2026-02-02 21:37:22'),
(31, 24, 'qaaday', 23.50, 'سمك تونه', '2026-02-02 21:37:41'),
(32, 12, 'bixiyey', 29.00, 'Evc', '2026-02-03 14:05:44'),
(33, 22, 'qaaday', 10.00, 'لحم', '2026-02-03 14:37:47'),
(34, 15, 'bixiyey', 400.00, 'الاوله', '2026-02-03 17:58:36'),
(35, 15, 'qaaday', 2250.00, 'الطاقه الشمسيه', '2026-02-03 17:59:40'),
(36, 21, 'qaaday', 27.00, 'جديد', '2026-02-04 09:24:48'),
(37, 21, 'bixiyey', 2.50, 'جديد', '2026-02-04 09:25:11'),
(39, 22, 'qaaday', 20.00, 'لحم', '2026-02-05 11:24:15'),
(40, 12, 'bixiyey', 29.00, 'Evc', '2026-02-05 17:52:31'),
(41, 12, 'bixiyey', 29.00, 'Evc', '2026-02-05 17:52:54'),
(42, 21, 'bixiyey', 30.00, 'Evc', '2026-02-05 17:54:32'),
(43, 22, 'bixiyey', 40.00, 'Evc', '2026-02-06 02:40:20'),
(44, 21, 'bixiyey', 25.00, 'Evc', '2026-02-06 02:40:48'),
(45, 21, 'qaaday', 27.00, 'امس', '2026-02-06 02:41:37');

-- --------------------------------------------------------

--
-- Table structure for table `login_logs`
--

CREATE TABLE `login_logs` (
  `id` int(11) NOT NULL,
  `user_name` varchar(50) DEFAULT NULL,
  `device_info` text DEFAULT NULL,
  `ip_address` varchar(50) DEFAULT NULL,
  `login_time` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `login_logs`
--

INSERT INTO `login_logs` (`id`, `user_name`, `device_info`, `ip_address`, `login_time`) VALUES
(1, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 10:59:36'),
(2, 'Xasan', 'iPhone', '192.145.170.161', '2026-02-05 10:59:59'),
(3, 'Xasan', 'iPhone', '192.145.170.161', '2026-02-05 11:11:43'),
(4, 'Naser', 'Android Mobile', '192.145.174.57', '2026-02-05 11:11:52'),
(5, 'Naser', 'Android Mobile', '192.145.174.57', '2026-02-05 11:25:35'),
(6, 'Naser', 'Android Mobile', '192.145.174.57', '2026-02-05 11:25:48'),
(7, 'Naser', 'Android Mobile', '192.145.174.57', '2026-02-05 11:25:49'),
(8, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 11:36:41'),
(9, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 11:49:53'),
(10, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 11:55:12'),
(11, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 12:02:27'),
(12, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 12:03:19'),
(13, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 12:04:51'),
(14, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 12:05:42'),
(15, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 12:06:24'),
(16, 'Xasan', 'iPhone', '192.145.170.161', '2026-02-05 12:08:05'),
(17, 'Xasan', 'iPhone', '192.145.170.161', '2026-02-05 12:08:08'),
(18, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 12:13:45'),
(19, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 12:15:47'),
(20, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 12:17:31'),
(21, 'Naser', 'Android Mobile', '192.145.174.57', '2026-02-05 12:26:24'),
(22, 'Xasan', 'Windows PC', '192.145.170.161', '2026-02-05 12:32:56'),
(23, 'Xasan', 'iPhone', '192.145.170.161', '2026-02-05 12:41:58'),
(24, 'Xasan', 'iPhone', '192.145.170.161', '2026-02-05 12:46:25'),
(25, 'Xasan', 'iPhone', '192.145.168.63', '2026-02-05 15:18:16'),
(26, 'xasan', 'iPhone', '192.145.168.63', '2026-02-05 15:20:31'),
(27, 'Xasan', 'iPhone', '192.145.168.63', '2026-02-05 15:20:55'),
(28, 'xasan', 'iPhone', '192.145.168.63', '2026-02-05 15:21:22'),
(29, 'xasan', 'iPhone', '192.145.168.63', '2026-02-05 15:21:47'),
(30, 'Xasan', 'iPhone', '192.145.168.63', '2026-02-05 15:21:58'),
(31, 'Xasan', 'iPhone', '192.145.168.63', '2026-02-05 15:37:31'),
(32, 'Naser', 'Android Mobile', '192.145.174.57', '2026-02-05 17:48:10'),
(33, 'Naser', 'Android Mobile', '102.68.19.38', '2026-02-06 02:38:39'),
(34, 'Xasan', 'iPhone', '192.145.168.168', '2026-02-06 05:40:47'),
(35, 'Xasan', 'Windows PC', '192.145.168.168', '2026-02-06 07:42:25'),
(36, 'Xasan', 'Windows PC', '192.145.168.168', '2026-02-06 07:42:56'),
(37, 'Naser', 'Android Mobile', '192.145.174.249', '2026-02-06 10:04:23'),
(38, 'Naser', 'Android Mobile', '192.145.174.249', '2026-02-06 10:04:23'),
(39, 'Naser', 'Android Mobile', '192.145.174.249', '2026-02-06 10:04:23'),
(40, 'Naser', 'Android Mobile', '192.145.174.249', '2026-02-06 10:09:13'),
(41, 'Naser', 'Android Mobile', '192.145.174.249', '2026-02-06 10:09:13'),
(42, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:30:59'),
(43, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:30:59'),
(44, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:30:59'),
(45, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:30:59'),
(46, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:30:59'),
(47, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:31:12'),
(48, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:31:13'),
(49, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:31:30'),
(50, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:31:30'),
(51, 'muqtaar', 'iPhone', '192.145.175.96', '2026-02-06 10:33:16'),
(52, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:33:19'),
(53, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:33:19'),
(54, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:33:26'),
(55, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 10:33:26'),
(56, 'Xasan', 'iPhone', '192.145.168.168', '2026-02-06 10:42:46'),
(57, 'Xasan', 'iPhone', '192.145.168.168', '2026-02-06 10:43:33'),
(58, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 13:21:47'),
(59, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-06 13:24:48'),
(60, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 17:47:22'),
(61, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 17:47:32'),
(62, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 17:47:32'),
(63, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 17:47:32'),
(64, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 17:47:46'),
(65, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 17:47:48'),
(66, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 17:47:48'),
(67, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 17:47:51'),
(68, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 17:47:51'),
(69, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 20:09:02'),
(70, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 20:09:02'),
(71, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 20:09:02'),
(72, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 20:09:02'),
(73, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 20:09:02'),
(74, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 20:09:02'),
(75, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 20:09:02'),
(76, 'Naser', 'Android Mobile', '192.145.175.224', '2026-02-07 20:09:02'),
(77, 'Naser', 'Android Mobile', '192.145.175.213', '2026-02-08 09:10:08'),
(78, 'Naser', 'Android Mobile', '192.145.175.213', '2026-02-08 15:34:07'),
(79, 'Naser', 'Android Mobile', '192.145.175.145', '2026-02-09 13:37:56'),
(80, 'Xasan', 'Windows PC', '192.145.168.34', '2026-02-09 16:45:51'),
(81, 'Xasan', 'Windows PC', '192.145.168.34', '2026-02-09 16:46:21'),
(82, 'Naser', 'Android Mobile', '192.145.174.187', '2026-02-09 19:05:30'),
(83, 'Naser', 'Android Mobile', '102.68.19.34', '2026-02-10 09:10:38'),
(84, 'Naser', 'Android Mobile', '102.68.19.34', '2026-02-10 09:10:38'),
(85, 'Naser', 'Android Mobile', '102.68.19.34', '2026-02-10 09:11:12'),
(86, 'Naser', 'Android Mobile', '192.145.175.152', '2026-02-10 13:58:55'),
(87, 'Naser', 'Android Mobile', '192.145.174.174', '2026-02-11 02:48:11'),
(88, 'Naser', 'Android Mobile', '192.145.174.174', '2026-02-11 09:11:42'),
(89, 'Naser', 'Android Mobile', '192.145.174.174', '2026-02-11 13:46:35'),
(90, 'Naser', 'Android Mobile', '192.145.174.174', '2026-02-11 13:46:36'),
(91, 'Naser', 'Android Mobile', '192.145.174.174', '2026-02-11 19:21:03'),
(92, 'Xasan', 'iPhone', '41.78.74.78', '2026-02-11 20:54:53'),
(93, 'Xasan', 'iPhone', '41.78.74.78', '2026-02-11 20:54:54'),
(94, 'Naser', 'Android Mobile', '102.68.16.71', '2026-02-12 10:23:05'),
(95, 'Naser', 'Android Mobile', '102.68.16.41', '2026-02-12 12:27:42'),
(96, 'Naser', 'Android Mobile', '192.145.174.34', '2026-02-12 18:29:07'),
(97, 'Naser', 'Android Mobile', '192.145.174.34', '2026-02-13 17:38:40'),
(98, 'Xasan', 'iPhone', '192.145.174.188', '2026-02-13 17:44:25'),
(99, 'Xasan', 'iPhone', '192.145.174.188', '2026-02-13 17:44:26'),
(100, 'Mustapha', 'Android Mobile', '192.145.175.130', '2026-02-13 17:55:25'),
(101, 'Xasan', 'iPhone', '192.145.174.188', '2026-02-13 18:03:41'),
(102, 'Xasan', 'iPhone', '192.145.174.188', '2026-02-13 18:08:13'),
(103, 'Xasan', 'iPhone', '192.145.170.167', '2026-02-14 10:07:48'),
(104, 'Naser', 'Android Mobile', '102.68.16.36', '2026-02-14 10:28:53'),
(105, 'Naser', 'Android Mobile', '192.145.174.48', '2026-02-15 09:16:48'),
(106, 'Xasan', 'iPhone', '192.145.170.161', '2026-02-15 12:24:27'),
(107, 'Naser', 'Android Mobile', '192.145.174.48', '2026-02-15 17:31:35'),
(108, 'Xasan', 'iPhone', '192.145.168.42', '2026-02-15 17:58:57'),
(109, 'Xasan', 'iPhone', '192.145.168.42', '2026-02-15 17:58:57'),
(110, 'xasan', 'iPhone', '192.145.168.42', '2026-02-15 18:01:17'),
(111, 'Xasan', 'iPhone', '192.145.168.48', '2026-02-16 06:35:07'),
(112, 'Xasan', 'iPhone', '192.145.168.48', '2026-02-16 06:35:07');

-- --------------------------------------------------------

--
-- Table structure for table `maaliyad`
--

CREATE TABLE `maaliyad` (
  `id` int(11) NOT NULL,
  `nooca` enum('income','expense') NOT NULL,
  `lacagta` decimal(10,2) NOT NULL,
  `faahfaahin` varchar(255) NOT NULL,
  `taariikhda` datetime DEFAULT current_timestamp(),
  `is_deleted` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `maaliyad`
--

INSERT INTO `maaliyad` (`id`, `nooca`, `lacagta`, `faahfaahin`, `taariikhda`, `is_deleted`) VALUES
(42, 'expense', 29.00, 'مختار', '2026-02-02 00:00:00', 0),
(43, 'expense', 20.00, 'صاحب القمامه', '2026-02-02 00:00:00', 0),
(44, 'expense', 47.00, 'مقاضي', '2026-02-02 00:00:00', 0),
(45, 'expense', 10.00, 'جواهر', '2026-02-02 00:00:00', 0),
(46, 'expense', 8.00, 'علي', '2026-02-02 00:00:00', 0),
(47, 'expense', 34.00, 'صاحب البيض', '2026-02-02 00:00:00', 0),
(48, 'expense', 3.50, 'محمد العامل', '2026-02-02 00:00:00', 0),
(49, 'expense', 200.00, 'شيخ عمر', '2026-02-02 00:00:00', 0),
(50, 'expense', 3.00, 'حق الجارش حق المتور', '2026-02-03 00:00:00', 0),
(51, 'expense', 50.00, 'حق الغاز ', '2026-02-03 00:00:00', 0),
(52, 'expense', 40.00, 'سمك حمر وين', '2026-02-03 00:00:00', 0),
(53, 'expense', 3.00, 'زيت', '2026-02-03 00:00:00', 0),
(54, 'expense', 0.50, 'نظارع', '2026-02-03 00:00:00', 0),
(55, 'expense', 1.50, 'غداء', '2026-02-03 00:00:00', 0),
(56, 'expense', 29.00, 'مختار', '2026-02-03 00:00:00', 0),
(57, 'expense', 8.00, 'علي', '2026-02-03 00:00:00', 0),
(58, 'expense', 27.00, 'زيت', '2026-02-03 00:00:00', 0),
(59, 'expense', 8.00, 'موز', '2026-02-03 00:00:00', 0),
(60, 'expense', 10.00, 'جواهر', '2026-02-03 00:00:00', 0),
(61, 'expense', 60.00, 'ثلج', '2026-02-03 00:00:00', 0),
(62, 'expense', 40.00, 'سمك', '2026-02-04 00:00:00', 0),
(63, 'expense', 2.00, 'متور +خل', '2026-02-04 00:00:00', 0),
(64, 'expense', 49.00, 'رز', '2026-02-05 00:00:00', 0),
(65, 'expense', 2.00, 'مانجوا', '2026-02-05 00:00:00', 0),
(66, 'expense', 40.00, 'نور لحم', '2026-02-05 00:00:00', 0),
(67, 'expense', 10.00, 'جواهر', '2026-02-05 00:00:00', 0),
(68, 'expense', 29.00, 'مختار', '2026-02-05 00:00:00', 0),
(69, 'expense', 8.00, 'علي', '2026-02-05 00:00:00', 0),
(70, 'expense', 35.00, '.....', '2026-02-05 00:00:00', 0);

-- --------------------------------------------------------

--
-- Table structure for table `macaamiisha`
--

CREATE TABLE `macaamiisha` (
  `id` int(11) NOT NULL,
  `magaca` varchar(100) NOT NULL,
  `telefanka` varchar(20) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `taariikhda_diiwaanka` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT 0,
  `otp_code` varchar(10) DEFAULT NULL,
  `is_deleted` int(11) DEFAULT 0,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `macaamiisha`
--

INSERT INTO `macaamiisha` (`id`, `magaca`, `telefanka`, `password`, `taariikhda_diiwaanka`, `status`, `otp_code`, `is_deleted`, `deleted_at`) VALUES
(1, 'فيصل عمبر', '0615521424', '615521424', '2026-02-01 00:09:00', 0, NULL, 0, NULL),
(2, 'الجعص صاحب فيصل', '0615536579', NULL, '2026-02-01 00:09:00', 0, NULL, 0, NULL),
(3, 'فيصل الدكتور', '0617522672', NULL, '2026-02-01 00:10:00', 0, NULL, 0, NULL),
(4, 'عبدالله دمعه', '0612203040', '1991', '2026-02-01 00:11:00', 0, NULL, 0, NULL),
(5, 'احمد معلم', '0615387174', '4803kk', '2026-02-01 00:12:00', 0, NULL, 0, NULL),
(6, 'الدكتور يوسف', '0616787763', '1234567', '2026-02-01 00:13:00', 0, NULL, 0, NULL),
(7, 'شكري', '06151701016', NULL, '2026-02-01 02:20:00', 0, NULL, 0, NULL),
(8, 'ايلانا', '0618472000', NULL, '2026-02-01 02:24:00', 0, NULL, 0, NULL),
(9, 'عبد الغني', '0615690033', '1234', '2026-02-01 02:25:00', 0, NULL, 0, NULL),
(10, 'طاهر', '0615572549', NULL, '2026-02-01 02:26:00', 0, NULL, 1, '2026-02-12 21:29:34'),
(11, 'ويقلاى', '0615964448', NULL, '2026-02-01 02:29:00', 0, NULL, 0, NULL),
(12, 'ابوكر الياس', '0618651041', NULL, '2026-02-01 02:32:00', 0, NULL, 0, NULL),
(21, 'يوسف صاحب عسير', '0617527042', NULL, '2026-01-31 23:43:40', 0, NULL, 0, NULL),
(22, 'ابراهيم فيقوا', '772136225', NULL, '2026-01-31 23:44:31', 0, NULL, 0, NULL),
(23, 'عبد الرحمن الجصعي', '0615532465', NULL, '2026-01-31 23:49:15', 0, NULL, 0, NULL),
(25, 'خالد برفسور', '061', NULL, '2026-02-01 00:15:13', 0, NULL, 0, NULL),
(26, 'عباس', '0619035189', NULL, '2026-02-01 00:16:38', 0, NULL, 0, NULL),
(29, 'عمر', '61', '1020', '2026-02-01 00:22:55', 0, NULL, 0, NULL),
(30, 'عبد الرزاق', '', NULL, '2026-02-01 04:01:00', 0, NULL, 0, NULL),
(31, 'بران', '', NULL, '2026-02-01 04:24:00', 0, NULL, 0, NULL),
(32, 'علي الدكان', '614688811', '1122', '2026-02-01 04:25:00', 0, NULL, 0, NULL),
(33, 'حسن الدكان', '', NULL, '2026-02-01 04:31:00', 0, NULL, 0, NULL),
(34, 'عسير الدكان', '', NULL, '2026-02-01 04:35:00', 0, NULL, 0, NULL),
(35, 'علي الجعص', '', NULL, '2026-02-01 04:39:00', 0, NULL, 0, NULL),
(36, 'جراد', '', NULL, '2026-02-01 04:41:00', 0, NULL, 0, NULL),
(37, 'عمر تاك', '', NULL, '2026-02-01 04:43:00', 0, NULL, 0, NULL),
(38, 'زكريا ابو لحيه', '', NULL, '2026-02-01 04:46:00', 0, NULL, 0, NULL),
(39, 'سعيد', '', NULL, '2026-02-01 04:50:00', 0, NULL, 0, NULL),
(41, 'عكاشا', '61XXXXXXX', NULL, '2026-02-01 01:16:01', 0, NULL, 0, NULL),
(42, 'الجعص الدكان', '618444379', NULL, '2026-02-01 01:24:11', 0, NULL, 0, NULL),
(43, 'عيالك حافده', '61XXXXXXX', NULL, '2026-02-01 01:29:32', 0, NULL, 0, NULL),
(54, 'احمد محمد', '613690366', NULL, '2026-02-01 10:44:28', 0, NULL, 0, NULL),
(55, 'نوكد', '615593579', NULL, '2026-02-01 18:09:58', 0, NULL, 0, NULL),
(60, 'زيلع', '617926845', NULL, '2026-02-02 10:02:51', 0, NULL, 0, NULL),
(69, 'طاهر', '615572549', NULL, '2026-02-03 18:33:53', 0, NULL, 0, NULL),
(71, 'صدام ادم لات', '616108232', NULL, '2026-02-04 11:28:48', 0, NULL, 0, NULL),
(74, 'حسن الدكان', '618070895', '444379@@', '2026-02-04 19:04:25', 0, NULL, 0, NULL),
(86, 'محمود', '615513907', NULL, '2026-02-11 09:17:15', 0, NULL, 0, NULL),
(87, 'حسن بيلا', '615435825', NULL, '2026-02-12 18:58:08', 0, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `my_debts`
--

CREATE TABLE `my_debts` (
  `id` int(11) NOT NULL,
  `nooca` enum('deyn','bixin') NOT NULL,
  `lacagta` decimal(10,2) NOT NULL,
  `faahfaahin` varchar(255) NOT NULL,
  `taariikhda` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `setting_key` varchar(50) NOT NULL,
  `setting_value` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`setting_key`, `setting_value`) VALUES
('privacy_password', '1234');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','staff') DEFAULT 'staff',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`, `status`) VALUES
(1, 'Naser', '613517328', 'admin', '2026-02-01 12:45:15', 'active'),
(2, 'Xasan', '2526', 'admin', '2026-02-02 12:30:49', 'active'),
(4, 'xasan', '2526', 'staff', '2026-02-02 12:38:41', 'active'),
(5, 'muqtaar', '1234', 'staff', '2026-02-02 12:46:37', 'active'),
(6, 'Mustapha', '123', 'admin', '2026-02-13 17:46:38', 'blocked');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_haraaga`
-- (See below for the actual view)
--
CREATE TABLE `view_haraaga` (
`macmiil_id` int(11)
,`magaca` varchar(100)
,`telefanka` varchar(20)
,`wadarta_deynta` decimal(32,2)
,`wadarta_bixinta` decimal(32,2)
,`haraaga_hadda` decimal(33,2)
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `blocked_ips`
--
ALTER TABLE `blocked_ips`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip_address` (`ip_address`);

--
-- Indexes for table `buugga_deynta`
--
ALTER TABLE `buugga_deynta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_buugga_deleted` (`is_deleted`),
  ADD KEY `idx_macmiil_id` (`macmiil_id`);

--
-- Indexes for table `creditors`
--
ALTER TABLE `creditors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `debt_history`
--
ALTER TABLE `debt_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `creditor_id` (`creditor_id`);

--
-- Indexes for table `login_logs`
--
ALTER TABLE `login_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `maaliyad`
--
ALTER TABLE `maaliyad`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `macaamiisha`
--
ALTER TABLE `macaamiisha`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_macaamiisha_deleted` (`is_deleted`),
  ADD KEY `idx_magaca` (`magaca`);

--
-- Indexes for table `my_debts`
--
ALTER TABLE `my_debts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `blocked_ips`
--
ALTER TABLE `blocked_ips`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `buugga_deynta`
--
ALTER TABLE `buugga_deynta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=222;

--
-- AUTO_INCREMENT for table `creditors`
--
ALTER TABLE `creditors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `debt_history`
--
ALTER TABLE `debt_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `login_logs`
--
ALTER TABLE `login_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

--
-- AUTO_INCREMENT for table `maaliyad`
--
ALTER TABLE `maaliyad`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `macaamiisha`
--
ALTER TABLE `macaamiisha`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT for table `my_debts`
--
ALTER TABLE `my_debts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

-- --------------------------------------------------------

--
-- Structure for view `view_haraaga`
--
DROP TABLE IF EXISTS `view_haraaga`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_haraaga`  AS SELECT `m`.`id` AS `macmiil_id`, `m`.`magaca` AS `magaca`, `m`.`telefanka` AS `telefanka`, sum(case when `b`.`nooca` = 'deyn' then `b`.`lacagta` else 0 end) AS `wadarta_deynta`, sum(case when `b`.`nooca` = 'bixin' then `b`.`lacagta` else 0 end) AS `wadarta_bixinta`, sum(case when `b`.`nooca` = 'deyn' then `b`.`lacagta` else 0 end) - sum(case when `b`.`nooca` = 'bixin' then `b`.`lacagta` else 0 end) AS `haraaga_hadda` FROM (`macaamiisha` `m` left join `buugga_deynta` `b` on(`m`.`id` = `b`.`macmiil_id`)) GROUP BY `m`.`id` ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `debt_history`
--
ALTER TABLE `debt_history`
  ADD CONSTRAINT `debt_history_ibfk_1` FOREIGN KEY (`creditor_id`) REFERENCES `creditors` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
