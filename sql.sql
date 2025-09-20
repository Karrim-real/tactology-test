-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 20, 2025 at 09:12 PM
-- Server version: 8.0.30
-- PHP Version: 8.3.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `websocket`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Finace', 'active', '2025-09-19 22:57:18', '2025-09-19 22:57:18'),
(2, 'Business', 'active', '2025-09-19 22:57:18', '2025-09-19 22:57:18'),
(3, 'Technlogy', 'active', '2025-09-19 22:57:18', '2025-09-19 22:57:18'),
(4, 'Travel', 'inactive', '2025-09-19 22:57:18', '2025-09-19 22:57:18');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '0000_00_00_000000_create_websockets_statistics_entries_table', 2),
(7, '2016_06_01_000001_create_oauth_auth_codes_table', 4),
(8, '2016_06_01_000002_create_oauth_access_tokens_table', 4),
(9, '2016_06_01_000003_create_oauth_refresh_tokens_table', 4),
(10, '2016_06_01_000004_create_oauth_clients_table', 4),
(11, '2016_06_01_000005_create_oauth_personal_access_clients_table', 4),
(13, '2025_01_08_220304_create_task_managers_table', 5),
(14, '2025_09_19_235103_create_categories_table', 5);

-- --------------------------------------------------------

--
-- Table structure for table `oauth_access_tokens`
--

CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_auth_codes`
--

CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_clients`
--

CREATE TABLE `oauth_clients` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `secret` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `redirect` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_clients`
--

INSERT INTO `oauth_clients` (`id`, `user_id`, `name`, `secret`, `provider`, `redirect`, `personal_access_client`, `password_client`, `revoked`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Laravel Personal Access Client', '7OjlAjKMoATn3lqRdpjtZ8gJYLUlMPxbieJB5r0h', NULL, 'http://localhost', 1, 0, 0, '2025-01-09 09:38:30', '2025-01-09 09:38:30'),
(2, NULL, 'Laravel Password Grant Client', 'bnOBVhzt8RLyZEE2DQYiHxlePGjJ3qk3qBi206EY', 'users', 'http://localhost', 0, 1, 0, '2025-01-09 09:38:30', '2025-01-09 09:38:30');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_personal_access_clients`
--

