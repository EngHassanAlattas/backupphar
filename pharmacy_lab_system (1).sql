-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 09, 2026 at 03:26 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pharmacy_lab_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `debts`
--

CREATE TABLE `debts` (
  `id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `pharmacy_id` int(11) NOT NULL DEFAULT 1,
  `amount` decimal(10,2) NOT NULL,
  `balance` decimal(10,2) NOT NULL,
  `total_debt` decimal(10,2) NOT NULL,
  `remaining_amount` decimal(10,2) NOT NULL,
  `debt_details` text DEFAULT NULL,
  `status` enum('Pending','Paid') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `debts`
--

INSERT INTO `debts` (`id`, `sale_id`, `patient_id`, `pharmacy_id`, `amount`, `balance`, `total_debt`, `remaining_amount`, `debt_details`, `status`, `created_at`) VALUES
(49, 49, 74, 8, 0.00, 0.00, 13.00, 12.00, '1 COUGH ($12.00) + Lab: MALARIA', 'Pending', '2026-03-09 08:59:25'),
(50, 94, 74, 8, 0.00, 0.00, 12.00, 12.00, '1x COUGH ($12.00)', 'Pending', '2026-03-09 09:09:37'),
(51, 50, 74, 8, 0.00, 0.00, 13.00, 13.00, '', 'Pending', '2026-03-09 09:33:31'),
(52, 53, 75, 8, 0.00, 0.00, 13.00, 13.00, '1x COUGH + Lab: MALARIA', 'Pending', '2026-03-09 09:53:03'),
(53, 54, 75, 8, 0.00, 0.00, 13.00, 13.00, '1x COUGH + Lab: MALARIA', 'Pending', '2026-03-09 09:54:02'),
(54, 56, 76, 8, 0.00, 0.00, 13.00, 13.00, '1x COUGH', 'Pending', '2026-03-09 13:38:19');

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` int(11) NOT NULL,
  `pharmacy_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `expense_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `pharmacy_id`, `user_id`, `category`, `amount`, `description`, `expense_date`, `created_at`) VALUES
(1, 8, 12, 'Kale', 11.00, 'cu', '2026-03-09', '2026-03-09 10:05:52');

-- --------------------------------------------------------

--
-- Table structure for table `hero_slides`
--

