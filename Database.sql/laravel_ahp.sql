-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 16, 2025 at 10:12 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel_ahp`
--

-- --------------------------------------------------------

--
-- Table structure for table `alternatif`
--

CREATE TABLE `alternatif` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hasil_solusi_ahp`
--

CREATE TABLE `hasil_solusi_ahp` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nilai` double NOT NULL,
  `alternatif_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `index_random_consistency`
--

CREATE TABLE `index_random_consistency` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ukuran_matriks` int(11) NOT NULL,
  `nilai` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `index_random_consistency`
--

INSERT INTO `index_random_consistency` (`id`, `ukuran_matriks`, `nilai`, `created_at`, `updated_at`) VALUES
(1, 1, 0, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(2, 2, 0, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(3, 3, 0.58, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(4, 4, 0.9, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(5, 5, 1.12, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(6, 6, 1.24, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(7, 7, 1.32, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(8, 8, 1.41, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(9, 9, 1.45, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(10, 10, 1.49, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(11, 11, 1.51, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(12, 12, 1.48, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(13, 13, 1.56, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(14, 14, 1.57, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(15, 15, 1.59, '2025-04-15 20:19:04', '2025-04-15 20:19:04');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `nama`, `created_at`, `updated_at`) VALUES
(1, 'Baik', '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(2, 'Cukup', '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(3, 'Kurang', '2025-04-15 20:19:04', '2025-04-15 20:19:04');

-- --------------------------------------------------------

--
-- Table structure for table `kriteria`
--

CREATE TABLE `kriteria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode` varchar(6) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kriteria`
--

INSERT INTO `kriteria` (`id`, `kode`, `nama`, `created_at`, `updated_at`) VALUES
(1, 'C1', 'Akademik', '2025-04-15 20:19:04', '2025-04-15 20:38:00'),
(2, 'C2', 'Kepribadian', '2025-04-15 20:19:04', '2025-04-15 20:38:11');

-- --------------------------------------------------------

--
-- Table structure for table `matriks_nilai_kriteria`
--

CREATE TABLE `matriks_nilai_kriteria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nilai` double NOT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id_banding` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matriks_nilai_kriteria`
--