CREATE TABLE `oauth_personal_access_clients` (
  `id` bigint UNSIGNED NOT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_personal_access_clients`
--

INSERT INTO `oauth_personal_access_clients` (`id`, `client_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2025-01-09 09:38:30', '2025-01-09 09:38:30');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_refresh_tokens`
--

CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `access_token_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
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
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_managers`
--

CREATE TABLE `task_managers` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `due_date` date NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `priority` enum('high','medium','low') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'high',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_managers`
--

INSERT INTO `task_managers` (`id`, `user_id`, `title`, `description`, `due_date`, `image`, `category_id`, `priority`, `created_at`, `updated_at`) VALUES
(1, 1, 'A Love So Strong Walks Together Through The Mild Fall In High Park', 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.', '2023-12-31', 'images/post/travel-post-4.jpg', 1, 'high', '2025-09-19 23:08:34', '2025-09-19 23:08:34'),
(2, 3, 'A Love So Strong Walks Together Through The Mild Fall In High Park 2', 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.', '2023-12-31', 'images/post/travel-post-2.jpg', 1, 'high', '2025-09-19 23:08:34', '2025-09-19 23:08:34'),
(3, 17, 'A Love So Strong Walks Together Through The Mild Fall In High Park 3', 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.', '2023-12-31', 'images/post/travel-post-3.jpg', 1, 'high', '2025-09-19 23:08:34', '2025-09-19 23:08:34'),
(4, 10, 'A Love So Strong Walks Together Through The Mild Fall In High Park 4', 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.', '2023-12-31', 'images/post/travel-post-1.jpg', 1, 'high', '2025-09-19 23:08:34', '2025-09-19 23:08:34');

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
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'John Doe', 'john@example.com', NULL, '$2y$12$Gl5nSKDF4ZZWuoCszLWBweNkTUzcLAB58EjNzrOXjgyLfsij.ZgWy', NULL, '2024-08-08 14:16:59', '2024-08-08 14:16:59'),
(3, 'John Doe', 'joh000n@example.com', NULL, '$2y$12$S8b0pamRwpsvFiMF2a8L4eksECQsYA.i5qMukC5RRe89q3MsdYWA.', NULL, '2024-08-08 14:19:16', '2024-08-08 14:19:16'),
(4, 'John Doe', 'joh0n@example.com', NULL, '$2y$12$9NzfJ/7KBxqN0CEn1sdoTOZzmDR.BOxvxx51rlXxwK3h4REgsfxgG', NULL, '2024-08-08 14:21:03', '2024-08-08 14:21:03'),
(5, 'John Doe', 'joh1000@example.com', NULL, '$2y$12$lR5GT4.dg53cGCD8vnwVyeNIIACEOEZ69UcySEnc8O3EKjPwq.1gG', NULL, '2024-08-08 14:30:54', '2024-08-08 14:30:54'),
(6, 'John Doe', 'joh999@example.com', NULL, '$2y$12$pVGCZANH5zXmaXo0IFE/yet/VmFgL53x2HJk1rpvUaJoMaHfbYJN.', NULL, '2024-08-08 14:31:12', '2024-08-08 14:31:12'),
(10, 'John Doe', 'joh3208@example.com', NULL, '$2y$12$ctQv/BUBxdmXumO6XdrLceV4cPP2f/r79FcBb9uGBA4A2iT/uq80i', NULL, '2024-08-08 14:31:53', '2024-08-08 14:31:53'),
(11, 'John Doe', 'joh4714@example.com', NULL, '$2y$12$IT0Md7YxZQ9c2JNFMPEo/OKJa4DNAtRV.uJYzsW8DKs6O4fwtMLpK', NULL, '2024-08-08 14:32:05', '2024-08-08 14:32:05'),
(12, 'John Doe', 'joh3186@example.com', NULL, '$2y$12$dqgv6MapySnLr9j4oBLBb.BaQAjog52NT2aLTRKah1OVraCtSkgJe', NULL, '2024-08-08 14:32:23', '2024-08-08 14:32:23'),
(13, 'Trycia', 'Orin41@yahoo.com', NULL, '$2y$12$Cpu3K3QWo0U1swpxwTdtZOu27.JCzCrdVOWsoAPCGqUG/BtRxp9cy', NULL, '2025-01-09 11:18:27', '2025-01-09 11:18:27'),
(14, 'Kelley', 'Edwardo_Ernser@hotmail.com', NULL, '$2y$12$4ncS2Rm63MNfKd7IW7lT5.eJ9v4.afWWjiwvWCcbGZZ6oFRNiSc7O', NULL, '2025-01-09 11:18:53', '2025-01-09 11:18:53'),
(15, 'Arely', 'Cyrus_Walter@gmail.com', NULL, '$2y$12$1zAoPRt/OYRXZjDukhu8qOAb9LD5XMtpF9ReX7rBExUooZdnr0gBa', NULL, '2025-01-09 11:18:57', '2025-01-09 11:18:57'),
(16, 'Kyle', 'akinyemi237@gmail.com', NULL, '$2y$12$7QfWb2UYsld5nXBO/Fxbie8qJJwxVKM3dzFsr2lyv6dqYB6axsYNG', NULL, '2025-01-09 11:23:22', '2025-01-09 11:23:22'),
(17, 'John Doe', 'joh7405@example.com', NULL, '$2y$12$DXL0KDY9yqC34sKA3s97POvKXY5JClg1numLk6XiaxjApCd7myQ..', NULL, '2025-09-08 09:05:41', '2025-09-08 09:05:41'),
(18, 'John Doe', 'joh9087@example.com', NULL, '$2y$12$ZobgPKWvw/uWgiJS5bF0Eecp7Esl05SF8ZA1BmDAa1ki2G.Ff6xYK', NULL, '2025-09-08 09:06:25', '2025-09-08 09:06:25'),
(19, 'John Doe', 'joh3544@example.com', NULL, '$2y$12$a4AUbBWNmU3q.JFRiO3Chu6KZvkacrGuzGLMceDcM44FT38dtM.vK', NULL, '2025-09-08 09:07:04', '2025-09-08 09:07:04'),
(20, 'John Doe', 'joh7215@example.com', NULL, '$2y$12$FAlEDHB7rACtnfGVXps7n.gjQsZbcelh7SAxQjetzTw0KqmzDwYhe', NULL, '2025-09-08 09:09:28', '2025-09-08 09:09:28'),
(21, 'John Doe', 'joh2318@example.com', NULL, '$2y$12$TPbvhCT33cQocadcOGrVW.t3S/FGhMKB2zhuxbYI3dUvxR7V.Qnq6', NULL, '2025-09-10 10:20:59', '2025-09-10 10:20:59'),
(22, 'Imogene Welch', 'zakewariq@mailinator.com', NULL, '$2y$12$W4ID2yG82.9xD5eLtJ4yEeiUASXh1jBrGV2B8Knwnl9Zk4rg924de', NULL, '2025-09-20 14:10:47', '2025-09-20 14:10:47'),
(23, 'Yael Morris', 'pasuja@mailinator.com', NULL, '$2y$12$XR5lavrQrCjVQtKSRiJ22OPbj0VOkhEtOultZHR5oSDCBPSlU9DMK', NULL, '2025-09-20 14:14:17', '2025-09-20 14:14:17'),
(24, 'sd', 'sds@gmail.com', NULL, '$2y$12$.PFKtMcxmgyjOwqYZpsosu5j5tsgZMPncLkPpWBR5c4ddK3NQ/Zua', NULL, '2025-09-20 14:16:30', '2025-09-20 14:16:30');

-- --------------------------------------------------------

--
-- Table structure for table `websockets_statistics_entries`
--

CREATE TABLE `websockets_statistics_entries` (
  `id` int UNSIGNED NOT NULL,
  `app_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `peak_connection_count` int NOT NULL,
  `websocket_message_count` int NOT NULL,
  `api_message_count` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_access_tokens`
--
ALTER TABLE `oauth_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_access_tokens_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_auth_codes`
--
ALTER TABLE `oauth_auth_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_auth_codes_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_clients_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_refresh_tokens`
--
ALTER TABLE `oauth_refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `task_managers`
--
ALTER TABLE `task_managers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_managers_user_id_foreign` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `websockets_statistics_entries`
--
ALTER TABLE `websockets_statistics_entries`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task_managers`
--
ALTER TABLE `task_managers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `websockets_statistics_entries`
--
ALTER TABLE `websockets_statistics_entries`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `task_managers`
--
ALTER TABLE `task_managers`
  ADD CONSTRAINT `task_managers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