CREATE TABLE `hero_slides` (
  `id` int(11) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `title` varchar(200) DEFAULT NULL,
  `subtitle` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hero_slides`
--

INSERT INTO `hero_slides` (`id`, `image_url`, `title`, `subtitle`) VALUES
(1, 'https://images.unsplash.com/photo-1576091160550-2173dba999ef', 'Maamul Casri Ah', 'Shaybaadhkaaga hadda wuxuu ku jiraa gacantaada.'),
(2, 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae', 'Daryeelka Bukaanka', 'Fududeey dhamaan adeegyada caafimaad ee aad bixiso.');

-- --------------------------------------------------------

--
-- Table structure for table `lab_categories`
--

CREATE TABLE `lab_categories` (
  `cat_id` int(11) NOT NULL,
  `pharmacy_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_categories`
--

INSERT INTO `lab_categories` (`cat_id`, `pharmacy_id`, `category_name`) VALUES
(11, 8, 'A');

-- --------------------------------------------------------

--
-- Table structure for table `lab_reports`
--

CREATE TABLE `lab_reports` (
  `id` int(11) NOT NULL,
  `pharmacy_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `test_result` varchar(255) DEFAULT NULL,
  `lab_notes` text DEFAULT NULL,
  `status` enum('Pending','Completed') DEFAULT 'Pending',
  `note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `payment_status` enum('Paid','Unpaid') DEFAULT 'Unpaid'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_reports`
--

INSERT INTO `lab_reports` (`id`, `pharmacy_id`, `patient_id`, `test_id`, `test_result`, `lab_notes`, `status`, `note`, `created_at`, `updated_at`, `payment_status`) VALUES
(57, 8, 74, 19, 'Positive', '', '', NULL, '2026-03-02 17:19:47', '2026-03-02 17:23:46', 'Paid'),
(58, 8, 74, 19, 'Positive', '', '', NULL, '2026-03-08 17:19:11', '2026-03-08 17:19:47', 'Paid'),
(59, 8, 74, 19, 'Negative', '', '', NULL, '2026-03-09 08:58:34', '2026-03-09 11:50:45', 'Paid'),
(60, 8, 74, 19, 'Positive', '', '', NULL, '2026-03-09 09:27:06', '2026-03-09 09:27:26', 'Unpaid'),
(61, 8, 75, 19, 'Positive', '', '', NULL, '2026-03-09 09:49:35', '2026-03-09 09:49:52', 'Unpaid'),
(62, 8, 75, 19, 'Negative', '', '', NULL, '2026-03-09 09:50:47', '2026-03-09 09:51:20', 'Unpaid'),
(63, 8, 75, 19, 'Positive', '', '', NULL, '2026-03-09 09:52:17', '2026-03-09 09:52:53', 'Unpaid'),
(64, 8, 75, 19, 'Positive', '', '', NULL, '2026-03-09 09:53:31', '2026-03-09 09:53:50', 'Unpaid'),
(65, 8, 76, 19, 'Positive', '', '', NULL, '2026-03-09 09:57:37', '2026-03-09 13:35:50', 'Unpaid');

-- --------------------------------------------------------

--
-- Table structure for table `lab_tests`
--

CREATE TABLE `lab_tests` (
  `id` int(11) NOT NULL,
  `pharmacy_id` int(11) NOT NULL,
  `lab_categories` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `test_name` varchar(255) NOT NULL,
  `test_price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_tests`
--

INSERT INTO `lab_tests` (`id`, `pharmacy_id`, `lab_categories`, `category_id`, `test_name`, `test_price`, `description`, `created_at`) VALUES
(19, 8, 0, 11, 'MALARIA', 1.00, '', '2026-03-02 17:17:03');

-- --------------------------------------------------------

--
-- Table structure for table `medicines`
--

CREATE TABLE `medicines` (
  `id` int(11) NOT NULL,
  `pharmacy_id` int(11) NOT NULL,
  `medicine_name` varchar(100) NOT NULL,
  `image` varchar(255) DEFAULT 'default_medicine.png',
  `category` varchar(50) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `cost_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `price` decimal(10,2) NOT NULL,
  `expiry_date` date NOT NULL,
  `low_stock_alert` int(11) DEFAULT 10
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medicines`
--

INSERT INTO `medicines` (`id`, `pharmacy_id`, `medicine_name`, `image`, `category`, `quantity`, `cost_price`, `price`, `expiry_date`, `low_stock_alert`) VALUES
(19, 8, 'COUGH', '1772385961_cough-relief-syrup.jpg', 'Syrup', 7, 10.00, 12.00, '2026-03-20', 1),
(20, 8, 'provides ', 'default.png', 'Syrup', 8, 1.00, 3.00, '2026-04-01', 2);

-- --------------------------------------------------------

--
-- Table structure for table `medicine_instructions`
--

CREATE TABLE `medicine_instructions` (
  `id` int(11) NOT NULL,
  `instruction_text` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medicine_instructions`
--

INSERT INTO `medicine_instructions` (`id`, `instruction_text`) VALUES
(1, '1x1 Habeenkii'),
(2, '1x2 Cunto ka dib'),
(3, '1x3 Cunto ka dib'),
(4, '1x3 Cunto ka hor'),
(5, 'Markii xanuun jiro');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `pharmacy_id` int(11) DEFAULT NULL,
  `sender_name` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `is_read` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reply` text DEFAULT NULL,
  `replied_at` timestamp NULL DEFAULT NULL,
  `is_seen` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `pharmacy_id`, `sender_name`, `message`, `is_read`, `created_at`, `reply`, `replied_at`, `is_seen`) VALUES
(17, 12, 'abas', 'kninn', 0, '2026-03-02 17:14:52', NULL, NULL, 0),
(18, 12, 'abas', 'asc', 0, '2026-03-05 19:11:32', NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` int(11) NOT NULL,
  `package_name` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `user_limit` int(11) DEFAULT NULL,
  `duration_months` int(11) DEFAULT 1,
  `is_popular` tinyint(1) DEFAULT 0,
  `features_list` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`id`, `package_name`, `price`, `user_limit`, `duration_months`, `is_popular`, `features_list`) VALUES
(1, 'Gold package', 10.00, 1, 1, 0, NULL),
(2, 'Diamond ', 50.00, 10, 1, 1, 'Unlimited Tests, WhatsApp Integration, Debt Management, Advanced Analytics'),
(3, 'silver', 30.00, 2, 1, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` int(11) NOT NULL,
  `pharmacy_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` enum('Male','Female') DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `pharmacy_id`, `name`, `phone`, `age`, `gender`, `address`, `created_at`) VALUES
(74, 8, 'maxamed', '0612245582', 22, 'Male', NULL, '2026-03-02 17:19:47'),
(75, 8, 'xasan', '0617172911', 11, 'Male', NULL, '2026-03-09 09:49:35'),
(76, 8, 'Nasir', '061XXXXXXX', 11, 'Male', NULL, '2026-03-09 09:57:37');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `pharmacy_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `months_paid` int(11) DEFAULT 1,
  `invoice_number` varchar(20) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `reference_id` varchar(100) DEFAULT NULL,
  `received_by` int(11) DEFAULT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_history`
--

CREATE TABLE `payment_history` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `sale_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `method` varchar(50) DEFAULT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pharmacies`
--

CREATE TABLE `pharmacies` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `package_id` int(11) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `expiry_date` date DEFAULT NULL,
  `last_payment_date` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pharmacies`
--

INSERT INTO `pharmacies` (`id`, `name`, `location`, `address`, `phone`, `logo`, `package_id`, `status`, `expiry_date`, `last_payment_date`, `created_at`) VALUES
(1, 'Farmasiga adan', 'boondheere mogadish', 'Mogadishu', '061225582', 'logo_1_1771596273.jpg', 3, 'Active', '2026-03-26', NULL, '2026-02-15 11:40:24'),
(7, 'Man Pharmacy', 'hodan mogadisho', '', '0612245582', 'logo_7_1771619510.jpeg', 3, 'Active', '2026-03-24', NULL, '2026-02-20 14:13:18'),
(8, 'abas pharmacy', 'MOGADISHO', '', '619035189', 'logo_8_1771968193.png', 1, 'Active', '2026-04-14', NULL, '2026-02-24 20:48:12');

-- --------------------------------------------------------

--
-- Table structure for table `pharmacy_settings`
--

CREATE TABLE `pharmacy_settings` (
  `id` int(11) NOT NULL,
  `setting_name` varchar(50) DEFAULT NULL,
  `setting_value` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pharmacy_settings`
--

INSERT INTO `pharmacy_settings` (`id`, `setting_name`, `setting_value`) VALUES
(1, 'discount_pin', '12');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `report_id` int(11) NOT NULL,
  `pharmacy_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) DEFAULT 0.00,
  `status` enum('Pending','Paid','Cancelled') DEFAULT 'Pending',
  `payment_method` varchar(50) DEFAULT 'Cash',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`id`, `patient_id`, `report_id`, `pharmacy_id`, `total_amount`, `status`, `payment_method`, `created_at`) VALUES
(47, 74, 57, 8, 12.00, 'Paid', 'Debt', '2026-03-02 20:22:35'),
(48, 74, 58, 8, 12.00, 'Paid', 'Cash', '2026-03-08 20:49:34'),
(49, 74, 59, 8, 12.00, 'Paid', 'Cash', '2026-03-09 12:28:58'),
(50, 74, 60, 8, 12.00, 'Paid', 'Cash', '2026-03-09 12:57:26'),
(51, 75, 61, 8, 12.00, 'Paid', 'Cash', '2026-03-09 13:19:52'),
(52, 75, 62, 8, 12.00, 'Paid', 'Cash', '2026-03-09 13:21:20'),
(53, 75, 63, 8, 12.00, 'Paid', 'Cash', '2026-03-09 13:22:53'),
(54, 75, 64, 8, 12.00, 'Paid', 'Cash', '2026-03-09 13:23:50'),
(55, 76, 65, 8, 12.00, 'Paid', 'Cash', '2026-03-09 13:28:16'),
(56, 76, 65, 8, 12.00, 'Paid', 'Cash', '2026-03-09 17:05:50');

-- --------------------------------------------------------

--
-- Table structure for table `prescription_items`
--

CREATE TABLE `prescription_items` (
  `id` int(11) NOT NULL,
  `prescription_id` int(11) NOT NULL,
  `medicine_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `dose` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescription_items`
--

INSERT INTO `prescription_items` (`id`, `prescription_id`, `medicine_id`, `quantity`, `unit_price`, `subtotal`, `dose`) VALUES
(44, 47, 19, 1, 12.00, 12.00, '1x1 Habeenkii'),
(45, 48, 19, 1, 12.00, 12.00, '1x1 Habeenkii'),
(46, 49, 19, 1, 12.00, 12.00, '1x2 Cunto ka dib'),
(47, 50, 19, 1, 12.00, 12.00, '1x2 Cunto ka dib'),
(48, 51, 19, 1, 12.00, 12.00, '1x1 Habeenkii'),
(49, 52, 19, 1, 12.00, 12.00, '1x2 Cunto ka dib'),
(50, 53, 19, 1, 12.00, 12.00, '1x3 Cunto ka dib'),
(51, 54, 19, 1, 12.00, 12.00, '1x3 Cunto ka dib'),
(52, 55, 19, 1, 12.00, 12.00, '1x3 Cunto ka dib'),
(53, 56, 19, 1, 12.00, 12.00, '1x1 Habeenkii');

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `pharmacy_id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  `sale_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) DEFAULT 0.00,
  `subtotal` decimal(10,2) DEFAULT 0.00,
  `discount` decimal(10,2) DEFAULT 0.00,
  `cash_received` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`id`, `user_id`, `pharmacy_id`, `patient_id`, `total`, `sale_date`, `total_amount`, `subtotal`, `discount`, `cash_received`, `payment_method`, `created_at`) VALUES
(105, 12, 8, NULL, 12.00, '2026-03-09 11:10:57', 12.00, 0.00, 0.00, 0.00, 'cash', NULL),
(106, 12, 8, NULL, 3.00, '2026-03-09 11:11:26', 3.00, 0.00, 0.00, 0.00, 'cash', NULL),
(107, 12, 8, NULL, 3.00, '2026-03-09 11:12:47', 3.00, 0.00, 0.00, 0.00, 'cash', NULL),
(108, 12, 8, NULL, 12.00, '2026-03-09 11:13:26', 12.00, 0.00, 0.00, 0.00, 'cash', NULL),
(109, 12, 8, NULL, 3.00, '2026-03-09 11:13:55', 3.00, 0.00, 0.00, 0.00, 'cash', NULL),
(110, 12, 8, NULL, 12.00, '2026-03-09 11:16:14', 12.00, 0.00, 0.00, 0.00, 'cash', NULL),
(111, 12, 8, NULL, 3.00, '2026-03-09 11:16:42', 3.00, 0.00, 0.00, 0.00, 'cash', NULL),
(112, 12, 8, 76, 0.00, '2026-03-09 13:37:48', 13.00, 0.00, 0.00, 13.00, 'Debt', NULL),
(113, 12, 8, 76, 0.00, '2026-03-09 13:38:19', 13.00, 0.00, 0.00, 0.00, 'Debt', NULL),
(114, 12, 8, NULL, 12.00, '2026-03-09 13:50:44', 12.00, 0.00, 0.00, 0.00, 'cash', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sales_items`
--

CREATE TABLE `sales_items` (
  `id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `medicine_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `instructions` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales_items`
--

INSERT INTO `sales_items` (`id`, `sale_id`, `medicine_id`, `qty`, `unit_price`, `instructions`) VALUES
(95, 86, 19, 1, 12.00, '1x3'),
(96, 87, 19, 1, 12.00, '1x3'),
(97, 88, 19, 1, 12.00, '1x3'),
(98, 89, 19, 1, 12.00, '1x3'),
(99, 90, 19, 1, 12.00, '1x3'),
(100, 91, 19, 1, 12.00, '1x3'),
(101, 92, 19, 1, 12.00, '1x3'),
(102, 94, 19, 1, 12.00, '1x3'),
(103, 100, 19, 1, 12.00, '1x3'),
(104, 101, 19, 1, 12.00, '1x3'),
(105, 102, 19, 2, 12.00, '1x3'),
(106, 103, 19, 1, 12.00, '1x3'),
(107, 104, 19, 1, 12.00, '1x3'),
(108, 105, 19, 1, 12.00, '1x3'),
(109, 106, 20, 1, 3.00, '1x3'),
(110, 107, 20, 1, 3.00, '1x3'),
(111, 108, 19, 1, 12.00, '1x3'),
(112, 109, 20, 1, 3.00, '1x3'),
(113, 110, 19, 1, 12.00, '1x3'),
(114, 111, 20, 1, 3.00, '1x3'),
(115, 114, 19, 1, 12.00, '1x3');

-- --------------------------------------------------------

--
-- Table structure for table `sales_payments`
--

CREATE TABLE `sales_payments` (
  `id` int(11) NOT NULL,
  `pharmacy_id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `discount` decimal(10,2) DEFAULT 0.00,
  `amount_paid` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT 'Cash',
  `ref_number` varchar(100) DEFAULT NULL,
  `status` enum('Paid','Debt') DEFAULT 'Paid',
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales_payments`
--

INSERT INTO `sales_payments` (`id`, `pharmacy_id`, `sale_id`, `total_amount`, `discount`, `amount_paid`, `payment_method`, `ref_number`, `status`, `payment_date`) VALUES
(61, 8, 48, 13.00, 0.00, 13.00, 'Cash', NULL, '', '2026-03-08 17:19:47');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL DEFAULT 1,
  `discount_status` enum('open','closed') DEFAULT 'open',
  `discount_password` varchar(255) DEFAULT '1234',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `discount_status`, `discount_password`, `updated_at`) VALUES
(1, 'open', '1234', '2026-02-22 19:18:59');

-- --------------------------------------------------------

--
-- Table structure for table `site_features`
--

CREATE TABLE `site_features` (
  `id` int(11) NOT NULL,
  `icon` varchar(50) DEFAULT 'fas fa-vial',
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) DEFAULT 'default.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `site_features`
--

INSERT INTO `site_features` (`id`, `icon`, `title`, `description`, `image`) VALUES
(13, 'fa-solid fa-bag-shopping', 'Maamulka Iibka Farmashiyaha', 'Nidaam casri ah oo kuu sahlaya iibinta degdegga ah, dabagalka dawooyinka dhacaya, iyo xisaabinta faa\'iidada maalinlaha ah si sax ah', '1772091782_699ff986be8b8.jpg'),
(19, ' fa-solid fa-file-invoice-dollar', 'Debt Management System', 'Hufan Tech Debt Management System waa qayb ka mid ah nidaamka oo loogu talagalay in lagu xakameeyo loona dabagalo dhammaan lacagaha maqan (Accounts Receivable). Nidaamkan wuxuu meesha ka saarayaa khaladaadka xisaabeed ee keena lumitaanka hantida, isagoo bixiya xog dhab ah oo ku saabsan cidda deynta lagu leeyahay, inta ay tahay, iyo xilliga ay tahay in la soo celiyo.', '1772192162_Purple Pink Gradient Mobile Application Presentation (1).jpg'),
(21, 'fas fa-microchip', 'Bixinta Qalabka Jiilka Cusub', '\"ARAB ELECTRONICS & Hufan Tech Solutions\" waa hoyga isku-darka tignoolajiyada casriga ah iyo qalabka elektaroonigga ah ee tayada sare leh. Waxaan macaamiishayada u sahalnaa inay helaan xalal isku-dhafan oo u qabta labada shaqo ee ugu muhiimsan ganacsiga: Qalabka (Hardware) uu ku shaqaynayo iyo Barnaamijka (Software) lagu maamulayo', '1772193663_Purple Pink Gradient Mobile Application Presentation (2).jpg');

-- --------------------------------------------------------

--
-- Table structure for table `site_hero`
--

CREATE TABLE `site_hero` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `btn_text` varchar(50) DEFAULT 'Bilow Hadda',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `site_hero`
--

INSERT INTO `site_hero` (`id`, `title`, `description`, `image`, `btn_text`, `updated_at`) VALUES
(1, 'Tignoolajiyada hufan waa isha laga ilaaliyo hantida lumaysa', 'Ma rabtaa inaad ogaato faa\'iidadaada dhabta ah ka dib markaad bixiso kirada, mushaharka, iyo korontada? LabSaaS wuxuu kuu xisaabinayaa \"Net Profit\" adigoon madaxa iska xoqin.\r\n\r\nXisaabtu ha kuu qabsato, adiguna qorshee ballaarinta ganacsiga', '1772104795_8609109_5815.jpg', 'Bilow Maanta', '2026-02-26 17:56:33');

-- --------------------------------------------------------

--
-- Table structure for table `site_pages`
--

CREATE TABLE `site_pages` (
  `id` int(11) NOT NULL,
  `page_slug` varchar(50) NOT NULL,
  `page_title` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `site_pages`
--

INSERT INTO `site_pages` (`id`, `page_slug`, `page_title`, `content`, `last_updated`) VALUES
(1, 'terms', 'Terms of Service', '<p>Ku soo dhawaada <strong>LabSaaS Ecosystem</strong>. Markaad isticmaalayso nidaamkan, waxaad ogolaatay inaad u hoggaansanto shuruudaha iyo xeerarka hoos ku xusan. Fadlan si dhibirsan u akhri:</p>\r\n\r\n<h3><strong>1. Aqbalaadda Shuruudaha</strong></h3>\r\n\r\n<p>Isticmaalka nidaamka LabSaaS waxay ka dhigan tahay inaad aqbashay dhammaan qawaamiinta halkan ku qoran. Haddii aadan ku qanacsanayn mid ka mid ah shuruudahan, fadlan ha isticmaalin nidaamka.</p>\r\n\r\n<h3><strong>2. Mas&#39;uuliyadda Account-ka</strong></h3>\r\n\r\n<ul>\r\n	<li>\r\n	<p>Waxaad mas&#39;uul ka tahay ilaalinta sirta password-kaaga iyo xogta laga galo account-kaaga.</p>\r\n	</li>\r\n	<li>\r\n	<p>Waa inaad nidaamka u isticmaashaa oo kaliya ujeeddooyin sharci ah (Maamulka Farmasiga/Shaybaarka).</p>\r\n	</li>\r\n	<li>\r\n	<p>Waa mamnuuc inaad dad kale u gudbiso aqoonsigaaga (Login Credentials) adigoon fasax ka helin maamulka LabSaaS.</p>\r\n	</li>\r\n</ul>\r\n\r\n<h3><strong>3. Adeegga iyo Lacag-bixinta</strong></h3>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>Packages:</strong> Adeegga LabSaaS wuxuu ku yimaadaa heshiisyo bille ah ama sannadle ah (Packages).</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Discounts:</strong> LabSaaS waxay xaq u leedahay inay beddesho qiimaha ama ay soo saarto dhimis (Discounts) waqtiyo kooban.</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Joojinta:</strong> Haddii aad ku guuldaraysato inaad bixiso lacagta rukunka (Subscription), nidaamku si otomaatig ah ayuu u xirmi doonaa ilaa inta lacagta laga bixinayo.</p>\r\n	</li>\r\n</ul>\r\n\r\n<h3><strong>4. Xogta iyo Sirta (Data Privacy)</strong></h3>\r\n\r\n<ul>\r\n	<li>\r\n	<p>Xogta aad geliso nidaamka (sida magacyada daawooyinka, bukaanada, iyo iibka) waa hantidaada gaarka ah.</p>\r\n	</li>\r\n	<li>\r\n	<p>LabSaaS ma iibin karto, mana la wadaagi karto xogtaada cid saddexaad, marka laga reebo haddii amar maxkamadeed uu yimaado.</p>\r\n	</li>\r\n	<li>\r\n	<p>Waxaan u isticmaalnaa teknoolajiyada ugu sarraysa (Encryption) si aan u difaacno xogtaada.</p>\r\n	</li>\r\n</ul>\r\n\r\n<h3><strong>5. Xaddidnaanta Mas&#39;uuliyadda</strong></h3>\r\n\r\n<p>LabSaaS mas&#39;uul kama aha wixii khaladaad ah oo ka dhasha isticmaalka khaldan ee nidaamka (sida: in si khaldan daawo loo diiwaan geliyo ama qiimo khaldan la geliyo). Mas&#39;uuliyadda hubinta saxnaanta xogta waxay saaran tahay isticmaalaha (User-ka).</p>\r\n\r\n<h3><strong>6. Wax ka beddelka Shuruudaha</strong></h3>\r\n\r\n<p>Maamulka LabSaaS wuxuu xaq u leeyahay inuu wax ka beddelo shuruudahan waqti kasta. Waxaan kugu soo wargelin doonaa isbeddel kasta oo weyn oo lagu sameeyo xeerarkan adigoo u maraya email ama ogeysiis nidaamka dhexdiisa ah.</p>\r\n\r\n<h3><strong>7. Nagala soo Xiriir</strong></h3>\r\n\r\n<p>Haddii aad qabto wax su&#39;aalo ah oo ku saabsan shuruudahan, fadlan nagala soo xiriir:</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>Email:</strong> support@labsaas.com</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Phone:</strong> +252 61 XXXXXXX</p>\r\n	</li>\r\n</ul>\r\n\r\n<hr />\r\n<h3><strong>Sida loo geliya admin_pages.php:</strong></h3>\r\n\r\n<ol>\r\n	<li>\r\n	<p>Fur boggaaga <strong><code>admin_pages.php</code></strong>.</p>\r\n	</li>\r\n	<li>\r\n	<p>Dooro tab-ka <strong>&quot;Terms of Service&quot;</strong>.</p>\r\n	</li>\r\n	<li>\r\n	<p>Qoraalkan kore ku dhex rid editor-ka.</p>\r\n	</li>\r\n	<li>\r\n	<p>Riix <strong>&quot;Kaydi Isbeddelka&quot;</strong>.</p>\r\n	</li>\r\n</ol>\r\n', '2026-02-26 13:07:41'),
(2, 'privacy', 'Privacy Policy', '<p>Nidaamka <strong>LabSaaS Ecosystem</strong> wuxuu muhiimad weyn siiyaa ilaalinta sirta iyo xogta macaamiisheena. Shuruudahan waxay sharraxayaan sida aan u ururinno, u isticmaalno, iyo u difaacno macluumaadkaaga gaarka ah.</p>\r\n\r\n<h3><strong>1. Xogta aan Ururinno</strong></h3>\r\n\r\n<p>Markaad iska diiwaangeliso LabSaaS ama aad isticmaalayso nidaamka, waxaan u baahannahay macluumaadkan:</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>Xogta Shakhsiga:</strong> Magacaaga, Email-kaaga, iyo lambarkaaga telefoonka.</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Xogta Ganacsiga:</strong> Magaca Farmashiyaha ama Shaybaarka, cinwaanka, iyo macluumaadka rukunka (Subscription).</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Xogta Hawlgalka:</strong> Diiwaanka iibka, inventory-ga, iyo xogta bukaanada ee aad geliyaan nidaamka (kuwaas oo si sir ah u kaydsan).</p>\r\n	</li>\r\n</ul>\r\n\r\n<h3><strong>2. Sida aan u Isticmaalno Xogtaada</strong></h3>\r\n\r\n<p>Macluumaadka aan ururinno waxaa loo isticmaalaa oo kaliya:</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p>Inaan ku siinno adeegga maamulka farmasiga ee aad naga dalbatay.</p>\r\n	</li>\r\n	<li>\r\n	<p>Inaan kuu soo dirno ogeysiisyada rukunka ama cusboonaysiinta nidaamka.</p>\r\n	</li>\r\n	<li>\r\n	<p>Inaan horumarino tayada nidaamka annagoo baranayna sida loo isticmaalo (Data Analytics).</p>\r\n	</li>\r\n</ul>\r\n\r\n<h3><strong>3. Ilaalinta iyo Sugnaanta Xogta</strong></h3>\r\n\r\n<p>LabSaaS waxay isticmaashaa hababka ugu horreeya ee amniga dhijitaalka ah:</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>Encryption:</strong> Dhammaan xogta u dhaxaysa browser-kaaga iyo server-keena waxay ku gudubtaa habka qarsoodiga ah ee <strong>SSL (Secure Socket Layer)</strong>.</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Backups:</strong> Waxaan maalin kasta samaynaa koobi (Backups) si xogtaadu aysan u lumin haddii cillad farsamo dhacdo.</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Access Control:</strong> Shaqaalaha LabSaaS ma heli karaan (Access) ma lahan xogta gudaha ee farmashiyahaaga, ilaa aad fasax ka bixiso mooyee.</p>\r\n	</li>\r\n</ul>\r\n\r\n<h3><strong>4. La Wadaagista Xogta Cid Saddexaad</strong></h3>\r\n\r\n<p>LabSaaS <strong>marnaba ma iibiso</strong>, mana kirayso xogtaada gaarka ah iyo tan ganacsigaaga shirkado kale. Waxaan la wadaagi karnaa xogta oo kaliya haddii:</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p>Aad na siisay oggolaansho qoraal ah.</p>\r\n	</li>\r\n	<li>\r\n	<p>Amir sharci ah oo ka yimid hay&#39;adaha garsoorka ee dalka uu yimaado.</p>\r\n	</li>\r\n</ul>\r\n\r\n<h3><strong>5. Xuquuqdaada Macmiil ahaan</strong></h3>\r\n\r\n<p>Waxaad xaq u leedahay:</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p>Inaad saxdo ama cusboonaysiiso xogtaada shakhsiga ah waqti kasta.</p>\r\n	</li>\r\n	<li>\r\n	<p>Inaad naga codsato inaan gabi ahaanba tirtirno account-kaaga iyo xogta ku jirta haddii aad go&#39;aansato inaad adeegga joojiso.</p>\r\n	</li>\r\n</ul>\r\n\r\n<h3><strong>6. Isbeddelka Privacy Policy</strong></h3>\r\n\r\n<p>Waanu cusboonaysiin karnaa siyaasaddan marba marka ka dambaysa si aan ula jaanqaadno horumarka teknoolajiyada iyo shuruucda dalka. Wixii isbeddel ah ee weyn, waxaan kugu ogeysiin doonnaa nidaamka dhexdiisa.</p>\r\n\r\n<h3><strong>7. Su&#39;aalaha iyo Cabashada</strong></h3>\r\n\r\n<p>Haddii aad qabto wax su&#39;aalo ah oo ku saabsan sida aan u maareyno sirtaada, fadlan nagala soo xiriir:</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>Email:</strong> privacy@labsaas.com</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Web:</strong> <a href=\"https://www.google.com/search?q=https://www.labsaas.com/contact\" target=\"_blank\">www.labsaas.com/contact</a></p>\r\n	</li>\r\n</ul>\r\n\r\n<h3>&nbsp;</h3>\r\n\r\n<p>&nbsp;</p>\r\n', '2026-02-26 13:13:55');

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` int(11) NOT NULL,
  `site_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `site_name`, `email`, `phone`, `address`, `logo`) VALUES
(1, 'LabSaaS Pro', 'info@labsaas.com', '+252 61 000 0000', 'Maka Al-Mukarama, Mogadishu', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `site_testimonials`
--

CREATE TABLE `site_testimonials` (
  `id` int(11) NOT NULL,
  `client_name` varchar(100) NOT NULL,
  `pharmacy_name` varchar(100) NOT NULL,
  `comment` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `site_testimonials`
--

INSERT INTO `site_testimonials` (`id`, `client_name`, `pharmacy_name`, `comment`) VALUES
(1, 'Axmed Cali', 'Hodan Pharmacy', 'Nidaamkan wuxuu noo fududeeyay xisaabtii badnayd.'),
(2, 'Fardowsa Maxamed', 'Nadiif Lab', 'Aad ayaan ugu qanacsanahay qaybta WhatsApp-ka.');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `feedback` text NOT NULL,
  `status` enum('Pending','Approved') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `pharmacy_id` int(11) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('super','admin','pharmacist','manager') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `feedback` text DEFAULT NULL,
  `feedback_status` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `pharmacy_id`, `username`, `password`, `role`, `created_at`, `feedback`, `feedback_status`) VALUES
(4, NULL, 'Admin', '$2y$10$lSKwECHdxMGPFUBSdBpf/.OdXFg3/8o2aFVarO/IA.BAjjpExkszu', 'super', '2026-02-15 15:04:55', NULL, 1),
(7, NULL, 'xasan', '$2y$10$QxoTQcQOHs9B4ScSvWk8tub5jt0MW3Zh71wAdTRfeP4V.7K4hiEB6', 'super', '2026-02-15 19:51:49', NULL, 1),
(12, 8, 'abas', '$2y$10$dWrElnu64PYXRV3np4n2b.VG6rUlx7GVgC/5VvudYrej5hemFl4u.', 'admin', '2026-02-24 20:50:03', 'oo', 1),
(15, 7, 'man', '$2y$10$Ee9XGJGZ8CaHR6p70fDLN.hkmYJEtIH4SIe1oFN.UTaRUvnJ6f6kC', 'admin', '2026-03-09 13:58:54', NULL, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `debts`
--
ALTER TABLE `debts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pharmacy_id` (`pharmacy_id`);

--
-- Indexes for table `hero_slides`
--
ALTER TABLE `hero_slides`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lab_categories`
--
ALTER TABLE `lab_categories`
  ADD PRIMARY KEY (`cat_id`);

--
-- Indexes for table `lab_reports`
--
ALTER TABLE `lab_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `test_id` (`test_id`);

--
-- Indexes for table `lab_tests`
--
ALTER TABLE `lab_tests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_test_per_pharmacy` (`pharmacy_id`,`test_name`);

--
-- Indexes for table `medicines`
--
ALTER TABLE `medicines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pharmacy_id` (`pharmacy_id`);

--
-- Indexes for table `medicine_instructions`
--
ALTER TABLE `medicine_instructions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pharmacy_id` (`pharmacy_id`);

--
-- Indexes for table `payment_history`
--
ALTER TABLE `payment_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pharmacies`
--
ALTER TABLE `pharmacies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pharmacy_settings`
--
ALTER TABLE `pharmacy_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prescription_items`
--
ALTER TABLE `prescription_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prescription_id` (`prescription_id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sales_items`
--
ALTER TABLE `sales_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `medicine_id` (`medicine_id`);

--
-- Indexes for table `sales_payments`
--
ALTER TABLE `sales_payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `site_features`
--
ALTER TABLE `site_features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `site_hero`
--
ALTER TABLE `site_hero`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `site_pages`
--
ALTER TABLE `site_pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `page_slug` (`page_slug`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `site_testimonials`
--
ALTER TABLE `site_testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `fk_user_pharmacy` (`pharmacy_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `debts`
--
ALTER TABLE `debts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hero_slides`
--
ALTER TABLE `hero_slides`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `lab_categories`
--
ALTER TABLE `lab_categories`
  MODIFY `cat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `lab_reports`
--
ALTER TABLE `lab_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `lab_tests`
--
ALTER TABLE `lab_tests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `medicines`
--
ALTER TABLE `medicines`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `medicine_instructions`
--
ALTER TABLE `medicine_instructions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `payment_history`
--
ALTER TABLE `payment_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pharmacies`
--
ALTER TABLE `pharmacies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `pharmacy_settings`
--
ALTER TABLE `pharmacy_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `prescription_items`
--
ALTER TABLE `prescription_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- AUTO_INCREMENT for table `sales_items`
--
ALTER TABLE `sales_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- AUTO_INCREMENT for table `sales_payments`
--
ALTER TABLE `sales_payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `site_features`
--
ALTER TABLE `site_features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `site_hero`
--
ALTER TABLE `site_hero`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `site_pages`
--
ALTER TABLE `site_pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `site_testimonials`
--
ALTER TABLE `site_testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_ibfk_1` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `lab_reports`
--
ALTER TABLE `lab_reports`
  ADD CONSTRAINT `fk_test_id` FOREIGN KEY (`test_id`) REFERENCES `lab_tests` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `lab_reports_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `lab_reports_ibfk_2` FOREIGN KEY (`test_id`) REFERENCES `lab_tests` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `medicines`
--
ALTER TABLE `medicines`
  ADD CONSTRAINT `medicines_ibfk_1` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prescription_items`
--
ALTER TABLE `prescription_items`
  ADD CONSTRAINT `prescription_items_ibfk_1` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD CONSTRAINT `testimonials_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_user_pharmacy` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacies` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
