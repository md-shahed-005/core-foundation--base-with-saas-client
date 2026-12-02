-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 24, 2026 at 06:42 AM
-- Server version: 8.0.30
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `core_foundation`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` bigint UNSIGNED NOT NULL,
  `client_id` bigint UNSIGNED DEFAULT NULL,
  `log_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_id` bigint UNSIGNED DEFAULT NULL,
  `event` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `causer_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `causer_id` bigint UNSIGNED DEFAULT NULL,
  `attribute_changes` json DEFAULT NULL,
  `properties` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`id`, `client_id`, `log_name`, `description`, `subject_type`, `subject_id`, `event`, `causer_type`, `causer_id`, `attribute_changes`, `properties`, `created_at`, `updated_at`) VALUES
(1, 1, 'client', 'created', 'App\\Models\\Client', 1, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Laravel\", \"email\": \"shahed.ebs@gmail.com\", \"phone\": null, \"is_active\": true, \"primary_color\": \"#4f46e5\"}}', '[]', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(2, 1, 'user', 'created', 'App\\Models\\User', 1, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Super Admin\", \"email\": \"shahed.ebs@gmail.com\", \"phone\": null, \"is_active\": true}}', '[]', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(3, 2, 'client', 'created', 'App\\Models\\Client', 2, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Acme Corporation\", \"email\": \"admin@acme.test\", \"phone\": null, \"is_active\": true, \"primary_color\": \"#0f766e\"}}', '[]', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(4, 2, 'user', 'created', 'App\\Models\\User', 2, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Acme Corporation Admin\", \"email\": \"admin@acme.test\", \"phone\": null, \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(5, 2, 'user', 'created', 'App\\Models\\User', 3, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Mossie Bahringer\", \"email\": \"delia.bechtelar@example.net\", \"phone\": \"01478799672\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(6, 2, 'user', 'created', 'App\\Models\\User', 4, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Jacinthe Littel Jr.\", \"email\": \"abbott.russell@example.net\", \"phone\": \"01755997344\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(7, 2, 'user', 'created', 'App\\Models\\User', 5, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Reese Shields PhD\", \"email\": \"maximillia53@example.net\", \"phone\": \"01434191250\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(8, 2, 'user', 'created', 'App\\Models\\User', 6, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Mrs. Marilyne Ernser DDS\", \"email\": \"hickle.natasha@example.net\", \"phone\": \"01634365265\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(9, 2, 'user', 'created', 'App\\Models\\User', 7, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Prof. Karson Casper\", \"email\": \"ruecker.kara@example.org\", \"phone\": \"01648247308\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(10, 2, 'user', 'created', 'App\\Models\\User', 8, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Francesca Hettinger\", \"email\": \"goodwin.amira@example.com\", \"phone\": \"01971230488\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(11, 2, 'user', 'created', 'App\\Models\\User', 9, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Elna Price\", \"email\": \"marcelle36@example.net\", \"phone\": \"01555425022\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(12, 2, 'user', 'created', 'App\\Models\\User', 10, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Stephanie Langworth\", \"email\": \"cydney59@example.org\", \"phone\": \"01266568540\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(13, 2, 'user', 'created', 'App\\Models\\User', 11, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Tyshawn Gulgowski\", \"email\": \"ollie07@example.org\", \"phone\": \"01308934811\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(14, 2, 'user', 'created', 'App\\Models\\User', 12, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Kelton Altenwerth\", \"email\": \"purdy.carroll@example.net\", \"phone\": \"01950062397\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(15, 3, 'client', 'created', 'App\\Models\\Client', 3, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Globex Limited\", \"email\": \"admin@globex.test\", \"phone\": null, \"is_active\": true, \"primary_color\": \"#c2410c\"}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(16, 3, 'user', 'created', 'App\\Models\\User', 13, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Globex Limited Admin\", \"email\": \"admin@globex.test\", \"phone\": null, \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(17, 3, 'user', 'created', 'App\\Models\\User', 14, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Anahi Zemlak\", \"email\": \"fjerde@example.net\", \"phone\": \"01387575394\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(18, 3, 'user', 'created', 'App\\Models\\User', 15, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Dr. Precious Hessel Sr.\", \"email\": \"lorenzo04@example.com\", \"phone\": \"01375168402\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(19, 3, 'user', 'created', 'App\\Models\\User', 16, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Marietta Hartmann\", \"email\": \"vandervort.luciano@example.net\", \"phone\": \"01910042064\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(20, 3, 'user', 'created', 'App\\Models\\User', 17, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Trace Abernathy\", \"email\": \"marlee19@example.com\", \"phone\": \"01677414588\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(21, 3, 'user', 'created', 'App\\Models\\User', 18, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Miss Kylie Ondricka I\", \"email\": \"parker98@example.com\", \"phone\": \"01775871991\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(22, 3, 'user', 'created', 'App\\Models\\User', 19, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Trey Hills\", \"email\": \"hudson.britney@example.org\", \"phone\": \"01591824370\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(23, 3, 'user', 'created', 'App\\Models\\User', 20, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Daren Ritchie\", \"email\": \"jakubowski.sienna@example.org\", \"phone\": \"01862682979\", \"is_active\": true}}', '[]', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(24, 3, 'user', 'created', 'App\\Models\\User', 21, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Ernestina Reilly\", \"email\": \"bud32@example.com\", \"phone\": \"01635681845\", \"is_active\": true}}', '[]', '2026-11-22 06:48:52', '2026-11-22 06:48:52'),
(25, 3, 'user', 'created', 'App\\Models\\User', 22, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Stone Koss\", \"email\": \"cdubuque@example.net\", \"phone\": \"01176854931\", \"is_active\": true}}', '[]', '2026-11-22 06:48:52', '2026-11-22 06:48:52'),
(26, 3, 'user', 'created', 'App\\Models\\User', 23, 'created', NULL, NULL, '{\"attributes\": {\"name\": \"Autumn Schaden\", \"email\": \"jailyn.nicolas@example.org\", \"phone\": \"01376528686\", \"is_active\": true}}', '[]', '2026-11-22 06:48:52', '2026-11-22 06:48:52'),
(27, 1, 'auth', 'Logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', '{\"ip\": \"127.0.0.1\", \"agent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36\"}', '2026-11-22 06:50:58', '2026-11-22 06:50:58'),
(28, 2, 'client', 'updated', 'App\\Models\\Client', 2, 'updated', 'App\\Models\\User', 1, '{\"old\": {\"primary_color\": \"#0f766e\"}, \"attributes\": {\"primary_color\": \"#e55f06\"}}', '[]', '2026-11-22 06:55:55', '2026-11-22 06:55:55'),
(29, 2, 'auth', 'Logged in', NULL, NULL, NULL, 'App\\Models\\User', 2, '[]', '{\"ip\": \"127.0.0.1\", \"agent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36\"}', '2026-11-22 06:57:07', '2026-11-22 06:57:07'),
(30, 2, 'settings', 'Branding updated', 'App\\Models\\Client', 2, NULL, 'App\\Models\\User', 2, '[]', '[]', '2026-11-22 07:00:41', '2026-11-22 07:00:41'),
(31, 1, 'auth', 'Logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', '{\"ip\": \"127.0.0.1\", \"agent\": \"curl/8.17.0\"}', '2026-11-22 07:07:51', '2026-11-22 07:07:51'),
(32, 3, 'auth', 'Logged in', NULL, NULL, NULL, 'App\\Models\\User', 13, '[]', '{\"ip\": \"127.0.0.1\", \"agent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0\"}', '2026-11-22 07:16:05', '2026-11-22 07:16:05'),
(33, 3, 'auth', 'Logged in', NULL, NULL, NULL, 'App\\Models\\User', 13, '[]', '{\"ip\": \"127.0.0.1\", \"agent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0\"}', '2026-11-22 07:17:33', '2026-11-22 07:17:33'),
(34, 1, 'auth', 'Logged in', NULL, NULL, NULL, 'App\\Models\\User', 1, '[]', '{\"ip\": \"127.0.0.1\", \"agent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36\"}', '2026-11-22 07:22:00', '2026-11-22 07:22:00'),
(35, 2, 'auth', 'Logged in', NULL, NULL, NULL, 'App\\Models\\User', 2, '[]', '{\"ip\": \"127.0.0.1\", \"agent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36\"}', '2026-11-22 07:23:59', '2026-11-22 07:23:59'),
(36, 2, 'auth', 'Logged in', NULL, NULL, NULL, 'App\\Models\\User', 9, '[]', '{\"ip\": \"127.0.0.1\", \"agent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36\"}', '2026-11-22 07:25:38', '2026-11-22 07:25:38'),
(37, 2, 'auth', 'Logged in', NULL, NULL, NULL, 'App\\Models\\User', 2, '[]', '{\"ip\": \"127.0.0.1\", \"agent\": \"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36\"}', '2026-11-22 07:26:33', '2026-11-22 07:26:33'),
(38, 2, 'client', 'updated', 'App\\Models\\Client', 2, 'updated', 'App\\Models\\User', 2, '{\"old\": {\"primary_color\": \"#e55f06\"}, \"attributes\": {\"primary_color\": \"#bae811\"}}', '[]', '2026-11-22 07:29:39', '2026-11-22 07:29:39'),
(39, 2, 'settings', 'Branding updated', 'App\\Models\\Client', 2, NULL, 'App\\Models\\User', 2, '[]', '[]', '2026-11-22 07:29:39', '2026-11-22 07:29:39');

-- --------------------------------------------------------

--
-- Table structure for table `attachments`
--

CREATE TABLE `attachments` (
  `id` bigint UNSIGNED NOT NULL,
  `attachable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `attachable_id` bigint UNSIGNED NOT NULL,
  `disk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'public',
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint UNSIGNED NOT NULL DEFAULT '0',
  `uploaded_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_person` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `primary_color` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#4f46e5',
  `timezone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Asia/Dhaka',
  `is_super` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `name`, `contact_person`, `email`, `phone`, `website`, `address`, `logo`, `primary_color`, `timezone`, `is_super`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Laravel', NULL, 'shahed.ebs@gmail.com', NULL, NULL, NULL, 'clients/1/xXfD2jckFGE7wpSR8TeDbR3wP8MB9mvDGackvmHM.png', '#4f46e5', 'Asia/Dhaka', 1, 1, '2026-11-22 06:48:50', '2026-11-22 07:12:58', NULL),
(2, 'Acme Corporation', NULL, 'admin@acme.test', NULL, NULL, NULL, 'clients/2/pGQQgBIWKio240iWUCqf7juROLJ4ljkuBhcyNyCw.png', '#bae811', 'Asia/Dhaka', 0, 1, '2026-11-22 06:48:50', '2026-11-22 07:29:39', NULL),
(3, 'Globex Limited', NULL, 'admin@globex.test', NULL, NULL, NULL, NULL, '#c2410c', 'Asia/Dhaka', 0, 1, '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_10_04_114740_create_personal_access_tokens_table', 1),
(5, '2026_10_04_114908_create_permission_tables', 1),
(6, '2026_10_04_114909_create_activity_log_table', 1),
(7, '2026_10_04_114910_create_notifications_table', 1),
(8, '2026_10_04_120954_add_profile_fields_to_users_table', 1),
(9, '2026_10_05_090157_create_settings_table', 1),
(10, '2026_10_05_090830_create_attachments_table', 1),
(11, '2026_11_22_122203_create_clients_table', 1),
(12, '2026_11_22_122204_add_client_id_to_users_table', 1),
(13, '2026_11_22_122205_add_client_id_to_activity_log_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  `client_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  `client_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`, `client_id`) VALUES
(1, 'App\\Models\\User', 1, 1),
(5, 'App\\Models\\User', 2, 2),
(6, 'App\\Models\\User', 4, 2),
(6, 'App\\Models\\User', 8, 2),
(6, 'App\\Models\\User', 9, 2),
(7, 'App\\Models\\User', 3, 2),
(7, 'App\\Models\\User', 5, 2),
(7, 'App\\Models\\User', 6, 2),
(7, 'App\\Models\\User', 7, 2),
(7, 'App\\Models\\User', 10, 2),
(7, 'App\\Models\\User', 11, 2),
(7, 'App\\Models\\User', 12, 2),
(8, 'App\\Models\\User', 13, 3),
(9, 'App\\Models\\User', 14, 3),
(9, 'App\\Models\\User', 15, 3),
(9, 'App\\Models\\User', 16, 3),
(9, 'App\\Models\\User', 17, 3),
(9, 'App\\Models\\User', 18, 3),
(9, 'App\\Models\\User', 19, 3),
(9, 'App\\Models\\User', 20, 3),
(10, 'App\\Models\\User', 21, 3),
(10, 'App\\Models\\User', 22, 3),
(10, 'App\\Models\\User', 23, 3);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint UNSIGNED NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'users.view', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(2, 'users.create', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(3, 'users.update', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(4, 'users.delete', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(5, 'users.export', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(6, 'roles.manage', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(7, 'activity.view', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(8, 'settings.manage', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(9, 'backups.manage', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(10, 'clients.manage', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `client_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `client_id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 1, 'super-admin', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(2, 1, 'admin', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(3, 1, 'manager', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(4, 1, 'user', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(5, 2, 'admin', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(6, 2, 'manager', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(7, 2, 'user', 'web', '2026-11-22 06:48:50', '2026-11-22 06:48:50'),
(8, 3, 'admin', 'web', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(9, 3, 'manager', 'web', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(10, 3, 'user', 'web', '2026-11-22 06:48:51', '2026-11-22 06:48:51'),
(11, 2, 'acme_role', 'web', '2026-11-22 07:27:27', '2026-11-22 07:27:27');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 2),
(2, 2),
(3, 2),
(4, 2),
(5, 2),
(6, 2),
(7, 2),
(8, 2),
(9, 2),
(10, 2),
(1, 3),
(2, 3),
(3, 3),
(5, 3),
(7, 3),
(1, 5),
(2, 5),
(3, 5),
(4, 5),
(5, 5),
(6, 5),
(7, 5),
(8, 5),
(1, 6),
(2, 6),
(3, 6),
(5, 6),
(7, 6),
(1, 8),
(2, 8),
(3, 8),
(4, 8),
(5, 8),
(6, 8),
(7, 8),
(8, 8),
(1, 9),
(2, 9),
(3, 9),
(5, 9),
(7, 9),
(8, 11);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('5hAfShwBR5yizqhPA3Et8ptv5hNOmBVQOQr0u0hT', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJjQnNkdzhERkllVU5jUWo3bHNzNkxkZ2Q1R3g2RHlqZnVYZzQ0UUR5IiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvY29yZS1mb3VuZGF0aW9uLnRlc3RcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9fQ==', 1795354327),
('9gjl7rL4K9jDaCtup7wUDUo2VYtgaeYI5ML6l68s', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'eyJfdG9rZW4iOiI2dHJsajBtdGpZaWdOeUZ3amRGQkNSV3E4SzJhNWtCdElGcXR1MEVSIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvY29yZS1mb3VuZGF0aW9uLnRlc3RcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9fQ==', 1795353453),
('N3ls4EZMfkDB53egZHqntlQC0AyrHpr2QCpXC1Rw', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkJLOUhqcTVwSVZJNTcyTGFZUGNPaFlrWDZJdDYwcXhYaWRNclh1VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzU6Imh0dHA6Ly9tdWx0aS1zb3VyY2luZy1hcGkudGVzdC9hcGkvdjEvY2FtcGFpZ24vbGlzdD9saW1pdD0xMCZwYWdlPTEmc2VhcmNoPSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1795352002),
('Qygz97XC3oFb0DBOhM7mny59B4Uvi3ElEufJThxN', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI3cVlSdmRQeDlReHZnZHk1QnBqbXBnU2hjWEw4Y0ZET0JpazFLaENJIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvY29yZS1mb3VuZGF0aW9uLnRlc3RcL2FkbWluXC9iYWNrdXBzIiwicm91dGUiOiJhZG1pbi5iYWNrdXBzLmluZGV4In0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxLCJwYXNzd29yZF9oYXNoX3dlYiI6IjI0OTlmZDE3NzY4MTRlMjBmM2UyNWIxMzM5MzBiM2M0Zjk0YTc2MDYyODg5NGYzYWVjZTJhYWQyMTg2NDEzZjUiLCJ2aWV3aW5nX2NsaWVudF9pZCI6MiwibG9jYWxlIjoiZW4ifQ==', 1795354237),
('syIsd7clLEUzPez0UvJjz3aFuLvLBSggRJuWvbdo', 1, '127.0.0.1', 'curl/8.17.0', 'eyJfdG9rZW4iOiJYZTBsaXBsZU9PNVJ0dFlHYlRjVTJxZDhZZHREeHAyQ205UFhlMXQyIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2NvcmUtZm91bmRhdGlvbi50ZXN0XC9hZG1pblwvY2xpZW50cyIsInJvdXRlIjoiYWRtaW4uY2xpZW50cy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxLCJwYXNzd29yZF9oYXNoX3dlYiI6IjI0OTlmZDE3NzY4MTRlMjBmM2UyNWIxMzM5MzBiM2M0Zjk0YTc2MDYyODg5NGYzYWVjZTJhYWQyMTg2NDEzZjUifQ==', 1795352889);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `locale` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `client_id`, `name`, `email`, `phone`, `avatar`, `locale`, `is_active`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Super Admin', 'shahed.ebs@gmail.com', NULL, NULL, 'en', 1, '2026-11-22 06:48:50', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', NULL, '2026-11-22 06:48:50', '2026-11-22 07:30:28', NULL),
(2, 2, 'Acme Corporation Admin', 'admin@acme.test', NULL, NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', NULL, '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(3, 2, 'Mossie Bahringer', 'delia.bechtelar@example.net', '01478799672', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'EJxplybVkv', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(4, 2, 'Jacinthe Littel Jr.', 'abbott.russell@example.net', '01755997344', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'wR43STwsx7', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(5, 2, 'Reese Shields PhD', 'maximillia53@example.net', '01434191250', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'kxxyEwWqLZ', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(6, 2, 'Mrs. Marilyne Ernser DDS', 'hickle.natasha@example.net', '01634365265', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$VVRaXnd.ry4PlxAL9fy0sOHfGhy2RBwefmrocaWp7vhkXK4BBraJO', 'BzhXx7GOUD', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(7, 2, 'Prof. Karson Casper', 'ruecker.kara@example.org', '01648247308', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'JWIHa8DwC9', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(8, 2, 'Francesca Hettinger', 'goodwin.amira@example.com', '01971230488', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'JPFVwNbY2t', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(9, 2, 'Elna Price', 'marcelle36@example.net', '01555425022', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', '7AuHp2L5DiUcoY831VgTiCurNKTDCnIdnF5ar5DUfrwVXa64LQQbNSCQ99D6', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(10, 2, 'Stephanie Langworth', 'cydney59@example.org', '01266568540', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'wB3vhD1jc9', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(11, 2, 'Tyshawn Gulgowski', 'ollie07@example.org', '01308934811', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'cir7tDLLoz', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(12, 2, 'Kelton Altenwerth', 'purdy.carroll@example.net', '01950062397', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'nQymzvIrIF', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(13, 3, 'Globex Limited Admin', 'admin@globex.test', NULL, NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$kt/gLceoWXVsBKWOOPMZ9O6xNnxKcia7itFTl59Gn2GkqVn9uYjGO', NULL, '2026-11-22 06:48:51', '2026-11-22 07:15:30', NULL),
(14, 3, 'Anahi Zemlak', 'fjerde@example.net', '01387575394', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'jKYaTZqu17', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(15, 3, 'Dr. Precious Hessel Sr.', 'lorenzo04@example.com', '01375168402', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'taTfcjYxz2', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(16, 3, 'Marietta Hartmann', 'vandervort.luciano@example.net', '01910042064', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$VVRaXnd.ry4PlxAL9fy0sOHfGhy2RBwefmrocaWp7vhkXK4BBraJO', 'x2Xs1ClbwD', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(17, 3, 'Trace Abernathy', 'marlee19@example.com', '01677414588', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$VVRaXnd.ry4PlxAL9fy0sOHfGhy2RBwefmrocaWp7vhkXK4BBraJO', 'W81RtA76Fu', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(18, 3, 'Miss Kylie Ondricka I', 'parker98@example.com', '01775871991', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$VVRaXnd.ry4PlxAL9fy0sOHfGhy2RBwefmrocaWp7vhkXK4BBraJO', 'f3yFAGCWp9', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(19, 3, 'Trey Hills', 'hudson.britney@example.org', '01591824370', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$VVRaXnd.ry4PlxAL9fy0sOHfGhy2RBwefmrocaWp7vhkXK4BBraJO', 'W4kyQKLR2n', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(20, 3, 'Daren Ritchie', 'jakubowski.sienna@example.org', '01862682979', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', '9aCJwnxCwE', '2026-11-22 06:48:51', '2026-11-22 06:48:51', NULL),
(21, 3, 'Ernestina Reilly', 'bud32@example.com', '01635681845', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'R7LNPMfOvi', '2026-11-22 06:48:52', '2026-11-22 06:48:52', NULL),
(22, 3, 'Stone Koss', 'cdubuque@example.net', '01176854931', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'NGitkWDT44', '2026-11-22 06:48:52', '2026-11-22 06:48:52', NULL),
(23, 3, 'Autumn Schaden', 'jailyn.nicolas@example.org', '01376528686', NULL, 'en', 1, '2026-11-22 06:48:51', '$2y$12$RPYVFDw1ymD8q1GaZaspluPXyLfPkc021qLgV9bAM.glzzEbf5g3C', 'Z7MvqNw9JR', '2026-11-22 06:48:52', '2026-11-22 06:48:52', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject` (`subject_type`,`subject_id`),
  ADD KEY `causer` (`causer_type`,`causer_id`),
  ADD KEY `activity_log_log_name_index` (`log_name`),
  ADD KEY `activity_log_client_id_foreign` (`client_id`);

--
-- Indexes for table `attachments`
--
ALTER TABLE `attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attachments_attachable_type_attachable_id_index` (`attachable_type`,`attachable_id`),
  ADD KEY `attachments_uploaded_by_foreign` (`uploaded_by`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `clients_is_super_index` (`is_super`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`client_id`,`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  ADD KEY `model_has_permissions_permission_id_foreign` (`permission_id`),
  ADD KEY `model_has_permissions_team_foreign_key_index` (`client_id`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`client_id`,`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  ADD KEY `model_has_roles_role_id_foreign` (`role_id`),
  ADD KEY `model_has_roles_team_foreign_key_index` (`client_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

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
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_client_id_name_guard_name_unique` (`client_id`,`name`,`guard_name`),
  ADD KEY `roles_team_foreign_key_index` (`client_id`);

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
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_client_id_foreign` (`client_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `attachments`
--
ALTER TABLE `attachments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD CONSTRAINT `activity_log_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `attachments`
--
ALTER TABLE `attachments`
  ADD CONSTRAINT `attachments_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