INSERT INTO `matriks_nilai_kriteria` (`id`, `nilai`, `kriteria_id`, `kategori_id`, `kategori_id_banding`, `created_at`, `updated_at`) VALUES
(10, 0.65359477124183, 2, 1, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(11, 0.69284064665127, 2, 1, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(12, 0.55555555555556, 2, 1, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(13, 0.2156862745098, 2, 2, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(14, 0.23094688221709, 2, 2, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(15, 0.33333333333333, 2, 2, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(16, 0.13071895424837, 2, 3, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(17, 0.07621247113164, 2, 3, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(18, 0.11111111111111, 2, 3, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(37, 0.65359477124183, 1, 1, 1, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(38, 0.69284064665127, 1, 1, 2, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(39, 0.55555555555556, 1, 1, 3, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(40, 0.2156862745098, 1, 2, 1, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(41, 0.23094688221709, 1, 2, 2, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(42, 0.33333333333333, 1, 2, 3, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(43, 0.13071895424837, 1, 3, 1, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(44, 0.07621247113164, 1, 3, 2, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(45, 0.11111111111111, 1, 3, 3, '2025-04-15 21:18:30', '2025-04-15 21:18:30');

-- --------------------------------------------------------

--
-- Table structure for table `matriks_nilai_prioritas_kriteria`
--

CREATE TABLE `matriks_nilai_prioritas_kriteria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `prioritas` double NOT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matriks_nilai_prioritas_kriteria`
--

INSERT INTO `matriks_nilai_prioritas_kriteria` (`id`, `prioritas`, `kriteria_id`, `kategori_id`, `created_at`, `updated_at`) VALUES
(4, 0.63399699114955, 2, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(5, 0.25998883002007, 2, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(6, 0.10601417883037, 2, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(13, 0.63399699114955, 1, 1, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(14, 0.25998883002007, 1, 2, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(15, 0.10601417883037, 1, 3, '2025-04-15 21:18:30', '2025-04-15 21:18:30');

-- --------------------------------------------------------

--
-- Table structure for table `matriks_nilai_prioritas_utama`
--

CREATE TABLE `matriks_nilai_prioritas_utama` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `prioritas` double NOT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matriks_nilai_prioritas_utama`
--

INSERT INTO `matriks_nilai_prioritas_utama` (`id`, `prioritas`, `kriteria_id`, `created_at`, `updated_at`) VALUES
(1, 0.63560824846735, 1, '2025-04-15 21:51:19', '2025-04-15 21:51:19'),
(2, 0.26052591579267, 2, '2025-04-15 21:51:19', '2025-04-15 21:51:19');

-- --------------------------------------------------------

--
-- Table structure for table `matriks_nilai_utama`
--

CREATE TABLE `matriks_nilai_utama` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nilai` double NOT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `kriteria_id_banding` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matriks_nilai_utama`
--

INSERT INTO `matriks_nilai_utama` (`id`, `nilai`, `kriteria_id`, `kriteria_id_banding`, `created_at`, `updated_at`) VALUES
(1, 0.65359477124183, 1, 1, '2025-04-15 21:51:19', '2025-04-15 21:51:19'),
(2, 0.69767441860465, 1, 2, '2025-04-15 21:51:19', '2025-04-15 21:51:19'),
(4, 0.2156862745098, 2, 1, '2025-04-15 21:51:19', '2025-04-15 21:51:19'),
(5, 0.23255813953488, 2, 2, '2025-04-15 21:51:19', '2025-04-15 21:51:19');

-- --------------------------------------------------------

--
-- Table structure for table `matriks_penjumlahan_kriteria`
--

CREATE TABLE `matriks_penjumlahan_kriteria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nilai` double NOT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id_banding` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matriks_penjumlahan_kriteria`
--

INSERT INTO `matriks_penjumlahan_kriteria` (`id`, `nilai`, `kriteria_id`, `kategori_id`, `kategori_id_banding`, `created_at`, `updated_at`) VALUES
(10, 0.63399699114955, 2, 1, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(11, 0.77996649006021, 2, 1, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(12, 0.53007089415185, 2, 1, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(13, 0.20921900707935, 2, 2, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(14, 0.25998883002007, 2, 2, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(15, 0.31804253649111, 2, 2, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(16, 0.12679939822991, 2, 3, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(17, 0.085796313906623, 2, 3, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(18, 0.10601417883037, 2, 3, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(37, 0.63399699114955, 1, 1, 1, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(38, 0.77996649006021, 1, 1, 2, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(39, 0.53007089415185, 1, 1, 3, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(40, 0.20921900707935, 1, 2, 1, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(41, 0.25998883002007, 1, 2, 2, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(42, 0.31804253649111, 1, 2, 3, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(43, 0.12679939822991, 1, 3, 1, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(44, 0.085796313906623, 1, 3, 2, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(45, 0.10601417883037, 1, 3, 3, '2025-04-15 21:18:30', '2025-04-15 21:18:30');

-- --------------------------------------------------------

--
-- Table structure for table `matriks_penjumlahan_prioritas_kriteria`
--

CREATE TABLE `matriks_penjumlahan_prioritas_kriteria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `prioritas` double NOT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matriks_penjumlahan_prioritas_kriteria`
--

INSERT INTO `matriks_penjumlahan_prioritas_kriteria` (`id`, `prioritas`, `kriteria_id`, `kategori_id`, `created_at`, `updated_at`) VALUES
(4, 3.0663148287766, 2, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(5, 3.0280161402694, 2, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(6, 3.00535168486, 2, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(13, 3.0663148287766, 1, 1, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(14, 3.0280161402694, 1, 2, '2025-04-15 21:18:30', '2025-04-15 21:18:30'),
(15, 3.00535168486, 1, 3, '2025-04-15 21:18:30', '2025-04-15 21:18:30');

-- --------------------------------------------------------

--
-- Table structure for table `matriks_penjumlahan_prioritas_utama`
--

CREATE TABLE `matriks_penjumlahan_prioritas_utama` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `prioritas` double NOT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matriks_penjumlahan_prioritas_utama`
--

INSERT INTO `matriks_penjumlahan_prioritas_utama` (`id`, `prioritas`, `kriteria_id`, `created_at`, `updated_at`) VALUES
(1, 3.0467118373854, 1, '2025-04-15 21:51:19', '2025-04-15 21:51:19'),
(2, 3.001137689615, 2, '2025-04-15 21:51:19', '2025-04-15 21:51:19');

-- --------------------------------------------------------

--
-- Table structure for table `matriks_penjumlahan_utama`
--

CREATE TABLE `matriks_penjumlahan_utama` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nilai` double NOT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `kriteria_id_banding` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matriks_penjumlahan_utama`
--

INSERT INTO `matriks_penjumlahan_utama` (`id`, `nilai`, `kriteria_id`, `kriteria_id_banding`, `created_at`, `updated_at`) VALUES
(1, 0.63560824846735, 1, 1, '2025-04-15 21:51:19', '2025-04-15 21:51:19'),
(2, 0.78157774737801, 1, 2, '2025-04-15 21:51:19', '2025-04-15 21:51:19'),
(4, 0.20975072199423, 2, 1, '2025-04-15 21:51:19', '2025-04-15 21:51:19'),
(5, 0.26052591579267, 2, 2, '2025-04-15 21:51:19', '2025-04-15 21:51:19');

-- --------------------------------------------------------

--
-- Table structure for table `matriks_perbandingan_kriteria`
--

CREATE TABLE `matriks_perbandingan_kriteria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nilai` double DEFAULT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id_banding` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matriks_perbandingan_kriteria`
--

INSERT INTO `matriks_perbandingan_kriteria` (`id`, `nilai`, `kriteria_id`, `kategori_id`, `kategori_id_banding`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(2, 3, 1, 1, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(3, 5, 1, 1, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(4, 0.33, 1, 2, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(5, 1, 1, 2, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(6, 3, 1, 2, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(7, 0.2, 1, 3, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(8, 0.33, 1, 3, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(9, 1, 1, 3, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(10, 1, 2, 1, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(11, 3, 2, 1, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(12, 5, 2, 1, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(13, 0.33, 2, 2, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(14, 1, 2, 2, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(15, 3, 2, 2, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(16, 0.2, 2, 3, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(17, 0.33, 2, 3, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(18, 1, 2, 3, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04');

-- --------------------------------------------------------

--
-- Table structure for table `matriks_perbandingan_utama`
--

CREATE TABLE `matriks_perbandingan_utama` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nilai` double DEFAULT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `kriteria_id_banding` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matriks_perbandingan_utama`
--

INSERT INTO `matriks_perbandingan_utama` (`id`, `nilai`, `kriteria_id`, `kriteria_id_banding`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(2, 3, 1, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(4, 0.33, 2, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(5, 1, 2, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2023_09_25_112653_create_kriterias_table', 1),
(5, '2023_09_25_113116_create_kategoris_table', 1),
(6, '2023_09_25_113734_create_sub_kriterias_table', 1),
(7, '2023_10_04_132310_create_index_random_consistency_table', 1),
(8, '2023_10_04_132325_create_matriks_utama_table', 1),
(9, '2023_10_14_132325_create_matriks_kriteria_table', 1),
(10, '2023_10_20_230358_create_alternatifs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penilaian`
--

CREATE TABLE `penilaian` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `alternatif_id` bigint(20) UNSIGNED NOT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `sub_kriteria_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('Ea20iCYrNHnDM5iliciXMItj8kQitCe3HHfdrBGZ', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:137.0) Gecko/20100101 Firefox/137.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiWnBYNFF5TkxPZ2loU3dvUjRVUE1hZlFhb3BTclRrOHFIRWhrUUJ3MCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQva2F0ZWdvcmkiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1744791151);

-- --------------------------------------------------------

--
-- Table structure for table `sub_kriteria`
--

CREATE TABLE `sub_kriteria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `kriteria_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_kriteria`
--

INSERT INTO `sub_kriteria` (`id`, `nama`, `kriteria_id`, `kategori_id`, `created_at`, `updated_at`) VALUES
(1, 'Baik', 1, 1, '2025-04-15 20:19:04', '2025-04-15 20:58:31'),
(2, 'Cukup', 1, 2, '2025-04-15 20:19:04', '2025-04-15 20:58:40'),
(3, 'Kurang', 1, 3, '2025-04-15 20:19:04', '2025-04-15 20:58:52'),
(4, 'AA', 2, 1, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(5, 'BB', 2, 2, '2025-04-15 20:19:04', '2025-04-15 20:19:04'),
(6, 'CC', 2, 3, '2025-04-15 20:19:04', '2025-04-15 20:19:04');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', '2025-04-15 20:19:04', '$2y$12$0B7q4Ms8IWWMCY1E3LFkNudh3Mrrlh6kmNHG1S71RnjDsnwm.OW8K', 'CU35titEJPk5eWaXp8Ua2qrV6cjPSpqpBnBQSIYA9Pb2TCcDmAkvHVLRoumY', '2025-04-15 20:19:04', '2025-04-15 20:22:27');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alternatif`
--
ALTER TABLE `alternatif`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `hasil_solusi_ahp`
--
ALTER TABLE `hasil_solusi_ahp`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hasil_solusi_ahp_alternatif_id_foreign` (`alternatif_id`);

--
-- Indexes for table `index_random_consistency`
--
ALTER TABLE `index_random_consistency`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kriteria`
--
ALTER TABLE `kriteria`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kriteria_kode_unique` (`kode`);

--
-- Indexes for table `matriks_nilai_kriteria`
--
ALTER TABLE `matriks_nilai_kriteria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matriks_nilai_kriteria_kriteria_id_foreign` (`kriteria_id`),
  ADD KEY `matriks_nilai_kriteria_kategori_id_foreign` (`kategori_id`),
  ADD KEY `matriks_nilai_kriteria_kategori_id_banding_foreign` (`kategori_id_banding`);

--
-- Indexes for table `matriks_nilai_prioritas_kriteria`
--
ALTER TABLE `matriks_nilai_prioritas_kriteria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matriks_nilai_prioritas_kriteria_kriteria_id_foreign` (`kriteria_id`),
  ADD KEY `matriks_nilai_prioritas_kriteria_kategori_id_foreign` (`kategori_id`);

--
-- Indexes for table `matriks_nilai_prioritas_utama`
--
ALTER TABLE `matriks_nilai_prioritas_utama`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matriks_nilai_prioritas_utama_kriteria_id_foreign` (`kriteria_id`);

--
-- Indexes for table `matriks_nilai_utama`
--
ALTER TABLE `matriks_nilai_utama`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matriks_nilai_utama_kriteria_id_foreign` (`kriteria_id`),
  ADD KEY `matriks_nilai_utama_kriteria_id_banding_foreign` (`kriteria_id_banding`);

--
-- Indexes for table `matriks_penjumlahan_kriteria`
--
ALTER TABLE `matriks_penjumlahan_kriteria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matriks_penjumlahan_kriteria_kriteria_id_foreign` (`kriteria_id`),
  ADD KEY `matriks_penjumlahan_kriteria_kategori_id_foreign` (`kategori_id`),
  ADD KEY `matriks_penjumlahan_kriteria_kategori_id_banding_foreign` (`kategori_id_banding`);

--
-- Indexes for table `matriks_penjumlahan_prioritas_kriteria`
--
ALTER TABLE `matriks_penjumlahan_prioritas_kriteria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matriks_penjumlahan_prioritas_kriteria_kriteria_id_foreign` (`kriteria_id`),
  ADD KEY `matriks_penjumlahan_prioritas_kriteria_kategori_id_foreign` (`kategori_id`);

--
-- Indexes for table `matriks_penjumlahan_prioritas_utama`
--
ALTER TABLE `matriks_penjumlahan_prioritas_utama`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matriks_penjumlahan_prioritas_utama_kriteria_id_foreign` (`kriteria_id`);

--
-- Indexes for table `matriks_penjumlahan_utama`
--
ALTER TABLE `matriks_penjumlahan_utama`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matriks_penjumlahan_utama_kriteria_id_foreign` (`kriteria_id`),
  ADD KEY `matriks_penjumlahan_utama_kriteria_id_banding_foreign` (`kriteria_id_banding`);

--
-- Indexes for table `matriks_perbandingan_kriteria`
--
ALTER TABLE `matriks_perbandingan_kriteria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matriks_perbandingan_kriteria_kriteria_id_foreign` (`kriteria_id`),
  ADD KEY `matriks_perbandingan_kriteria_kategori_id_foreign` (`kategori_id`),
  ADD KEY `matriks_perbandingan_kriteria_kategori_id_banding_foreign` (`kategori_id_banding`);

--
-- Indexes for table `matriks_perbandingan_utama`
--
ALTER TABLE `matriks_perbandingan_utama`
  ADD PRIMARY KEY (`id`),
  ADD KEY `matriks_perbandingan_utama_kriteria_id_foreign` (`kriteria_id`),
  ADD KEY `matriks_perbandingan_utama_kriteria_id_banding_foreign` (`kriteria_id_banding`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `penilaian`
--
ALTER TABLE `penilaian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `penilaian_alternatif_id_foreign` (`alternatif_id`),
  ADD KEY `penilaian_kriteria_id_foreign` (`kriteria_id`),
  ADD KEY `penilaian_sub_kriteria_id_foreign` (`sub_kriteria_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sub_kriteria`
--
ALTER TABLE `sub_kriteria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sub_kriteria_kriteria_id_foreign` (`kriteria_id`),
  ADD KEY `sub_kriteria_kategori_id_foreign` (`kategori_id`);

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
-- AUTO_INCREMENT for table `alternatif`
--
ALTER TABLE `alternatif`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hasil_solusi_ahp`
--
ALTER TABLE `hasil_solusi_ahp`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `index_random_consistency`
--
ALTER TABLE `index_random_consistency`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `kriteria`
--
ALTER TABLE `kriteria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `matriks_nilai_kriteria`
--
ALTER TABLE `matriks_nilai_kriteria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `matriks_nilai_prioritas_kriteria`
--
ALTER TABLE `matriks_nilai_prioritas_kriteria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `matriks_nilai_prioritas_utama`
--
ALTER TABLE `matriks_nilai_prioritas_utama`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `matriks_nilai_utama`
--
ALTER TABLE `matriks_nilai_utama`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `matriks_penjumlahan_kriteria`
--
ALTER TABLE `matriks_penjumlahan_kriteria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `matriks_penjumlahan_prioritas_kriteria`
--
ALTER TABLE `matriks_penjumlahan_prioritas_kriteria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `matriks_penjumlahan_prioritas_utama`
--
ALTER TABLE `matriks_penjumlahan_prioritas_utama`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `matriks_penjumlahan_utama`
--
ALTER TABLE `matriks_penjumlahan_utama`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `matriks_perbandingan_kriteria`
--
ALTER TABLE `matriks_perbandingan_kriteria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `matriks_perbandingan_utama`
--
ALTER TABLE `matriks_perbandingan_utama`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `penilaian`
--
ALTER TABLE `penilaian`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `sub_kriteria`
--
ALTER TABLE `sub_kriteria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `hasil_solusi_ahp`
--
ALTER TABLE `hasil_solusi_ahp`
  ADD CONSTRAINT `hasil_solusi_ahp_alternatif_id_foreign` FOREIGN KEY (`alternatif_id`) REFERENCES `alternatif` (`id`);

--
-- Constraints for table `matriks_nilai_kriteria`
--
ALTER TABLE `matriks_nilai_kriteria`
  ADD CONSTRAINT `matriks_nilai_kriteria_kategori_id_banding_foreign` FOREIGN KEY (`kategori_id_banding`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `matriks_nilai_kriteria_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `matriks_nilai_kriteria_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);

--
-- Constraints for table `matriks_nilai_prioritas_kriteria`
--
ALTER TABLE `matriks_nilai_prioritas_kriteria`
  ADD CONSTRAINT `matriks_nilai_prioritas_kriteria_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `matriks_nilai_prioritas_kriteria_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);

--
-- Constraints for table `matriks_nilai_prioritas_utama`
--
ALTER TABLE `matriks_nilai_prioritas_utama`
  ADD CONSTRAINT `matriks_nilai_prioritas_utama_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);

--
-- Constraints for table `matriks_nilai_utama`
--
ALTER TABLE `matriks_nilai_utama`
  ADD CONSTRAINT `matriks_nilai_utama_kriteria_id_banding_foreign` FOREIGN KEY (`kriteria_id_banding`) REFERENCES `kriteria` (`id`),
  ADD CONSTRAINT `matriks_nilai_utama_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);

--
-- Constraints for table `matriks_penjumlahan_kriteria`
--
ALTER TABLE `matriks_penjumlahan_kriteria`
  ADD CONSTRAINT `matriks_penjumlahan_kriteria_kategori_id_banding_foreign` FOREIGN KEY (`kategori_id_banding`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `matriks_penjumlahan_kriteria_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `matriks_penjumlahan_kriteria_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);

--
-- Constraints for table `matriks_penjumlahan_prioritas_kriteria`
--
ALTER TABLE `matriks_penjumlahan_prioritas_kriteria`
  ADD CONSTRAINT `matriks_penjumlahan_prioritas_kriteria_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `matriks_penjumlahan_prioritas_kriteria_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);

--
-- Constraints for table `matriks_penjumlahan_prioritas_utama`
--
ALTER TABLE `matriks_penjumlahan_prioritas_utama`
  ADD CONSTRAINT `matriks_penjumlahan_prioritas_utama_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);

--
-- Constraints for table `matriks_penjumlahan_utama`
--
ALTER TABLE `matriks_penjumlahan_utama`
  ADD CONSTRAINT `matriks_penjumlahan_utama_kriteria_id_banding_foreign` FOREIGN KEY (`kriteria_id_banding`) REFERENCES `kriteria` (`id`),
  ADD CONSTRAINT `matriks_penjumlahan_utama_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);

--
-- Constraints for table `matriks_perbandingan_kriteria`
--
ALTER TABLE `matriks_perbandingan_kriteria`
  ADD CONSTRAINT `matriks_perbandingan_kriteria_kategori_id_banding_foreign` FOREIGN KEY (`kategori_id_banding`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `matriks_perbandingan_kriteria_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `matriks_perbandingan_kriteria_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);

--
-- Constraints for table `matriks_perbandingan_utama`
--
ALTER TABLE `matriks_perbandingan_utama`
  ADD CONSTRAINT `matriks_perbandingan_utama_kriteria_id_banding_foreign` FOREIGN KEY (`kriteria_id_banding`) REFERENCES `kriteria` (`id`),
  ADD CONSTRAINT `matriks_perbandingan_utama_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);

--
-- Constraints for table `penilaian`
--
ALTER TABLE `penilaian`
  ADD CONSTRAINT `penilaian_alternatif_id_foreign` FOREIGN KEY (`alternatif_id`) REFERENCES `alternatif` (`id`),
  ADD CONSTRAINT `penilaian_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`),
  ADD CONSTRAINT `penilaian_sub_kriteria_id_foreign` FOREIGN KEY (`sub_kriteria_id`) REFERENCES `sub_kriteria` (`id`);

--
-- Constraints for table `sub_kriteria`
--
ALTER TABLE `sub_kriteria`
  ADD CONSTRAINT `sub_kriteria_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `sub_kriteria_kriteria_id_foreign` FOREIGN KEY (`kriteria_id`) REFERENCES `kriteria` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
