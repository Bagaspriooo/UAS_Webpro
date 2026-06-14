-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 13, 2026 at 03:00 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_blog`
--

-- --------------------------------------------------------

--
-- Table structure for table `artikel`
--

CREATE TABLE `artikel` (
  `id` int UNSIGNED NOT NULL,
  `id_penulis` int UNSIGNED NOT NULL,
  `id_kategori` int UNSIGNED NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `gambar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hari_tanggal` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `artikel`
--

INSERT INTO `artikel` (`id`, `id_penulis`, `id_kategori`, `judul`, `isi`, `gambar`, `hari_tanggal`) VALUES
(3, 2, 4, 'Membangun Sistem Web Dinamis dengan Laravel dan Livewire', 'Pengembangan web modern menuntut interaktivitas tinggi tanpa mengorbankan performa. Kombinasi framework PHP Laravel dengan Livewire memberikan solusi elegan untuk membangun antarmuka dinamis layaknya Single Page Application (SPA), namun dengan kesederhanaan server-side rendering.\r\n\r\nDengan Livewire, pengembang tidak perlu lagi menulis banyak kode JavaScript murni atau memisahkan backend dan frontend secara kaku. Manipulasi data, validasi form, hingga aksi CRUD dapat ditangani langsung melalui komponen PHP. Pendekatan ini sangat mempercepat alur kerja, terutama bagi developer yang sudah terbiasa dengan ekosistem Laravel dan menginginkan reaktivitas instan pada aplikasi mereka.', '6a2d6d5f4e399.png', 'Sabtu, 13 Juni 2026 | 21:46'),
(4, 2, 6, 'Fundamental Jaringan: Memahami Lapisan Komunikasi Data', 'Di balik kemudahan kita mengakses internet setiap hari, terdapat pertukaran data kompleks yang diatur oleh protokol jaringan yang ketat. Memahami arsitektur jaringan, terutama model OSI dan TCP/IP, adalah langkah pertama yang wajib dikuasai oleh siapa pun yang terjun ke dunia infrastruktur TI.\r\n\r\nSetiap komunikasi data melewati berbagai lapisan, mulai dari lapisan fisik berupa kabel atau sinyal nirkabel, hingga lapisan aplikasi yang berinteraksi langsung dengan pengguna. Konsep seperti pembagian alamat IP, pengaturan subnetting, hingga peran DNS dan router memastikan paket data tiba di tujuan yang tepat tanpa hambatan. Pemahaman mendalam tentang routing dan manajemen lalu lintas data sangat penting untuk menjaga keandalan sebuah sistem jaringan.', '6a2d6de4268b7.png', 'Sabtu, 13 Juni 2026 | 21:49'),
(5, 2, 5, 'Mengoptimalkan Produktivitas dengan AI Prompt Engineering', 'Kecerdasan Buatan (AI) kini bukan lagi sekadar alat pencari informasi, melainkan asisten kolaboratif yang mampu mempercepat berbagai pekerjaan teknis. Kunci utama untuk membuka potensi penuh dari model AI modern terletak pada kemampuan Prompt Engineering—seni merangkai instruksi yang presisi dan terstruktur.\r\n\r\nDaripada memberikan perintah singkat yang ambigu, prompt yang baik harus memiliki konteks, batasan yang jelas, dan format output yang spesifik. Misalnya, dalam konteks akademik atau pemrograman, memberikan peran spesifik kepada AI dan menyertakan parameter aturan akan menghasilkan draf tulisan atau baris kode yang jauh lebih matang. Menguasai teknik ini akan memangkas waktu riset dan revisi secara signifikan.', '6a2d6e231aec6.jpeg', 'Sabtu, 13 Juni 2026 | 21:50'),
(6, 2, 4, 'Era Baru Mobile Development: Fleksibilitas Flutter dan Kotlin', 'Ekosistem pengembangan aplikasi mobile terus berevolusi. Saat ini, pengembang dihadapkan pada dua jalur utama yang sama-sama menjanjikan: pengembangan native menggunakan Kotlin untuk performa maksimal di Android, atau pendekatan cross-platform menggunakan Flutter untuk efisiensi waktu peluncuran.\r\n\r\nFlutter, dengan bahasa Dart-nya, memungkinkan pembuatan UI yang konsisten di iOS dan Android hanya dengan satu basis kode. Di sisi lain, Kotlin tetap menjadi primadona bagi proyek yang membutuhkan integrasi perangkat keras tingkat rendah dan kinerja memori yang ketat. Pilihan antara keduanya sangat bergantung pada skala proyek, anggaran, dan target pengguna akhir dari aplikasi yang dibangun.', '6a2d6e91538c9.png', 'Sabtu, 13 Juni 2026 | 21:52');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_artikel`
--

