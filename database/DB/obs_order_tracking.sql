-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3310
-- Generation Time: Dec 09, 2024 at 06:07 PM
-- Server version: 10.11.2-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `obs_order_tracking`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(191) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:20:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:9:\"role-list\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:11:\"role-create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:9:\"role-edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:11:\"role-delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:12:\"product-list\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:14:\"product-create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:12:\"product-edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:14:\"product-delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:10:\"Order-Item\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:12:\"Manage Order\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:9:\"user-list\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:19:\"Manage Order Create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:19:\"Manage Order Delete\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:17:\"Manage Order Edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:3;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:19:\"Manage Order status\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:4;i:1;i:5;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:9:\"Dashboard\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:16:\"Manage Countries\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:13:\"Manage Cities\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:10:\"Demo Excel\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:6:\"Import\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}}s:5:\"roles\";a:5:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:5:\"Admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:9:\"Associate\";s:1:\"c\";s:3:\"web\";}i:2;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:21:\"OBS Coustomer Service\";s:1:\"c\";s:3:\"web\";}i:3;a:3:{s:1:\"a\";i:4;s:1:\"b\";s:18:\"OBS Warehouse team\";s:1:\"c\";s:3:\"web\";}i:4;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:13:\"Dispatch Team\";s:1:\"c\";s:3:\"web\";}}}', 1733827505),
('admin@admin.com|103.148.122.83:timer', 'i:1733746659;', 1733746659),
('admin@admin.com|103.148.122.83', 'i:3;', 1733746659);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(191) NOT NULL,
  `owner` varchar(191) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` int(255) NOT NULL,
  `countries_id` int(255) DEFAULT NULL,
  `city_name` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `countries_id`, `city_name`, `created_at`, `updated_at`) VALUES
(9, 6, 'Dubai', '2024-11-22 12:47:01', '2024-11-22 12:47:01'),
(10, 6, 'Abu Dhabi', '2024-11-22 12:47:09', '2024-11-22 12:47:09'),
(11, 6, 'Umm Al Quwain', '2024-11-22 12:47:17', '2024-11-22 12:47:17'),
(12, 6, 'Ras Al-Khaimah', '2024-11-22 12:47:26', '2024-11-22 12:47:26'),
(13, 6, 'Sharjah', '2024-11-22 12:47:34', '2024-11-22 12:47:34'),
(14, 6, 'Al Ain', '2024-11-22 12:47:41', '2024-11-22 12:47:41'),
(15, 6, 'Fujairah', '2024-11-22 12:47:51', '2024-11-22 12:47:51');

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` int(255) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `country_name` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `code`, `country_name`, `created_at`, `updated_at`) VALUES
(5, '+966', 'Saudi Arabia', '2024-11-22 12:46:12', '2024-11-25 17:22:18'),
(6, '+971', 'United Arab Emirates', '2024-11-22 12:46:20', '2024-11-25 17:22:46'),
(7, '+973', 'Bahrain', '2024-11-22 12:46:29', '2024-11-25 17:23:02'),
(8, '+965', 'Kuwait', '2024-11-22 12:46:34', '2024-11-25 17:23:18'),
(9, '+968', 'Oman', '2024-11-22 12:46:39', '2024-11-25 17:23:30'),
(10, '+974', 'Qatar', '2024-11-22 12:46:44', '2024-11-25 17:23:51'),
(11, '+964', 'Iraq', '2024-11-25 13:45:19', '2024-11-25 17:27:48');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(191) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(191) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `manage_orders`
--

