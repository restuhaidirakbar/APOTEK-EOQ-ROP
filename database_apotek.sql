-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 25, 2026 at 05:20 PM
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
-- Database: `database_apotek`
--

-- --------------------------------------------------------

--
-- Table structure for table `barang_keluar`
--

CREATE TABLE `barang_keluar` (
  `id` int(11) NOT NULL,
  `id_batch` int(11) NOT NULL,
  `id_user` int(11) NOT NULL COMMENT 'staff_gudang yang input',
  `jumlah` int(11) NOT NULL,
  `tanggal_keluar` date NOT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barang_keluar`
--

INSERT INTO `barang_keluar` (`id`, `id_batch`, `id_user`, `jumlah`, `tanggal_keluar`, `keterangan`, `created_at`, `updated_at`) VALUES
(4, 6, 8, 15, '2026-04-21', '', '2026-04-21 07:55:10', '2026-04-21 07:55:10'),
(5, 15, 8, 5, '2026-04-21', '', '2026-04-21 07:58:30', '2026-04-21 07:58:30'),
(6, 1, 8, 8, '2026-04-21', '', '2026-04-21 07:59:07', '2026-04-21 07:59:07');

-- --------------------------------------------------------

--
-- Table structure for table `barang_masuk`
--

CREATE TABLE `barang_masuk` (
  `id` int(11) NOT NULL,
  `id_batch` int(11) NOT NULL,
  `id_user` int(11) NOT NULL COMMENT 'staff_gudang yang input',
  `id_pemesanan` int(11) DEFAULT NULL,
  `no_surat_jalan` varchar(100) DEFAULT NULL,
  `jumlah` int(11) NOT NULL,
  `tanggal_masuk` date NOT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barang_masuk`
--

INSERT INTO `barang_masuk` (`id`, `id_batch`, `id_user`, `id_pemesanan`, `no_surat_jalan`, `jumlah`, `tanggal_masuk`, `keterangan`, `created_at`, `updated_at`) VALUES
(11, 19, 8, NULL, 'SJ-20260507-9-0001', 20, '2026-05-07', '', '2026-05-07 09:47:14', '2026-05-07 09:47:14');

-- --------------------------------------------------------

--
-- Table structure for table `batch_obat`
--

CREATE TABLE `batch_obat` (
  `id` int(11) NOT NULL,
  `id_obat` int(11) NOT NULL,
  `no_batch` varchar(100) NOT NULL,
  `tanggal_produksi` date NOT NULL,
  `tanggal_expired` date NOT NULL,
  `stok_awal` int(11) NOT NULL DEFAULT 0,
  `stok_sisa` int(11) NOT NULL DEFAULT 0,
  `harga_beli` decimal(10,2) DEFAULT NULL,
  `harga_jual` decimal(10,2) DEFAULT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `no_faktur` varchar(100) DEFAULT NULL,
  `lokasi_rak` varchar(50) DEFAULT NULL,
  `status` enum('aktif','hampir_expired','expired','habis') NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `batch_obat`
--

INSERT INTO `batch_obat` (`id`, `id_obat`, `no_batch`, `tanggal_produksi`, `tanggal_expired`, `stok_awal`, `stok_sisa`, `harga_beli`, `harga_jual`, `supplier_id`, `no_faktur`, `lokasi_rak`, `status`, `created_at`, `updated_at`) VALUES
(1, 11, 'BATCTH001', '2026-03-20', '2026-06-20', 10, 2, NULL, NULL, NULL, NULL, 'Rak B', 'hampir_expired', '2026-03-20 08:23:56', '2026-06-19 07:51:31'),
(4, 2, 'BATCTH001', '2026-03-25', '2027-03-25', 100, 100, NULL, NULL, NULL, NULL, NULL, 'aktif', '2026-03-24 22:13:33', '2026-06-19 07:51:31'),
(5, 2, 'BATCH-TEST-001', '2026-03-28', '2026-04-02', 100, 40, NULL, NULL, NULL, NULL, NULL, 'expired', NULL, '2026-06-19 07:51:31'),
(6, 1, 'BATCH-TEST-002', '2026-03-28', '2026-03-30', 50, 10, NULL, NULL, NULL, NULL, 'Rak 02 Lemari B', 'expired', NULL, '2026-06-19 07:51:31'),
(9, 8, 'BATCTH001113', '2026-01-01', '2026-03-31', 20, 20, 0.00, 0.00, NULL, '32131232131', NULL, 'expired', '2026-03-28 22:14:01', '2026-06-19 07:51:31'),
(11, 2, '5435435', '2025-12-30', '2026-04-30', 200, 200, 10000.00, 0.00, NULL, '23231312', NULL, 'expired', '2026-03-31 00:36:43', '2026-06-19 07:51:31'),
(12, 8, '435453', '2025-12-31', '2026-04-30', 20, 20, 10000.00, 0.00, NULL, '3123232', NULL, 'expired', '2026-03-31 00:36:43', '2026-06-19 07:51:31'),
(15, 11, '21331313', '2025-09-02', '2026-11-27', 20, 5, 0.00, 0.00, NULL, '312312312', NULL, 'aktif', '2026-04-05 15:46:52', '2026-06-19 07:51:31'),
(16, 2, 'BATCTH0011147', '2026-04-01', '2026-07-25', 200, 200, 0.00, 0.00, NULL, '213123123120', NULL, 'aktif', '2026-04-12 19:36:11', '2026-06-19 07:51:31'),
(17, 2, '123213123', '2026-04-13', '2026-04-30', 200, 200, 0.00, 0.00, NULL, '', NULL, 'expired', '2026-04-14 01:33:01', '2026-06-19 07:51:31'),
(18, 8, '5435435', '2026-04-06', '2026-05-06', 20, 20, 0.00, 0.00, NULL, '', NULL, 'expired', '2026-04-14 01:33:39', '2026-06-19 07:51:31'),
(19, 11, 'B012345', '2026-01-12', '2027-10-12', 20, 20, 0.00, 0.00, NULL, '', NULL, 'aktif', '2026-05-07 09:47:14', '2026-06-19 07:51:31');

-- --------------------------------------------------------

--
-- Table structure for table `detail_laporan_expired`
--

CREATE TABLE `detail_laporan_expired` (
  `id` int(11) NOT NULL,
  `id_laporan` int(11) NOT NULL,
  `id_batch` int(11) NOT NULL,
  `stok_sisa` int(11) NOT NULL,
  `rekomendasi_pemesanan` int(11) DEFAULT NULL COMMENT 'jumlah rekomendasi EOQ',
  `catatan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_laporan_expired`
--

INSERT INTO `detail_laporan_expired` (`id`, `id_laporan`, `id_batch`, `stok_sisa`, `rekomendasi_pemesanan`, `catatan`) VALUES
(22, 5, 17, 200, 0, NULL),
(23, 6, 5, 40, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `detail_pemesanan`
--

CREATE TABLE `detail_pemesanan` (
  `id` int(11) NOT NULL,
  `id_pemesanan` int(11) NOT NULL,
  `id_obat` int(11) NOT NULL,
  `jumlah_pesan` int(11) NOT NULL,
  `jumlah_diterima` int(11) DEFAULT 0,
  `harga_beli` decimal(10,2) DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `detail_pengajuan`
--

CREATE TABLE `detail_pengajuan` (
  `id` int(11) NOT NULL,
  `id_pengajuan` int(11) NOT NULL,
  `id_obat` int(11) NOT NULL,
  `jumlah_diajukan` int(11) NOT NULL,
  `jumlah_disetujui` int(11) DEFAULT NULL COMMENT 'diisi jika kepala toko menyetujui',
  `catatan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_pengajuan`
--

INSERT INTO `detail_pengajuan` (`id`, `id_pengajuan`, `id_obat`, `jumlah_diajukan`, `jumlah_disetujui`, `catatan`) VALUES
(31, 10, 11, 20, 20, ''),
(33, 12, 34, 83, 83, '');

-- --------------------------------------------------------

--
-- Table structure for table `detail_stok_opname`
--

CREATE TABLE `detail_stok_opname` (
  `id` int(11) NOT NULL,
  `id_opname` int(11) NOT NULL,
  `id_batch` int(11) NOT NULL,
  `stok_sistem` int(11) NOT NULL,
  `stok_fisik` int(11) NOT NULL,
  `selisih` int(11) GENERATED ALWAYS AS (`stok_fisik` - `stok_sistem`) STORED,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laporan_expired`
--

CREATE TABLE `laporan_expired` (
  `id` int(11) NOT NULL,
  `id_user_pembuat` int(11) NOT NULL COMMENT 'staff_gudang yang buat laporan',
  `id_user_tujuan` int(11) NOT NULL COMMENT 'admin yang dituju',
  `tanggal_laporan` date NOT NULL,
  `judul_laporan` varchar(255) NOT NULL,
  `isi_laporan` text NOT NULL,
  `status` enum('draft','dikirim','dibaca','diproses','selesai') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laporan_expired`
--

INSERT INTO `laporan_expired` (`id`, `id_user_pembuat`, `id_user_tujuan`, `tanggal_laporan`, `judul_laporan`, `isi_laporan`, `status`, `created_at`, `updated_at`) VALUES
(5, 8, 3, '2026-05-07', 'Laporan Obat Expired Maret 2026', 'stok amocilin masih 200 jirr', 'diproses', '2026-05-07 07:51:42', '2026-05-07 08:47:29'),
(6, 8, 3, '2026-06-04', 'Obat expired Juni 2026', 'obat yang expired tersisa 40\n\n[Tindak Lanjut: sudah dimusnahkan.]', 'selesai', '2026-06-04 09:42:05', '2026-06-04 09:42:57');

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi_stok`
--

CREATE TABLE `notifikasi_stok` (
  `id` int(11) NOT NULL,
  `id_batch` int(11) DEFAULT NULL,
  `id_obat` int(11) DEFAULT NULL,
  `tipe_notifikasi` enum('stok_menipis','hampir_expired','expired','stok_habis') NOT NULL,
  `pesan` varchar(255) NOT NULL,
  `nilai` int(11) DEFAULT NULL,
  `status` enum('belum_dibaca','sudah_dibaca','ditindaklanjuti') DEFAULT 'belum_dibaca',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifikasi_stok`
--

INSERT INTO `notifikasi_stok` (`id`, `id_batch`, `id_obat`, `tipe_notifikasi`, `pesan`, `nilai`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 11, 'stok_menipis', '📦 Stok obat cartisol 900 mg tersisa 10 (minimal 10)', 10, 'belum_dibaca', '2026-03-28 09:23:44', '2026-05-25 10:58:49'),
(2, 6, NULL, 'hampir_expired', '⚠️ PERINGATAN! Batch BATCH-TEST-002 - Paracetamol 500mg akan expired dalam 1 hari (2026-03-30). Segera lakukan pemesanan kembali', 1, 'belum_dibaca', '2026-03-28 09:23:56', '2026-05-25 10:58:49'),
(3, 5, NULL, 'hampir_expired', '⚠️ PERINGATAN! Batch BATCH-TEST-001 - Amoxicillin 500mg akan expired dalam 4 hari (2026-04-02). Segera lakukan pemesanan kembali', 4, 'belum_dibaca', '2026-03-28 09:23:56', '2026-05-25 10:58:49'),
(6, 9, NULL, 'hampir_expired', '⚠️ PERINGATAN! Batch BATCTH001113 - Antasida DOEN akan expired dalam 1 hari (2026-03-31). Segera lakukan pemesanan kembali', 1, 'belum_dibaca', '2026-03-29 09:33:50', '2026-05-25 10:58:49'),
(8, 6, NULL, 'expired', '❌ KRITICAL! Batch BATCH-TEST-002 - Paracetamol 500mg SUDAH EXPIRED! Stok sisa: 25. Segera Lakukan Pemusnahan', 25, 'belum_dibaca', '2026-03-31 00:27:25', '2026-05-25 10:58:49'),
(9, 11, NULL, 'hampir_expired', '📅 Batch 5435435 - Amoxicillin 500mg akan expired dalam 29 hari (2026-04-30).', 29, 'belum_dibaca', '2026-03-31 01:37:41', '2026-05-25 10:58:49'),
(10, 12, NULL, 'hampir_expired', '📅 Batch 435453 - Antasida DOEN akan expired dalam 29 hari (2026-04-30).', 29, 'belum_dibaca', '2026-03-31 01:37:41', '2026-05-25 10:58:49'),
(13, 9, NULL, 'expired', '❌ KRITICAL! Batch BATCTH001113 - Antasida DOEN SUDAH EXPIRED! Stok sisa: 20. Segera Lakukan Pemusnahan', 20, 'belum_dibaca', '2026-04-02 18:00:21', '2026-05-25 10:58:49'),
(15, 5, NULL, 'expired', '❌ KRITICAL! Batch BATCH-TEST-001 - Amoxicillin 500mg SUDAH EXPIRED! Stok sisa: 50. Segera Lakukan Pemusnahan', 50, 'belum_dibaca', '2026-04-02 18:00:21', '2026-05-25 10:58:49'),
(17, 17, NULL, 'hampir_expired', '📅 Batch 123213123 - Amoxicillin 500mg akan expired dalam 15 hari (2026-04-30).', 15, 'belum_dibaca', '2026-04-14 01:33:22', '2026-05-25 10:58:49'),
(18, 18, NULL, 'hampir_expired', '📅 Batch 5435435 - Antasida DOEN akan expired dalam 21 hari (2026-05-06).', 21, 'belum_dibaca', '2026-04-14 01:42:07', '2026-05-25 10:58:49'),
(19, 11, NULL, 'expired', '❌ KRITICAL! Batch 5435435 - Amoxicillin 500mg SUDAH EXPIRED! Stok sisa: 200. Segera Lakukan Pemusnahan!', 200, 'belum_dibaca', '2026-05-07 07:31:17', '2026-05-25 10:58:49'),
(20, 12, NULL, 'expired', '❌ KRITICAL! Batch 435453 - Antasida DOEN SUDAH EXPIRED! Stok sisa: 20. Segera Lakukan Pemusnahan!', 20, 'belum_dibaca', '2026-05-07 07:31:17', '2026-05-25 10:58:49'),
(22, 17, NULL, 'expired', '❌ KRITICAL! Batch 123213123 - Amoxicillin 500mg SUDAH EXPIRED! Stok sisa: 200. Segera Lakukan Pemusnahan!', 200, 'belum_dibaca', '2026-05-07 07:31:17', '2026-05-25 10:58:49'),
(23, 18, NULL, 'expired', '❌ KRITICAL! Batch 5435435 - Antasida DOEN SUDAH EXPIRED! Stok sisa: 20. Segera Lakukan Pemusnahan!', 20, 'belum_dibaca', '2026-05-07 07:31:17', '2026-05-25 10:58:49'),
(24, 1, NULL, 'hampir_expired', '📅 Batch BATCTH001 - cartisol 900 mg akan expired dalam 25 hari (2026-06-20).', 25, 'belum_dibaca', '2026-05-25 07:35:49', '2026-05-25 10:58:49');

-- --------------------------------------------------------

--
-- Table structure for table `obat`
--

CREATE TABLE `obat` (
  `id` int(11) NOT NULL,
  `kode_obat` varchar(50) NOT NULL,
  `nama_obat` varchar(255) NOT NULL,
  `satuan` varchar(50) NOT NULL COMMENT 'strip, tablet, botol, dll',
  `kategori` varchar(100) DEFAULT NULL,
  `golongan` enum('Bebas','Bebas Terbatas','Keras','Psikotropika','Narkotika') DEFAULT NULL,
  `rak` varchar(20) DEFAULT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `stok_minimum` int(11) NOT NULL DEFAULT 10,
  `harga_beli` decimal(10,2) DEFAULT NULL,
  `harga_jual` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `obat`
--

INSERT INTO `obat` (`id`, `kode_obat`, `nama_obat`, `satuan`, `kategori`, `golongan`, `rak`, `supplier_id`, `stok_minimum`, `harga_beli`, `harga_jual`, `created_at`, `updated_at`) VALUES
(1, 'OBT001', 'Paracetamol 500mg', 'strip', NULL, NULL, NULL, NULL, 100, 5000.00, 7500.00, '2026-02-28 19:00:00', '2026-02-28 19:00:00'),
(2, 'OBT002', 'Amoxicillin 500mg', 'strip', NULL, NULL, NULL, NULL, 100, 8000.00, 12000.00, '2026-02-28 19:00:00', '2026-02-28 19:00:00'),
(4, 'OBT004', 'CTM 4mg', 'strip', NULL, NULL, NULL, NULL, 30, 2000.00, 3500.00, '2026-02-28 19:00:00', '2026-02-28 19:00:00'),
(5, 'OBT005', 'Dexamethasone 0.5mg', 'strip', NULL, NULL, NULL, NULL, 15, 3000.00, 5000.00, '2026-02-28 19:00:00', '2026-02-28 19:00:00'),
(7, 'OBT007', 'Ranitidine 150mg', 'strip', NULL, NULL, NULL, NULL, 20, 5500.00, 8500.00, '2026-02-28 19:00:00', '2026-02-28 19:00:00'),
(8, 'OBT008', 'Antasida DOEN', 'botol', NULL, NULL, NULL, NULL, 10, 12000.00, 18000.00, '2026-02-28 19:00:00', '2026-02-28 19:00:00'),
(9, 'OBT009', 'Betadine 15ml', 'botol', NULL, NULL, NULL, NULL, 10, 15000.00, 22000.00, '2026-02-28 19:00:00', '2026-02-28 19:00:00'),
(11, 'OBT-20260320-011', 'cartisol 900 mg', 'botol', NULL, NULL, NULL, NULL, 10, 0.00, 0.00, '2026-03-20 07:40:21', '2026-03-20 07:40:21'),
(17, 'OBT-20260421-017', 'Lansoprazole', 'kapsul', NULL, NULL, NULL, NULL, 22, 7830.00, 11000.00, '2026-04-21 07:01:47', '2026-04-21 07:01:47'),
(18, 'OBT-20260421-018', 'Nosib', 'lainnya', NULL, NULL, NULL, NULL, 6, 11100.00, 13000.00, '2026-04-21 07:15:39', '2026-04-21 07:15:39'),
(19, 'OBT-20260421-019', 'Winatin', 'tablet', NULL, NULL, NULL, NULL, 8, 3327.00, 5000.00, '2026-04-21 07:16:16', '2026-04-21 07:16:16'),
(21, 'OBT-20260421-020', 'Mirasic 500mg', 'tablet', NULL, NULL, NULL, NULL, 130, 3000.00, 5000.00, '2026-04-21 08:06:12', '2026-04-21 08:06:12'),
(22, 'OBT-20260619-022', 'Cetirizine 10mg', 'strip', NULL, NULL, NULL, NULL, 50, 3500.00, 5000.00, '2026-06-19 06:50:20', '2026-06-19 06:50:20'),
(23, 'OBT-20260619-023', 'Ibuprofen 400mg', 'strip', NULL, NULL, NULL, NULL, 50, 6000.00, 9000.00, '2026-06-19 06:51:06', '2026-06-19 06:51:06'),
(24, 'OBT-20260619-024', 'Domperidone', 'strip', NULL, NULL, NULL, NULL, 10, 5500.00, 8000.00, '2026-06-19 06:53:10', '2026-06-19 06:53:10'),
(25, 'OBT-20260619-025', 'Ambroxol 30mg', 'strip', NULL, NULL, NULL, NULL, 50, 6500.00, 9500.00, '2026-06-19 06:53:45', '2026-06-19 06:53:45'),
(26, 'OBT-20260619-026', 'Salbutamol 2mg', 'strip', NULL, NULL, NULL, NULL, 50, 5000.00, 8000.00, '2026-06-19 06:55:02', '2026-06-19 06:55:02'),
(27, 'OBT-20260619-027', 'Metformin 500mg', 'strip', NULL, NULL, NULL, NULL, 50, 6000.00, 9000.00, '2026-06-19 06:55:56', '2026-06-19 06:55:56'),
(28, 'OBT-20260619-028', 'Ondasetron 4mg', 'strip', NULL, NULL, NULL, NULL, 50, 7500.00, 11000.00, '2026-06-19 06:56:42', '2026-06-19 06:56:42'),
(29, 'OBT-20260619-029', 'Gilmepiride 2mg', 'strip', NULL, NULL, NULL, NULL, 50, 7500.00, 11000.00, '2026-06-19 06:57:19', '2026-06-19 06:57:19'),
(30, 'OBT-20260619-030', 'Simvastatin 10mg', 'strip', NULL, NULL, NULL, NULL, 50, 8500.00, 12000.00, '2026-06-19 06:58:05', '2026-06-19 06:58:05'),
(31, 'OBT-20260619-031', 'Neo Rheumacyl', 'strip', NULL, NULL, NULL, NULL, 50, 6000.00, 9000.00, '2026-06-19 06:58:38', '2026-06-19 06:58:38'),
(32, 'OBT-20260619-032', 'Sangobion', 'strip', NULL, NULL, NULL, NULL, 50, 9000.00, 13000.00, '2026-06-19 06:59:04', '2026-06-19 06:59:04'),
(33, 'OBT-20260619-033', 'OBH Combi Batuk', 'botol', NULL, NULL, NULL, NULL, 50, 12000.00, 18000.00, '2026-06-19 06:59:45', '2026-06-19 06:59:45'),
(34, 'OBT-20260619-034', 'Enervon-C', 'strip', NULL, NULL, NULL, NULL, 50, 7500.00, 11000.00, '2026-06-19 07:00:23', '2026-06-19 07:00:23');

-- --------------------------------------------------------

--
-- Table structure for table `parameter_eoq`
--

CREATE TABLE `parameter_eoq` (
  `id` int(11) NOT NULL,
  `id_obat` int(11) NOT NULL,
  `periode` varchar(20) NOT NULL COMMENT 'Contoh: 2024-Q1, 2024',
  `tahun` year(4) NOT NULL,
  `permintaan_tahunan` int(11) NOT NULL COMMENT 'D (Demand)',
  `biaya_pemesanan` decimal(10,2) NOT NULL COMMENT 'S (Setup cost)',
  `biaya_penyimpanan` decimal(10,2) NOT NULL COMMENT 'H (Holding cost per unit)',
  `eoq_hasil` decimal(10,2) NOT NULL COMMENT '√(2DS/H)',
  `lead_time` int(11) NOT NULL COMMENT 'L dalam hari',
  `pemakaian_harian` decimal(10,2) NOT NULL COMMENT 'd',
  `safety_stock` int(11) NOT NULL,
  `rop_hasil` int(11) NOT NULL COMMENT '(d × L) + SS',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parameter_eoq`
--

INSERT INTO `parameter_eoq` (`id`, `id_obat`, `periode`, `tahun`, `permintaan_tahunan`, `biaya_pemesanan`, `biaya_penyimpanan`, `eoq_hasil`, `lead_time`, `pemakaian_harian`, `safety_stock`, `rop_hasil`, `created_at`, `updated_at`) VALUES
(5, 17, 'Tahunan', '2026', 120, 30000.00, 783.00, 95.89, 5, 0.33, 2, 4, '2026-04-21 07:10:53', '2026-04-21 07:10:53'),
(6, 18, 'Tahunan', '2026', 95, 28000.00, 1110.00, 69.23, 3, 0.26, 3, 4, '2026-04-21 07:18:55', '2026-04-21 07:18:55'),
(8, 8, 'Tahunan', '2026', 180, 50000.00, 1200.00, 122.47, 7, 0.49, 31, 34, '2026-04-21 07:25:15', '2026-04-21 07:25:15'),
(9, 2, 'Tahunan', '2026', 200, 10000.00, 800.00, 70.71, 5, 0.55, 15, 18, '2026-04-21 07:28:11', '2026-04-21 07:28:11'),
(10, 9, 'Tahunan', '2026', 50, 30000.00, 1500.00, 44.72, 3, 0.14, 1, 1, '2026-04-21 07:30:44', '2026-04-21 07:30:44'),
(11, 21, 'Tahunan', '2026', 2103, 25000.00, 300.00, 592.03, 3, 5.76, 35, 52, '2026-04-21 08:07:52', '2026-04-21 08:07:52'),
(12, 34, 'Tahunan', '2026', 120, 20000.00, 750.00, 80.00, 3, 0.33, 2, 3, '2026-06-19 07:12:22', '2026-06-19 07:12:22');

-- --------------------------------------------------------

--
-- Table structure for table `pemesanan`
--

CREATE TABLE `pemesanan` (
  `id` int(11) NOT NULL,
  `no_pemesanan` varchar(50) NOT NULL,
  `id_pengajuan` int(11) DEFAULT NULL,
  `id_user` int(11) NOT NULL COMMENT 'admin yang memesan',
  `id_supplier` int(11) NOT NULL,
  `tanggal_pesan` date NOT NULL,
  `tanggal_kirim` date DEFAULT NULL,
  `tanggal_terima` date DEFAULT NULL,
  `status` enum('dipesan','dikirim','diterima','batal') DEFAULT 'dipesan',
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_pemesanan`
--

CREATE TABLE `pengajuan_pemesanan` (
  `id` int(11) NOT NULL,
  `id_user_pengaju` int(11) NOT NULL COMMENT 'admin yang mengajukan',
  `id_user_tujuan` int(11) NOT NULL COMMENT 'kepala_toko yang dituju',
  `no_pengajuan` varchar(50) NOT NULL,
  `tanggal_pengajuan` date NOT NULL,
  `status` enum('menunggu','disetujui','ditolak','selesai') NOT NULL DEFAULT 'menunggu',
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengajuan_pemesanan`
--

INSERT INTO `pengajuan_pemesanan` (`id`, `id_user_pengaju`, `id_user_tujuan`, `no_pengajuan`, `tanggal_pengajuan`, `status`, `catatan`, `created_at`, `updated_at`) VALUES
(10, 1, 3, 'PJ-20260507-001', '2026-05-07', 'selesai', '', '2026-05-07 08:43:52', '2026-05-07 08:50:07'),
(11, 1, 3, 'PJ-20260525-011', '2026-05-25', 'disetujui', '', '2026-05-25 10:40:50', '2026-05-25 10:41:47'),
(12, 1, 3, 'PJ-20260619-012', '2026-06-19', 'menunggu', NULL, '2026-06-19 07:22:19', '2026-06-19 07:22:19');

-- --------------------------------------------------------

--
-- Table structure for table `rak`
--

CREATE TABLE `rak` (
  `id` int(11) NOT NULL,
  `kode_rak` varchar(20) NOT NULL,
  `nama_rak` varchar(100) NOT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rekomendasi_pemesanan`
--

CREATE TABLE `rekomendasi_pemesanan` (
  `id` int(11) NOT NULL,
  `id_obat` int(11) NOT NULL,
  `id_user` int(11) NOT NULL COMMENT 'staff/ pembuat rekomendasi',
  `tanggal_rekomendasi` date NOT NULL,
  `stok_saat_ini` int(11) NOT NULL,
  `eoq_direkomendasikan` int(11) NOT NULL COMMENT 'dibulatkan dari hasil EOQ',
  `rop` int(11) NOT NULL,
  `status_stok` enum('aman','perlu_order','darurat') NOT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rekomendasi_pemesanan`
--

INSERT INTO `rekomendasi_pemesanan` (`id`, `id_obat`, `id_user`, `tanggal_rekomendasi`, `stok_saat_ini`, `eoq_direkomendasikan`, `rop`, `status_stok`, `keterangan`, `created_at`) VALUES
(26, 9, 8, '2026-03-30', 0, 20, 10, 'darurat', 'Stok habis! Segera pesan!', NULL),
(27, 11, 8, '2026-03-30', 10, 20, 10, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(28, 4, 8, '2026-03-30', 0, 60, 30, 'darurat', 'Stok habis! Segera pesan!', NULL),
(29, 5, 8, '2026-03-30', 0, 30, 15, 'darurat', 'Stok habis! Segera pesan!', NULL),
(33, 1, 8, '2026-03-30', 25, 200, 100, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(34, 7, 8, '2026-03-30', 0, 40, 20, 'darurat', 'Stok habis! Segera pesan!', NULL),
(37, 9, 1, '2026-04-05', 0, 20, 10, 'darurat', 'Stok habis! Segera pesan!', NULL),
(38, 11, 1, '2026-04-05', 10, 20, 10, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(39, 4, 1, '2026-04-05', 0, 60, 30, 'darurat', 'Stok habis! Segera pesan!', NULL),
(40, 5, 1, '2026-04-05', 0, 30, 15, 'darurat', 'Stok habis! Segera pesan!', NULL),
(44, 1, 1, '2026-04-05', 25, 200, 100, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(45, 7, 1, '2026-04-05', 0, 40, 20, 'darurat', 'Stok habis! Segera pesan!', NULL),
(48, 9, 1, '2026-04-13', 0, 20, 10, 'darurat', 'Stok habis! Segera pesan!', NULL),
(49, 4, 1, '2026-04-13', 0, 60, 30, 'darurat', 'Stok habis! Segera pesan!', NULL),
(50, 5, 1, '2026-04-13', 0, 30, 15, 'darurat', 'Stok habis! Segera pesan!', NULL),
(54, 1, 1, '2026-04-13', 25, 200, 100, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(55, 7, 1, '2026-04-13', 0, 40, 20, 'darurat', 'Stok habis! Segera pesan!', NULL),
(58, 9, 8, '2026-04-21', 0, 45, 1, 'darurat', 'Stok habis! Segera pesan!', NULL),
(59, 4, 8, '2026-04-21', 0, 60, 30, 'darurat', 'Stok habis! Segera pesan!', NULL),
(60, 5, 8, '2026-04-21', 0, 30, 15, 'darurat', 'Stok habis! Segera pesan!', NULL),
(61, 1, 8, '2026-04-21', 10, 200, 100, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(62, 7, 8, '2026-04-21', 0, 40, 20, 'darurat', 'Stok habis! Segera pesan!', NULL),
(63, 17, 8, '2026-04-21', 0, 96, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(64, 18, 8, '2026-04-21', 0, 70, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(65, 19, 8, '2026-04-21', 0, 16, 8, 'darurat', 'Stok habis! Segera pesan!', NULL),
(66, 11, 8, '2026-04-21', 7, 20, 10, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(67, 21, 8, '2026-04-21', 0, 593, 52, 'darurat', 'Stok habis! Segera pesan!', NULL),
(68, 9, 8, '2026-04-23', 0, 45, 1, 'darurat', 'Stok habis! Segera pesan!', NULL),
(69, 11, 8, '2026-04-23', 7, 20, 10, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(70, 4, 8, '2026-04-23', 0, 60, 30, 'darurat', 'Stok habis! Segera pesan!', NULL),
(71, 5, 8, '2026-04-23', 0, 30, 15, 'darurat', 'Stok habis! Segera pesan!', NULL),
(72, 17, 8, '2026-04-23', 0, 96, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(73, 21, 8, '2026-04-23', 0, 593, 52, 'darurat', 'Stok habis! Segera pesan!', NULL),
(74, 18, 8, '2026-04-23', 0, 70, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(75, 1, 8, '2026-04-23', 10, 200, 100, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(76, 7, 8, '2026-04-23', 0, 40, 20, 'darurat', 'Stok habis! Segera pesan!', NULL),
(77, 19, 8, '2026-04-23', 0, 16, 8, 'darurat', 'Stok habis! Segera pesan!', NULL),
(78, 9, 8, '2026-05-07', 0, 45, 1, 'darurat', 'Stok habis! Segera pesan!', NULL),
(79, 11, 8, '2026-05-07', 7, 20, 10, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(80, 4, 8, '2026-05-07', 0, 60, 30, 'darurat', 'Stok habis! Segera pesan!', NULL),
(81, 5, 8, '2026-05-07', 0, 30, 15, 'darurat', 'Stok habis! Segera pesan!', NULL),
(82, 17, 8, '2026-05-07', 0, 96, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(83, 21, 8, '2026-05-07', 0, 593, 52, 'darurat', 'Stok habis! Segera pesan!', NULL),
(84, 18, 8, '2026-05-07', 0, 70, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(85, 1, 8, '2026-05-07', 10, 200, 100, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(86, 7, 8, '2026-05-07', 0, 40, 20, 'darurat', 'Stok habis! Segera pesan!', NULL),
(87, 19, 8, '2026-05-07', 0, 16, 8, 'darurat', 'Stok habis! Segera pesan!', NULL),
(88, 9, 8, '2026-05-25', 0, 45, 1, 'darurat', 'Stok habis! Segera pesan!', NULL),
(89, 4, 8, '2026-05-25', 0, 60, 30, 'darurat', 'Stok habis! Segera pesan!', NULL),
(90, 5, 8, '2026-05-25', 0, 30, 15, 'darurat', 'Stok habis! Segera pesan!', NULL),
(91, 17, 8, '2026-05-25', 0, 96, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(92, 21, 8, '2026-05-25', 0, 593, 52, 'darurat', 'Stok habis! Segera pesan!', NULL),
(93, 18, 8, '2026-05-25', 0, 70, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(94, 1, 8, '2026-05-25', 10, 200, 100, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(95, 7, 8, '2026-05-25', 0, 40, 20, 'darurat', 'Stok habis! Segera pesan!', NULL),
(96, 19, 8, '2026-05-25', 0, 16, 8, 'darurat', 'Stok habis! Segera pesan!', NULL),
(97, 9, 8, '2026-05-28', 0, 45, 1, 'darurat', 'Stok habis! Segera pesan!', NULL),
(98, 4, 8, '2026-05-28', 0, 60, 30, 'darurat', 'Stok habis! Segera pesan!', NULL),
(99, 5, 8, '2026-05-28', 0, 30, 15, 'darurat', 'Stok habis! Segera pesan!', NULL),
(100, 17, 8, '2026-05-28', 0, 96, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(101, 21, 8, '2026-05-28', 0, 593, 52, 'darurat', 'Stok habis! Segera pesan!', NULL),
(102, 18, 8, '2026-05-28', 0, 70, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(103, 1, 8, '2026-05-28', 10, 200, 100, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(104, 7, 8, '2026-05-28', 0, 40, 20, 'darurat', 'Stok habis! Segera pesan!', NULL),
(105, 19, 8, '2026-05-28', 0, 16, 8, 'darurat', 'Stok habis! Segera pesan!', NULL),
(106, 9, 8, '2026-06-04', 0, 45, 1, 'darurat', 'Stok habis! Segera pesan!', NULL),
(107, 4, 8, '2026-06-04', 0, 60, 30, 'darurat', 'Stok habis! Segera pesan!', NULL),
(108, 5, 8, '2026-06-04', 0, 30, 15, 'darurat', 'Stok habis! Segera pesan!', NULL),
(109, 17, 8, '2026-06-04', 0, 96, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(110, 21, 8, '2026-06-04', 0, 593, 52, 'darurat', 'Stok habis! Segera pesan!', NULL),
(111, 18, 8, '2026-06-04', 0, 70, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(112, 1, 8, '2026-06-04', 10, 200, 100, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(113, 7, 8, '2026-06-04', 0, 40, 20, 'darurat', 'Stok habis! Segera pesan!', NULL),
(114, 19, 8, '2026-06-04', 0, 16, 8, 'darurat', 'Stok habis! Segera pesan!', NULL),
(115, 25, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(116, 9, 8, '2026-06-19', 0, 45, 1, 'darurat', 'Stok habis! Segera pesan!', NULL),
(117, 22, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(118, 4, 8, '2026-06-19', 0, 60, 30, 'darurat', 'Stok habis! Segera pesan!', NULL),
(119, 5, 8, '2026-06-19', 0, 30, 15, 'darurat', 'Stok habis! Segera pesan!', NULL),
(120, 24, 8, '2026-06-19', 0, 20, 10, 'darurat', 'Stok habis! Segera pesan!', NULL),
(121, 34, 8, '2026-06-19', 0, 80, 3, 'darurat', 'Stok habis! Segera pesan!', NULL),
(122, 29, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(123, 23, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(124, 17, 8, '2026-06-19', 0, 96, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(125, 27, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(126, 21, 8, '2026-06-19', 0, 593, 52, 'darurat', 'Stok habis! Segera pesan!', NULL),
(127, 31, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(128, 18, 8, '2026-06-19', 0, 70, 4, 'darurat', 'Stok habis! Segera pesan!', NULL),
(129, 33, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(130, 28, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(131, 1, 8, '2026-06-19', 10, 200, 100, 'perlu_order', 'Stok menipis, segera lakukan pemesanan', NULL),
(132, 7, 8, '2026-06-19', 0, 40, 20, 'darurat', 'Stok habis! Segera pesan!', NULL),
(133, 26, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(134, 32, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(135, 30, 8, '2026-06-19', 0, 100, 50, 'darurat', 'Stok habis! Segera pesan!', NULL),
(136, 19, 8, '2026-06-19', 0, 16, 8, 'darurat', 'Stok habis! Segera pesan!', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `retur`
--

CREATE TABLE `retur` (
  `id` int(11) NOT NULL,
  `no_retur` varchar(50) NOT NULL,
  `tanggal_retur` date NOT NULL,
  `id_batch` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `alasan` enum('expired','rusak',' lainnya') NOT NULL,
  `keterangan` text DEFAULT NULL,
  `status` enum('diajukan','diproses','selesai') DEFAULT 'diajukan',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_eoq`
--

CREATE TABLE `riwayat_eoq` (
  `id` int(11) NOT NULL,
  `id_obat` int(11) NOT NULL,
  `tanggal_hitung` datetime NOT NULL,
  `permintaan` int(11) NOT NULL,
  `biaya_pesan` decimal(10,2) NOT NULL,
  `biaya_simpan` decimal(10,2) NOT NULL,
  `eoq` decimal(10,2) NOT NULL,
  `rop` int(11) NOT NULL,
  `frekuensi_pemesanan` decimal(10,2) NOT NULL COMMENT 'D/EOQ',
  `total_biaya` decimal(10,2) NOT NULL COMMENT 'Total biaya persediaan',
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `riwayat_eoq`
--

INSERT INTO `riwayat_eoq` (`id`, `id_obat`, `tanggal_hitung`, `permintaan`, `biaya_pesan`, `biaya_simpan`, `eoq`, `rop`, `frekuensi_pemesanan`, `total_biaya`, `created_at`) VALUES
(5, 17, '2026-04-21 14:10:53', 120, 30000.00, 783.00, 95.89, 4, 1.25, 75083.95, NULL),
(6, 18, '2026-04-21 14:18:55', 95, 28000.00, 1110.00, 69.23, 4, 1.37, 76845.30, NULL),
(8, 8, '2026-04-21 14:25:15', 180, 50000.00, 1200.00, 122.47, 34, 1.47, 146969.38, NULL),
(9, 2, '2026-04-21 14:28:11', 200, 10000.00, 800.00, 70.71, 18, 2.83, 56568.54, NULL),
(10, 9, '2026-04-21 14:30:44', 50, 30000.00, 1500.00, 44.72, 1, 1.12, 67082.04, NULL),
(11, 21, '2026-04-21 15:07:52', 2103, 25000.00, 300.00, 592.03, 52, 3.55, 177609.12, NULL),
(12, 34, '2026-06-19 14:12:22', 120, 20000.00, 750.00, 80.00, 3, 1.50, 60000.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `stok_opname`
--

CREATE TABLE `stok_opname` (
  `id` int(11) NOT NULL,
  `no_opname` varchar(50) NOT NULL,
  `tanggal_opname` date NOT NULL,
  `id_user` int(11) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `status` enum('draft','selesai') DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stok_opname`
--

INSERT INTO `stok_opname` (`id`, `no_opname`, `tanggal_opname`, `id_user`, `keterangan`, `status`, `created_at`, `updated_at`) VALUES
(2, 'OPN-20260330-0001', '2026-03-30', 8, NULL, 'selesai', '2026-03-29 22:26:04', '2026-03-29 22:26:04');

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `id` int(11) NOT NULL,
  `nama_supplier` varchar(255) NOT NULL,
  `kontak` varchar(100) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `npwp` varchar(50) DEFAULT NULL,
  `situs` varchar(255) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `status` enum('aktif','nonaktif') DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`id`, `nama_supplier`, `kontak`, `telepon`, `email`, `npwp`, `situs`, `alamat`, `catatan`, `status`, `created_at`, `updated_at`) VALUES
(2, 'PT. PRIMADONA PRIMA SENTOSA', 'Pak Indro', '081231233332', 'prima.sentosa@gmail.com', NULL, NULL, 'Bandung', NULL, 'aktif', '2026-04-21 07:02:41', '2026-05-07 08:56:05'),
(5, 'Kebayoran Pharma', NULL, '021-123213123', 'kebayoran.pharma@gmail.com', NULL, NULL, 'Komplek pegambiran estate Cirebon', NULL, 'aktif', '2026-06-04 09:25:37', '2026-06-19 07:08:06'),
(6, 'PT Merapi Utama Pharma', 'Pak Asep', '021-314199215', NULL, NULL, NULL, 'Jakarta Pusat', NULL, 'aktif', '2026-06-04 09:27:21', '2026-06-04 09:27:21'),
(7, 'PT KIMIA FARMA TD.', 'Bu Siti', '02312033', NULL, NULL, NULL, 'JL. Ahmad Yani 48 Pegambiran Cirebon', NULL, 'aktif', '2026-06-19 07:05:18', '2026-06-19 07:05:18'),
(8, 'PT. ENSEVAL PUTERA MEGATRADING Tbk.', NULL, '021-02332112', NULL, NULL, NULL, 'Jl. Gede Cengkiring, blok Cikepu, Cirebon', NULL, 'aktif', '2026-06-19 07:07:20', '2026-06-19 07:07:50');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `level` enum('admin','gudang','owner') NOT NULL DEFAULT 'gudang',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama`, `level`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2a$12$jS4Jj0FSsMemDJCcaEeYkuaF5Caf6qQ1MPt7PJHAt5T2JC/hRaeO.', 'Administrator', 'admin', '2026-03-18 15:48:46', '2026-03-18 15:48:46'),
(3, 'owner', '$2a$12$RCwS/GufvAzXo9ryrgMP.OK70wRtJ3555qI9n2aEZQ2WkKYhkImQC', 'Owner', 'owner', '2026-03-18 15:48:46', '2026-03-18 15:48:46'),
(8, 'gudang', '$2y$10$RkJFDEo8WEd.kC//BxM8FeyjfcOWshnZduVyuoMnS4wluX0pgEmgi', 'Gudang', 'gudang', '2026-03-29 09:33:35', '2026-03-29 09:33:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang_keluar`
--
ALTER TABLE `barang_keluar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_batch` (`id_batch`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `barang_masuk`
--
ALTER TABLE `barang_masuk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_batch` (`id_batch`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `idx_pemesanan` (`id_pemesanan`);

--
-- Indexes for table `batch_obat`
--
ALTER TABLE `batch_obat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_obat` (`id_obat`),
  ADD KEY `tanggal_expired` (`tanggal_expired`),
  ADD KEY `status` (`status`),
  ADD KEY `idx_no_batch` (`no_batch`),
  ADD KEY `idx_supplier_batch` (`supplier_id`);

--
-- Indexes for table `detail_laporan_expired`
--
ALTER TABLE `detail_laporan_expired`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_laporan` (`id_laporan`),
  ADD KEY `id_batch` (`id_batch`);

--
-- Indexes for table `detail_pemesanan`
--
ALTER TABLE `detail_pemesanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_pemesanan` (`id_pemesanan`),
  ADD KEY `id_obat` (`id_obat`);

--
-- Indexes for table `detail_pengajuan`
--
ALTER TABLE `detail_pengajuan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_pengajuan` (`id_pengajuan`),
  ADD KEY `id_obat` (`id_obat`);

--
-- Indexes for table `detail_stok_opname`
--
ALTER TABLE `detail_stok_opname`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_opname` (`id_opname`),
  ADD KEY `id_batch` (`id_batch`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama_kategori` (`nama_kategori`);

--
-- Indexes for table `laporan_expired`
--
ALTER TABLE `laporan_expired`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_user_pembuat` (`id_user_pembuat`),
  ADD KEY `id_user_tujuan` (`id_user_tujuan`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `notifikasi_stok`
--
ALTER TABLE `notifikasi_stok`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_batch` (`id_batch`),
  ADD KEY `id_obat` (`id_obat`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `obat`
--
ALTER TABLE `obat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_obat` (`kode_obat`),
  ADD KEY `idx_supplier` (`supplier_id`);

--
-- Indexes for table `parameter_eoq`
--
ALTER TABLE `parameter_eoq`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_obat` (`id_obat`),
  ADD KEY `periode` (`periode`);

--
-- Indexes for table `pemesanan`
--
ALTER TABLE `pemesanan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_pemesanan` (`no_pemesanan`),
  ADD KEY `id_pengajuan` (`id_pengajuan`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_supplier` (`id_supplier`);

--
-- Indexes for table `pengajuan_pemesanan`
--
ALTER TABLE `pengajuan_pemesanan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_pengajuan` (`no_pengajuan`),
  ADD KEY `id_user_pengaju` (`id_user_pengaju`),
  ADD KEY `id_user_tujuan` (`id_user_tujuan`);

--
-- Indexes for table `rak`
--
ALTER TABLE `rak`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_rak` (`kode_rak`);

--
-- Indexes for table `rekomendasi_pemesanan`
--
ALTER TABLE `rekomendasi_pemesanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_obat` (`id_obat`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `tanggal_rekomendasi` (`tanggal_rekomendasi`);

--
-- Indexes for table `retur`
--
ALTER TABLE `retur`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_retur` (`no_retur`),
  ADD KEY `id_batch` (`id_batch`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `riwayat_eoq`
--
ALTER TABLE `riwayat_eoq`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_obat` (`id_obat`);

--
-- Indexes for table `stok_opname`
--
ALTER TABLE `stok_opname`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_opname` (`no_opname`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang_keluar`
--
ALTER TABLE `barang_keluar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `barang_masuk`
--
ALTER TABLE `barang_masuk`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `batch_obat`
--
ALTER TABLE `batch_obat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `detail_laporan_expired`
--
ALTER TABLE `detail_laporan_expired`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `detail_pemesanan`
--
ALTER TABLE `detail_pemesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `detail_pengajuan`
--
ALTER TABLE `detail_pengajuan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `detail_stok_opname`
--
ALTER TABLE `detail_stok_opname`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `laporan_expired`
--
ALTER TABLE `laporan_expired`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `notifikasi_stok`
--
ALTER TABLE `notifikasi_stok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `obat`
--
ALTER TABLE `obat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `parameter_eoq`
--
ALTER TABLE `parameter_eoq`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pemesanan`
--
ALTER TABLE `pemesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `pengajuan_pemesanan`
--
ALTER TABLE `pengajuan_pemesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `rak`
--
ALTER TABLE `rak`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rekomendasi_pemesanan`
--
ALTER TABLE `rekomendasi_pemesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- AUTO_INCREMENT for table `retur`
--
ALTER TABLE `retur`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `riwayat_eoq`
--
ALTER TABLE `riwayat_eoq`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `stok_opname`
--
ALTER TABLE `stok_opname`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `barang_keluar`
--
ALTER TABLE `barang_keluar`
  ADD CONSTRAINT `barang_keluar_ibfk_1` FOREIGN KEY (`id_batch`) REFERENCES `batch_obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `barang_keluar_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `barang_masuk`
--
ALTER TABLE `barang_masuk`
  ADD CONSTRAINT `barang_masuk_ibfk_1` FOREIGN KEY (`id_batch`) REFERENCES `batch_obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `barang_masuk_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `barang_masuk_ibfk_3` FOREIGN KEY (`id_pemesanan`) REFERENCES `pemesanan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `batch_obat`
--
ALTER TABLE `batch_obat`
  ADD CONSTRAINT `batch_obat_ibfk_1` FOREIGN KEY (`id_obat`) REFERENCES `obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `batch_obat_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `detail_laporan_expired`
--
ALTER TABLE `detail_laporan_expired`
  ADD CONSTRAINT `detail_laporan_expired_ibfk_1` FOREIGN KEY (`id_laporan`) REFERENCES `laporan_expired` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detail_laporan_expired_ibfk_2` FOREIGN KEY (`id_batch`) REFERENCES `batch_obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `detail_pemesanan`
--
ALTER TABLE `detail_pemesanan`
  ADD CONSTRAINT `detail_pemesanan_ibfk_1` FOREIGN KEY (`id_pemesanan`) REFERENCES `pemesanan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detail_pemesanan_ibfk_2` FOREIGN KEY (`id_obat`) REFERENCES `obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `detail_pengajuan`
--
ALTER TABLE `detail_pengajuan`
  ADD CONSTRAINT `detail_pengajuan_ibfk_1` FOREIGN KEY (`id_pengajuan`) REFERENCES `pengajuan_pemesanan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detail_pengajuan_ibfk_2` FOREIGN KEY (`id_obat`) REFERENCES `obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `detail_stok_opname`
--
ALTER TABLE `detail_stok_opname`
  ADD CONSTRAINT `detail_stok_opname_ibfk_1` FOREIGN KEY (`id_opname`) REFERENCES `stok_opname` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detail_stok_opname_ibfk_2` FOREIGN KEY (`id_batch`) REFERENCES `batch_obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `laporan_expired`
--
ALTER TABLE `laporan_expired`
  ADD CONSTRAINT `laporan_expired_ibfk_1` FOREIGN KEY (`id_user_pembuat`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `laporan_expired_ibfk_2` FOREIGN KEY (`id_user_tujuan`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notifikasi_stok`
--
ALTER TABLE `notifikasi_stok`
  ADD CONSTRAINT `notifikasi_stok_ibfk_1` FOREIGN KEY (`id_batch`) REFERENCES `batch_obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notifikasi_stok_ibfk_2` FOREIGN KEY (`id_obat`) REFERENCES `obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `obat`
--
ALTER TABLE `obat`
  ADD CONSTRAINT `obat_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `parameter_eoq`
--
ALTER TABLE `parameter_eoq`
  ADD CONSTRAINT `parameter_eoq_ibfk_1` FOREIGN KEY (`id_obat`) REFERENCES `obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pemesanan`
--
ALTER TABLE `pemesanan`
  ADD CONSTRAINT `pemesanan_ibfk_1` FOREIGN KEY (`id_pengajuan`) REFERENCES `pengajuan_pemesanan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `pemesanan_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pemesanan_ibfk_3` FOREIGN KEY (`id_supplier`) REFERENCES `supplier` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pengajuan_pemesanan`
--
ALTER TABLE `pengajuan_pemesanan`
  ADD CONSTRAINT `pengajuan_pemesanan_ibfk_1` FOREIGN KEY (`id_user_pengaju`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pengajuan_pemesanan_ibfk_2` FOREIGN KEY (`id_user_tujuan`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `rekomendasi_pemesanan`
--
ALTER TABLE `rekomendasi_pemesanan`
  ADD CONSTRAINT `rekomendasi_pemesanan_ibfk_1` FOREIGN KEY (`id_obat`) REFERENCES `obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rekomendasi_pemesanan_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `retur`
--
ALTER TABLE `retur`
  ADD CONSTRAINT `retur_ibfk_1` FOREIGN KEY (`id_batch`) REFERENCES `batch_obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `retur_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `riwayat_eoq`
--
ALTER TABLE `riwayat_eoq`
  ADD CONSTRAINT `riwayat_eoq_ibfk_1` FOREIGN KEY (`id_obat`) REFERENCES `obat` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `stok_opname`
--
ALTER TABLE `stok_opname`
  ADD CONSTRAINT `stok_opname_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
