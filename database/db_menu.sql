-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 29, 2024 at 06:24 AM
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
-- Database: `db_menu`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `details`
--

CREATE TABLE `details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `details`
--

INSERT INTO `details` (`id`, `product_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2024-06-04 11:10:25', '2024-06-04 11:10:25'),
(2, 2, '2024-06-04 11:11:03', '2024-06-04 11:11:03'),
(3, 3, '2024-06-04 11:11:38', '2024-06-04 11:11:38'),
(4, 4, '2024-06-04 11:12:40', '2024-06-04 11:12:40'),
(5, 5, '2024-06-04 11:13:15', '2024-06-04 11:13:15'),
(6, 6, '2024-06-04 11:14:21', '2024-06-04 11:14:21'),
(7, 7, '2024-06-04 11:15:47', '2024-06-04 11:15:47'),
(8, 8, '2024-06-04 11:17:47', '2024-06-04 11:17:47'),
(9, 9, '2024-06-04 11:18:22', '2024-06-04 11:18:22'),
(10, 10, '2024-06-04 14:22:24', '2024-06-04 14:22:24'),
(11, 11, '2024-06-04 14:22:57', '2024-06-04 14:22:57'),
(12, 12, '2024-06-04 14:23:25', '2024-06-04 14:23:25'),
(13, 13, '2024-06-04 14:30:06', '2024-06-04 14:30:06'),
(14, 14, '2024-06-04 14:30:46', '2024-06-04 14:30:46'),
(15, 15, '2024-06-04 14:31:14', '2024-06-04 14:31:14'),
(16, 16, '2024-06-04 14:31:43', '2024-06-04 14:31:43');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_05_23_155210_create_products_table', 2),
(5, '2024_05_23_160249_create_products_table', 3),
(6, '2024_05_23_160438_create_products_table', 4),
(7, '2024_05_27_170148_create_catalogs_table', 5),
(8, '2024_05_27_170855_create_catalogs_table', 6),
(9, '2024_06_03_181914_create_details_table', 7),
(10, '2024_11_28_081513_add_category_to_products_table', 8);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` varchar(255) NOT NULL,
  `image` text NOT NULL,
  `description` text NOT NULL,
  `category` enum('Salad','Toast','Smoothies') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `image`, `description`, `category`) VALUES
(1, 'Caesar Supreme', '75000', 'product/Wy0BI6Ymd9AxyIjSHUXCh9UP8T6QadnLxEv6wXfL.jpg', 'Basic : curly lettuce, romaine protein: chicken teriyaki, smoked beef egg supplement : cheese, carot, kyuri, croutons, potato dressing: caesar dressing', 'Salad'),
(2, 'Daniel Hadi Favorito', '85000', 'product/ox3TZJEdWC3zw2XPLhkdi6cGNoM6zms7JcfUTNMp.jpg', 'Basic : curly lettuce, romaine protein: salmon, shrimp, tempe, egg supplement : cheese, broccoli, bellpepper dressing: peanut dressing', 'Salad'),
(3, 'Dennis Hadi', '65000', 'product/jPYhoQVt0BZiSkLoJZQhlv9tUVrGUKun1KNskpAt.jpg', 'Basic : curly lettuce, romaine protein: beef bbq, smoked beef, tempe, egg supplement : cheese, corn, croutons, cracker dressing: bbq dressing', 'Salad'),
(4, 'Asian\'s Favorite', '75000', 'product/DuulJI6fyuW6bkyAZ2SohLI2AJ4oXe8tLNwlwube.jpg', 'Basic : curly lettuce, romaine protein: sweet & sour chicken, tofu, egg supplement : cheese, red bean, carrot, crackers dressing: feta dressing', 'Salad'),
(5, 'Mamma Mia', '75000', 'product/55ke6CSskrlMAwr4kYLFGFQRm1dDZNTGGBJPG6dc.jpg', 'Basic : curly lettuce, romaine protein: beef bbq, smoked beef egg supplement : cheese, macaroni, broccoli, corn dressing: feta dressing', 'Salad'),
(6, 'Under The Sea', '85000', 'product/GAlQOHwsfHRdj3sJhcsMwTlThSBqLcR4GdovO35U.jpg', 'Basic : curly lettuce, romaine protein: shrimp, salmon, egg supplement : cheese, bellpepper, cherry tomato dressing: cocktail dressing', 'Salad'),
(17, 'Hey, Stay Tuna', '55000', 'product/EwCfsDFrCAYQvlMAyhvPlbjshNgkfvigVqC5AlDI.jpg', 'Tuna, coleslaw, melted cheese, egg, lettuce, sweet mayo + bbq dressing', 'Toast'),
(18, 'I Meet You', '55000', 'product/Up1T5HzWrxgfiHB9yUaUbaCkASBpOPEvt3esOgyj.jpg', 'Beef patty, coleslaw, melted cheese, egg, lettuce, sweet mayo + bulgogi dressing', 'Toast'),
(19, 'Roasty Toasty', '55000', 'product/CeauO8zxXPYHho57Ohh0okFi9ZdN6r97OHdRnOVu.jpg', 'Chicken patty, coleslaw, melted, cheese, egg, lettuce, sweet mayo + mentai dressing', 'Toast');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('4OhK1RXpTNc6erX48WNAjTRgh1SMz1SsafhJPR91', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzU4VXJuV2FRQ2dEUTdQalFMVDBCelRLamRsUVBzODEwUnFOUDRBVyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fX0=', 1732855189),
('N4ZY7Ow8YIdLLSoqr0IZPAVVjsDYTJoP3lZ7edln', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTExtRjhBOXExcnFSZnFIVWo4Rmd5TGFKc1VVOUw0Q2JxNllkeWNjSiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fX0=', 1732857519);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(13, 'Admin', 'admin@gmail.com', NULL, '$2y$12$W3AiOp5YzR.oI7C/bqQiIOhJjJ.hSTUw7P9xf/JY6U1tuVsWQCOAS', NULL, '2024-11-28 00:55:08', '2024-11-28 00:55:08');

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
-- Indexes for table `details`
--
ALTER TABLE `details`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `details`
--
ALTER TABLE `details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