CREATE TABLE `manage_orders` (
  `id` int(11) NOT NULL,
  `client_name` varchar(255) DEFAULT NULL,
  `country_code` varchar(255) DEFAULT NULL,
  `mobile_number` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `order_item` varchar(255) DEFAULT NULL,
  `order_note` longtext DEFAULT NULL,
  `quantity` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp(),
  `address` varchar(255) DEFAULT NULL,
  `associate_status` varchar(255) DEFAULT NULL,
  `coustomer_service_status` varchar(255) DEFAULT NULL,
  `warehouse_team_status` varchar(255) DEFAULT NULL,
  `dispatch_team_status` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `dispatched_date` varchar(255) DEFAULT NULL,
  `tracking_number` varchar(255) DEFAULT NULL,
  `signed_pod` varchar(255) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `country_id` varchar(255) DEFAULT NULL,
  `city_id` varchar(255) DEFAULT NULL,
  `vin_record_number` varchar(255) DEFAULT NULL,
  `client_last_name` varchar(255) DEFAULT NULL,
  `zip_code` varchar(255) DEFAULT NULL,
  `brand` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `branch` varchar(255) DEFAULT NULL,
  `engine_type` varchar(255) DEFAULT NULL,
  `transmission` varchar(255) DEFAULT NULL,
  `base_model` varchar(255) DEFAULT NULL,
  `invoice_date` varchar(255) DEFAULT NULL,
  `vin_number` varchar(255) DEFAULT NULL,
  `digital_signature` varchar(255) DEFAULT NULL,
  `Eid_no` varchar(255) DEFAULT NULL,
  `delivered_date` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `manage_orders`
--

INSERT INTO `manage_orders` (`id`, `client_name`, `country_code`, `mobile_number`, `email`, `order_item`, `order_note`, `quantity`, `created_at`, `updated_at`, `address`, `associate_status`, `coustomer_service_status`, `warehouse_team_status`, `dispatch_team_status`, `status`, `dispatched_date`, `tracking_number`, `signed_pod`, `reason`, `country_id`, `city_id`, `vin_record_number`, `client_last_name`, `zip_code`, `brand`, `description`, `branch`, `engine_type`, `transmission`, `base_model`, `invoice_date`, `vin_number`, `digital_signature`, `Eid_no`, `delivered_date`) VALUES
(141, 'Whoopi', '+971', '4125896336', 'xoxoq@mailinator.com', '17', 'rtret', '25', '2024-11-29 05:00:54', '2024-12-09 17:40:37', 'Est ad amet expedi', '1', '1', '1', NULL, 'Delivered', '2024-11-29T18:29', NULL, '1733746237.webp', '5555', '6', '13', '123', 'Tran', '996696', 'NISSAN2', 'ertertret', 'Pariatur Consectetu', 'Omnis sint rem quia', 'Explicabo Elit est', 'Natus reprehenderit', '2024-11-29', '165', '6756de3d65bd5.png', '2232', '09-12-2024 05:40 PM'),
(142, 'Willow', '+971', '3122222222', 'kujob@mailinator.com', '17', 'Dolore eaque molesti', '357', '2024-12-09 13:56:20', '2024-12-09 17:40:13', 'Inventore voluptate', '1', '1', '1', NULL, 'Delivered', '2024-12-09T14:07', NULL, '1733746213.webp', NULL, '6', '13', '577', 'Morgan', '47693', 'Molestiae dolorem mo', 'Consequat Et volupt', 'Unde fugiat assumen', 'Totam expedita lauda', 'Deserunt ullamco bla', 'Perspiciatis obcaec', '2024-02-11', '171', '6756de25e2caa.png', '#4567', '09-12-2024 05:40 PM'),
(143, 'Rina', '+974', '2131313131', 'zyvibikuq@mailinator.com', '17', 'Id culpa eveniet a', '119', '2024-12-09 13:56:34', '2024-12-09 17:39:54', 'Necessitatibus aut u', '1', '1', '1', NULL, 'Delivered', '2024-12-09T14:07', NULL, '1733746194.webp', NULL, '6', '10', '476', 'Dominguez', '82129', 'Odio magnam cumque m', 'Dolorem quas quia et', 'Dolor elit cum accu', 'Maxime doloremque no', 'Et eligendi aut et c', 'Autem non dolor solu', '2006-02-26', '214', '6756de121d1a6.png', '2232323', '09-12-2024 05:39 PM'),
(144, 'Moana', '+964', '2131313131', 'kymihikyke@mailinator.com', '17', 'Aliquip laboris nisi', '683', '2024-12-09 13:56:50', '2024-12-09 15:57:06', 'Et doloremque qui ve', '1', '1', '1', NULL, 'Delivered', '2024-12-09T14:07', NULL, '1733740026.webp', NULL, '6', '12', '844', 'Gallegos', '46947', 'Officia itaque itaqu', 'Perferendis ab adipi', 'Consequat Officia c', 'Deleniti repudiandae', 'Aut in tenetur eiusm', 'Voluptatum error qui', '1998-01-25', '717', '6756c5fa48c74.png', NULL, '09-12-2024 03:57 PM'),
(145, 'Patience', '+964', '2133333333', 'helyhagisy@mailinator.com', '17', 'Ratione voluptatem', '946', '2024-12-09 13:57:06', '2024-12-09 14:07:50', 'Sapiente occaecat do', '1', '1', '1', NULL, 'Dispatched', '2024-12-09T14:07', NULL, NULL, NULL, '6', '11', '523', 'Prince', '20817', 'Aut hic nisi in dolo', 'Velit iste est exce', 'Sint voluptatem et q', 'Reprehenderit offici', 'Rerum earum qui labo', 'Fugit cupidatat qui', '1991-09-26', '238', NULL, NULL, NULL),
(146, 'Chloe', '+965', '2133333333', 'xomikud@mailinator.com', '17', 'Accusantium et quia', '146', '2024-12-09 13:57:21', '2024-12-09 17:00:29', 'Voluptatum cillum ac', '1', '1', '1', NULL, 'Delivered', '2024-12-09T13:59', NULL, '1733743829.webp', NULL, '6', '11', '315', 'Travis', '98531', 'Provident quae dolo', 'Non aut voluptates q', 'Rerum magnam corpori', 'Adipisci quaerat cup', 'Ut temporibus vero u', 'Eveniet consectetur', '1975-11-03', '7', '6756d4d5bfe64.png', '11111', '09-12-2024 05:00 PM'),
(147, 'Irma', '+965', '1212121212', 'lany@mailinator.com', '17', 'Rerum eveniet rerum', '846', '2024-12-09 13:57:37', '2024-12-09 13:59:04', 'Hic soluta sunt ips', '1', '1', '1', NULL, 'Dispatched', '2024-12-09T13:59', NULL, NULL, NULL, '6', '11', '864', 'Robinson', '96809', 'Quasi Nam voluptas a', 'Doloribus magnam vol', 'Debitis ea esse illu', 'Culpa iusto quia qu', 'Dolor iste ullamco r', 'In cillum voluptatib', '2001-03-31', '106', NULL, NULL, NULL),
(148, 'Sopoline', '+973', '4234243243', 'nuwuka@mailinator.com', '17', 'Ducimus quia non fa', '846', '2024-12-09 14:30:20', '2024-12-09 14:31:19', 'Obcaecati aspernatur', '1', '1', '1', NULL, 'Ready for Dispatch', NULL, NULL, NULL, NULL, '6', '11', '62', 'Browning', '63378', 'Ullam aut exercitati', 'Non amet provident', 'Repellendus Est ear', 'Aut nobis dolor illo', 'Nihil aperiam ex vel', 'Ipsam officia vel hi', '2011-06-03', '98', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_05_10_144003_create_permission_tables', 1),
(5, '2024_05_10_144032_create_products_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(191) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(191) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 2),
(2, 'App\\Models\\User', 3),
(2, 'App\\Models\\User', 7),
(2, 'App\\Models\\User', 8),
(2, 'App\\Models\\User', 9),
(2, 'App\\Models\\User', 13),
(3, 'App\\Models\\User', 4),
(3, 'App\\Models\\User', 11),
(4, 'App\\Models\\User', 5),
(4, 'App\\Models\\User', 12),
(5, 'App\\Models\\User', 6),
(5, 'App\\Models\\User', 10);

-- --------------------------------------------------------

--
-- Table structure for table `order_dates`
--

CREATE TABLE `order_dates` (
  `id` int(255) NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `order_status` varchar(255) DEFAULT NULL,
  `date` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_dates`
--

INSERT INTO `order_dates` (`id`, `user_id`, `order_id`, `order_status`, `date`, `created_at`, `updated_at`) VALUES
(269, '9', '141', 'Pending', '29-11-2024 05:00 AM', '2024-11-29 05:00:54', '2024-11-29 05:00:54'),
(270, '11', '141', 'Confrim Order', '29-11-2024 05:01 AM', '2024-11-29 05:01:34', '2024-11-29 05:01:34'),
(271, '12', '141', 'Pick and Packging', '29-11-2024 05:02 AM', '2024-11-29 05:02:08', '2024-11-29 05:02:08'),
(272, '12', '141', 'Ready for Dispatch', '29-11-2024 05:02 AM', '2024-11-29 05:02:16', '2024-11-29 05:02:16'),
(273, '12', '141', 'Ready for Dispatch', '29-11-2024 05:17 AM', '2024-11-29 05:17:51', '2024-11-29 05:17:51'),
(274, '12', '141', 'Ready for Dispatch', '29-11-2024 05:18 AM', '2024-11-29 05:18:58', '2024-11-29 05:18:58'),
(275, '12', '141', 'Ready for Dispatch', '29-11-2024 06:27 PM', '2024-11-29 18:27:57', '2024-11-29 18:27:57'),
(276, '10', '141', 'Delivered', '09-12-2024 10:37 AM', '2024-12-09 10:37:03', '2024-12-09 10:37:03'),
(277, '10', '141', 'Un Delivered', '09-12-2024 10:39 AM', '2024-12-09 10:39:05', '2024-12-09 10:39:05'),
(278, '10', '141', 'Delivered', '09-12-2024 10:39 AM', '2024-12-09 10:39:50', '2024-12-09 10:39:50'),
(279, '10', '141', 'Delivered', '09-12-2024 11:48 AM', '2024-12-09 11:48:05', '2024-12-09 11:48:05'),
(280, '10', '141', 'Delivered', '09-12-2024 12:11 PM', '2024-12-09 12:11:01', '2024-12-09 12:11:01'),
(281, '9', '142', 'Pending', '09-12-2024 01:56 PM', '2024-12-09 13:56:20', '2024-12-09 13:56:20'),
(282, '9', '143', 'Pending', '09-12-2024 01:56 PM', '2024-12-09 13:56:34', '2024-12-09 13:56:34'),
(283, '9', '144', 'Pending', '09-12-2024 01:56 PM', '2024-12-09 13:56:50', '2024-12-09 13:56:50'),
(284, '9', '145', 'Pending', '09-12-2024 01:57 PM', '2024-12-09 13:57:06', '2024-12-09 13:57:06'),
(285, '9', '146', 'Pending', '09-12-2024 01:57 PM', '2024-12-09 13:57:21', '2024-12-09 13:57:21'),
(286, '9', '147', 'Pending', '09-12-2024 01:57 PM', '2024-12-09 13:57:37', '2024-12-09 13:57:37'),
(287, '11', '147', 'Confrim Order', '09-12-2024 01:58 PM', '2024-12-09 13:58:15', '2024-12-09 13:58:15'),
(288, '11', '146', 'Confrim Order', '09-12-2024 01:58 PM', '2024-12-09 13:58:21', '2024-12-09 13:58:21'),
(289, '12', '147', 'Ready for Dispatch', '09-12-2024 01:58 PM', '2024-12-09 13:58:48', '2024-12-09 13:58:48'),
(290, '12', '146', 'Ready for Dispatch', '09-12-2024 01:58 PM', '2024-12-09 13:58:55', '2024-12-09 13:58:55'),
(291, '11', '145', 'Confrim Order', '09-12-2024 02:06 PM', '2024-12-09 14:06:10', '2024-12-09 14:06:10'),
(292, '11', '144', 'Confrim Order', '09-12-2024 02:06 PM', '2024-12-09 14:06:18', '2024-12-09 14:06:18'),
(293, '11', '143', 'Confrim Order', '09-12-2024 02:06 PM', '2024-12-09 14:06:26', '2024-12-09 14:06:26'),
(294, '11', '142', 'Confrim Order', '09-12-2024 02:06 PM', '2024-12-09 14:06:33', '2024-12-09 14:06:33'),
(295, '12', '145', 'Ready for Dispatch', '09-12-2024 02:07 PM', '2024-12-09 14:07:05', '2024-12-09 14:07:05'),
(296, '12', '144', 'Ready for Dispatch', '09-12-2024 02:07 PM', '2024-12-09 14:07:19', '2024-12-09 14:07:19'),
(297, '12', '143', 'Ready for Dispatch', '09-12-2024 02:07 PM', '2024-12-09 14:07:28', '2024-12-09 14:07:28'),
(298, '12', '142', 'Ready for Dispatch', '09-12-2024 02:07 PM', '2024-12-09 14:07:38', '2024-12-09 14:07:38'),
(299, '10', '142', 'Delivered', '09-12-2024 02:09 PM', '2024-12-09 14:09:56', '2024-12-09 14:09:56'),
(300, '10', '142', 'Delivered', '09-12-2024 02:09 PM', '2024-12-09 14:09:56', '2024-12-09 14:09:56'),
(301, '10', '143', 'Delivered', '09-12-2024 02:10 PM', '2024-12-09 14:10:07', '2024-12-09 14:10:07'),
(302, '10', '144', 'Delivered', '09-12-2024 02:10 PM', '2024-12-09 14:10:20', '2024-12-09 14:10:20'),
(303, '9', '148', 'Pending', '09-12-2024 02:30 PM', '2024-12-09 14:30:20', '2024-12-09 14:30:20'),
(304, '11', '148', 'Confrim Order', '09-12-2024 02:30 PM', '2024-12-09 14:30:47', '2024-12-09 14:30:47'),
(305, '12', '148', 'Ready for Dispatch', '09-12-2024 02:31 PM', '2024-12-09 14:31:19', '2024-12-09 14:31:19'),
(306, '10', '144', 'Delivered', '09-12-2024 03:57 PM', '2024-12-09 15:57:06', '2024-12-09 15:57:06'),
(307, '10', '146', 'Delivered', '09-12-2024 05:00 PM', '2024-12-09 17:00:29', '2024-12-09 17:00:29'),
(308, '10', '143', 'Delivered', '09-12-2024 05:39 PM', '2024-12-09 17:39:54', '2024-12-09 17:39:54'),
(309, '10', '142', 'Delivered', '09-12-2024 05:40 PM', '2024-12-09 17:40:13', '2024-12-09 17:40:13'),
(310, '10', '141', 'Delivered', '09-12-2024 05:40 PM', '2024-12-09 17:40:37', '2024-12-09 17:40:37');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp(),
  `status` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `title`, `content`, `image`, `created_at`, `updated_at`, `status`) VALUES
(17, 'Nissan VIP Hamper Kit', NULL, '', '2024-11-22 12:48:27', '2024-11-22 12:48:27', '1');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('dipen@mailinator.com', '$2y$12$Gjr6qXsFPvDTAZkbHp6ZPuY0UaBnPFfU7AdeYi94uWhGe47v9tEfa', '2024-10-07 04:18:28'),
('admin@gmail.com', '$2y$12$5eoecUbrFrIuuy5JV6dLzegp8EX4M7YqA4SVUqoAuivug0ZOH2ubi', '2024-10-04 00:04:35'),
('parth@mailinator.com', '$2y$12$WGNk2tRwhB5DlmvyXv.Ntuf6Q4F0E11YrsUfvOaGULtPBI1vMOG7C', '2024-10-04 01:41:05'),
('natthu@mailinator.com', '$2y$12$i8Q6bhjTRIq2KrIMC/pefuypUZtDsy5u1xjPyX0LZs1TfFqqIRinW', '2024-10-04 07:09:33'),
('devang@mailinator.com', '$2y$12$detejdhuRASfr4Rh9XwqvuXW1DyOFUj6fY1VbdY5z/C4TDe/Xaop.', '2024-10-04 01:42:41');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `guard_name` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'role-list', 'web', '2024-08-30 05:36:37', '2024-08-30 05:36:37'),
(2, 'role-create', 'web', '2024-08-30 05:36:37', '2024-08-30 05:36:37'),
(3, 'role-edit', 'web', '2024-08-30 05:36:37', '2024-08-30 05:36:37'),
(4, 'role-delete', 'web', '2024-08-30 05:36:37', '2024-08-30 05:36:37'),
(5, 'product-list', 'web', '2024-08-30 05:36:37', '2024-08-30 05:36:37'),
(6, 'product-create', 'web', '2024-08-30 05:36:37', '2024-08-30 05:36:37'),
(7, 'product-edit', 'web', '2024-08-30 05:36:37', '2024-08-30 05:36:37'),
(8, 'product-delete', 'web', '2024-08-30 05:36:37', '2024-08-30 05:36:37'),
(9, 'Order-Item', 'web', NULL, NULL),
(10, 'Manage Order', 'web', NULL, NULL),
(11, 'user-list', 'web', NULL, NULL),
(12, 'Manage Order Create', 'web', NULL, NULL),
(13, 'Manage Order Delete', 'web', NULL, NULL),
(14, 'Manage Order Edit', 'web', NULL, NULL),
(15, 'Manage Order status', 'web', NULL, NULL),
(16, 'Dashboard', 'web', NULL, NULL),
(17, 'Manage Countries', 'web', NULL, NULL),
(18, 'Manage Cities', 'web', NULL, NULL),
(19, 'Demo Excel', 'web', NULL, NULL),
(20, 'Import', 'web', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `detail` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `detail`, `created_at`, `updated_at`) VALUES
(1, 'vikas', 'example', '2024-08-30 05:41:12', '2024-08-30 05:41:12');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `guard_name` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2024-08-30 05:36:53', '2024-08-30 05:36:53'),
(2, 'Associate', 'web', '2024-08-30 05:39:03', '2024-08-30 05:39:03'),
(3, 'OBS Coustomer Service', 'web', '2024-09-01 22:38:46', '2024-09-01 22:38:46'),
(4, 'OBS Warehouse team', 'web', '2024-09-01 22:39:15', '2024-09-01 22:39:15'),
(5, 'Dispatch Team', 'web', '2024-09-01 22:39:26', '2024-09-01 22:39:26');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(10, 2),
(10, 3),
(10, 4),
(10, 5),
(11, 1),
(12, 2),
(13, 2),
(14, 2),
(14, 3),
(15, 4),
(15, 5),
(16, 1),
(16, 2),
(16, 3),
(17, 1),
(18, 1),
(19, 2),
(20, 2);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(191) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('eMy9w5z8A5kM0Q3UbJzWjhcRmpGJxPNQJIwvpk9g', 10, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoicTVvS0l0UUJuWUs4bmVSdk1KVVJGOEw3eE1ZempiaHNRQ1VZSTV1dCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9tYW5hZ2Utb3JkZXIiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxMDtzOjQ6ImF1dGgiO2E6MTp7czoyMToicGFzc3dvcmRfY29uZmlybWVkX2F0IjtpOjE3MzM3MzM1NTU7fX0=', 1733747787),
('kTVfOncohLyyFfYIZZzIDHyoZ65TqkF02fbiiX7c', 10, '103.148.122.83', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiaEpmcThFSXdOT1p2MGhFVEdSc1QyYlRoU0xEUUNHN3RpUzc2RElwaiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTU6Imh0dHBzOi8vb2JzLW9yZGVyLXRyYWNraW5nLndlYmxpdmVsaW5rLmNvbS9tYW5hZ2Utb3JkZXIiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxMDtzOjQ6ImF1dGgiO2E6MTp7czoyMToicGFzc3dvcmRfY29uZmlybWVkX2F0IjtpOjE3MzM3NDc0MTA7fX0=', 1733747790),
('s0hxhPvAFvFgRepQHVvPCPm5bE9W1WabskMCf2IU', 10, '123.201.57.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoidzdJRlRxWFY1dE5raDZIRjJQTGpNbk15Rno1aHRRUkEwN0lobFBxVCI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjU1OiJodHRwczovL29icy1vcmRlci10cmFja2luZy53ZWJsaXZlbGluay5jb20vbWFuYWdlLW9yZGVyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo0OiJhdXRoIjthOjE6e3M6MjE6InBhc3N3b3JkX2NvbmZpcm1lZF9hdCI7aToxNzMzNzQxNzk0O319', 1733745176),
('JpTnwDVStPCnhjFfaCtb7z4Y5xy8kpAPXJbGZbp6', NULL, '103.148.122.83', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZnNtdUNTZ1pSRW5TMDJNTm1waXYxMHF3TnpRWFdGVlFjY05PSEEwOSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo2NDoiaHR0cHM6Ly9vYnMtb3JkZXItdHJhY2tpbmcud2VibGl2ZWxpbmsuY29tL2RlbGV2ZXJ5X25vdGVfcGRmLzE0NiI7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQ4OiJodHRwczovL29icy1vcmRlci10cmFja2luZy53ZWJsaXZlbGluay5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1733743914),
('qgFHLqp7gshsOfcVteSqAGRFzyYARXGn3zqPW6PL', 10, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiME1JbEFmb2JhYzNXSFdENmJMRWZhZFB2OGRoZHVieDdWWjZ4WXNkeCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9tYW5hZ2Utb3JkZXIiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxMDtzOjQ6ImF1dGgiO2E6MTp7czoyMToicGFzc3dvcmRfY29uZmlybWVkX2F0IjtpOjE3MzM3MzUxNDU7fX0=', 1733745806);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `show_password` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `show_password`) VALUES
(4, 'disma', 'disma@gmail.com', NULL, '$2y$12$R7HSh69n2e5OrjMVOEHCaeQkZ2xx8mDZ/7nHGyHatZlfXXlAFHp/q', '7jPy6GaoBq31giKZfxZE1tAcmMFERZBcvaKtga7iW7FlU3wqJVxGfJ5KHTea', '2024-09-02 01:22:29', '2024-09-02 01:22:29', NULL),
(2, 'Hardik Savani', 'admin@gmail.com', NULL, '$2y$12$rrUxXQjSpCEue8CtPCme7eu8BH3OAoehOwWCbSyOoL9/juCaSlC1u', 'jrQsAovY16WGz1MCzk428jWdP0dhfQuembChGE1nchyXArTgwrY1CPoo8SY9', '2024-08-30 05:36:53', '2024-08-30 05:36:53', NULL),
(3, 'Viral', 'viral@gmail.com', NULL, '$2y$12$65PC03AE1Q9PcQjCkEp3BO3SQ3BR2J4T3xVWNQc7wyYQZXJNWyXYy', 'NFvTqmk1v8lQ5Hz5XWwWz0dbjUPyjIzbPuOoKIKR7WxZdpVx0VEDQKndg7Ux', '2024-08-30 05:39:41', '2024-09-05 04:52:47', 'admin123'),
(5, 'hiten', 'hitenjadav21322132@gmail.com', NULL, '$2y$12$NoRM2w5DzhyJtHZGFKac3OleKjTWFVZbCkShBn2/Suv9w3IwUJSfO', 'nmR6J0ZtDDVjSPEc1AZETmTRRqcoGBxasyMx7nj4FEucyYjd0fQiQnSTN8ko', '2024-09-02 01:35:11', '2024-10-03 23:43:20', 'Hello@123'),
(6, 'mh', 'mh@gmail.com', NULL, '$2y$12$FJ51WUxFop0moLLXmTuPleQNrSLTXj7jY.6Xu8BPOjPzq6kyu.NAG', NULL, '2024-09-03 04:06:32', '2024-09-04 23:49:52', 'admin123'),
(7, 'viral', 'viralode95745@gmail.com', NULL, '$2y$12$o0PCAb7N2S1us36tG5ub4ePkjBT5cSMHhgyJTX89nxoGS0vLsQSjG', NULL, '2024-09-03 07:26:28', '2024-09-03 07:26:28', 'admin123'),
(8, 'test', 'mark@mailinator.com', NULL, '$2y$12$vkSk0WZIQhn31BJAL/L2pOpgq3gwdz820ozGvQ5isYoNacc.3z4oS', 'CQusxPbrR1lX8cUWhu97uAnORioW9Ny7ebX8UHoD7Fefsa3drVPcWAVQJtxB', '2024-09-04 00:36:45', '2024-09-04 23:17:30', NULL),
(9, 'dipen', 'dipen@mailinator.com', NULL, '$2y$12$NM4PyYmJVea0R6qpm747Ye8F2deYgHWLCUtuXyH0xq5MnQByZXjBi', 'O9OIC6YIaZcjBQ8iCXGuOtWOy362nyA1dxjHDUkP54CPamWOMJpprDxYrIwz', '2024-09-05 05:58:30', '2024-09-05 05:58:30', '123456789'),
(10, 'devang', 'devang@mailinator.com', NULL, '$2y$12$rtBZhaTM6C4ifVtrKHsZ4emC8yOE1fKCgDwe7BnX6L2eoFOfeDIs6', 'yT1Fr2it3hYBoArOTe69jfcCx41DFji9d1LZg8xpr8hTOQRanYCEnll6Loh7', '2024-09-05 06:00:03', '2024-09-05 07:11:17', 'admin123'),
(11, 'natthu', 'natthu@mailinator.com', NULL, '$2y$12$Hh9M/4p29GyIcRo1MB/BQu5XkGOojnc91iKzFAbA/hq7zfvWB3xUW', 'saiZQ7p2hmAVNcy8ZOZLalcfs1RdKWSNPHGPmo5tdfsolk4RM4cFBNqNUymf', '2024-09-05 06:02:20', '2024-09-05 06:02:56', '123456789'),
(12, 'parth', 'parth@mailinator.com', NULL, '$2y$12$uNr/PiHVCKY0NkDKOxSMjOxdGdRvZVQ/jiqV.dBbzYArA7voOUsVW', '0hVsdlSfSJf3WHEQZfmUNVhgHLQCY1KQ2kR9dHc3kPpFjRIEOkvY2Y31WgDZ', '2024-09-05 06:04:00', '2024-09-05 06:04:00', '123456789'),
(13, 'hiten jadav', 'hiten@mailinator.com', NULL, '$2y$12$dlZ9Ss/GtM8lKK1H9qQtF.zp/LD/sYzQz546he7gAAvZphcB6w8h2', '1f5WwuTiyqkUcP7fFfujBsb91qEBT2cfXnTvRr6CTHhIN2ZME6CLThEHNNTA', '2024-11-25 23:29:50', '2024-11-25 23:29:50', '123456789');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `manage_orders`
--
ALTER TABLE `manage_orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `order_dates`
--
ALTER TABLE `order_dates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `manage_orders`
--
ALTER TABLE `manage_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=149;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `order_dates`
--
ALTER TABLE `order_dates`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=311;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