CREATE TABLE `kategori_artikel` (
  `id` int UNSIGNED NOT NULL,
  `nama_kategori` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori_artikel`
--

INSERT INTO `kategori_artikel` (`id`, `nama_kategori`, `keterangan`) VALUES
(4, 'Pemrograman', 'Seputar pemrograman'),
(5, 'Teknologi', 'Seputar teknologi terkini'),
(6, 'Network', 'Networking dasar'),
(7, 'Cyber Security', 'Keamanan sistem');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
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
-- Table structure for table `penulis`
--

CREATE TABLE `penulis` (
  `id` int UNSIGNED NOT NULL,
  `nama_depan` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_belakang` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default.png'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penulis`
--

INSERT INTO `penulis` (`id`, `nama_depan`, `nama_belakang`, `user_name`, `password`, `foto`) VALUES
(1, 'Budi', 'Irawan', 'budi', '$2y$12$Dn/JX9eBN7JmEhVyvhuw5O4.FSufieaAzZpQnBULvELUUKXcaGosG', '6a2d6ad7aec61.png'),
(2, 'bagas', 'prio', 'bagas', '$2y$12$UxY9NmVsH5cZpiefRzKfk.2MsObewPtpYJHQVRSYRiyG32bUif18e', '6a2d6acc6f6f6.png');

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
('9YBnJriaDSXB86mMQtGWsxwXCf6qhp9qwyUnfS5Z', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiIxUnozZGVvNHF4MWc3amc3YU9Hek90YzA4Z21zWWNBaFBIWE1WTjhwIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9kYXNoYm9hcmQiLCJyb3V0ZSI6ImRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxLCJ3YWt0dV9sb2dpbiI6IlNhYnR1LCAxMyBKdW5pIDIwMjYgfCAyMDozOSJ9', 1781358915),
('ZNfkzvBX6fJXfJMgsHyktupneiYwK4zmFRlpSNAi', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJrNzFEcnR6Mm16WllqSFRBTGh4eVg4djZNV0tsWFFtTURsWEgwTFRsIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvbG9jYWxob3N0OjgwMDAiLCJyb3V0ZSI6InBlbmd1bmp1bmcuaG9tZSJ9fQ==', 1781362813);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `artikel`
--
ALTER TABLE `artikel`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_artikel_penulis` (`id_penulis`),
  ADD KEY `fk_artikel_kategori` (`id_kategori`);

--
-- Indexes for table `kategori_artikel`
--
ALTER TABLE `kategori_artikel`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama_kategori` (`nama_kategori`);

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
-- Indexes for table `penulis`
--
ALTER TABLE `penulis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_name` (`user_name`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `artikel`
--
ALTER TABLE `artikel`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `kategori_artikel`
--
ALTER TABLE `kategori_artikel`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penulis`
--
ALTER TABLE `penulis`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `artikel`
--
ALTER TABLE `artikel`
  ADD CONSTRAINT `fk_artikel_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_artikel` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_artikel_penulis` FOREIGN KEY (`id_penulis`) REFERENCES `penulis` (`id`) ON DELETE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
