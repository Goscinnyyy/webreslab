-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 21 Okt 2025 pada 08.34
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `reslab`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(191) NOT NULL,
  `password` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang`
--

CREATE TABLE `barang` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `image` varchar(191) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `categoryId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `berita`
--

CREATE TABLE `berita` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `date` datetime(3) NOT NULL,
  `content` varchar(191) NOT NULL,
  `image` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `parmodule`
--

CREATE TABLE `parmodule` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `file` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `parregistration`
--

CREATE TABLE `parregistration` (
  `id` int(11) NOT NULL,
  `link` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `praktikumType` varchar(191) NOT NULL DEFAULT 'par'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `parsoftwarereq`
--

CREATE TABLE `parsoftwarereq` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `link` varchar(191) DEFAULT NULL,
  `file` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'pending',
  `submittedAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `approvedAt` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `alasan` varchar(191) DEFAULT NULL,
  `rejectionReason` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `peminjamanitem`
--

CREATE TABLE `peminjamanitem` (
  `id` int(11) NOT NULL,
  `peminjamanId` int(11) NOT NULL,
  `barangId` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `returnRequestedQuantity` int(11) NOT NULL DEFAULT 0,
  `returnedQuantity` int(11) NOT NULL DEFAULT 0,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `project`
--

CREATE TABLE `project` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `image` varchar(191) DEFAULT NULL,
  `date` datetime(3) NOT NULL,
  `description` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `rangkaianlistrikmodule`
--

CREATE TABLE `rangkaianlistrikmodule` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `file` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `rangkaianlistrikregistration`
--

CREATE TABLE `rangkaianlistrikregistration` (
  `id` int(11) NOT NULL,
  `link` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `praktikumType` varchar(191) NOT NULL DEFAULT 'rangkaian-listrik'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `rangkaianlistriksoftwarereq`
--

CREATE TABLE `rangkaianlistriksoftwarereq` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `link` varchar(191) DEFAULT NULL,
  `file` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `resi`
--

CREATE TABLE `resi` (
  `id` int(11) NOT NULL,
  `peminjamanId` int(11) NOT NULL,
  `printableData` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sistemtertanammodule`
--

CREATE TABLE `sistemtertanammodule` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `file` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sistemtertanamregistration`
--

CREATE TABLE `sistemtertanamregistration` (
  `id` int(11) NOT NULL,
  `link` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `praktikumType` varchar(191) NOT NULL DEFAULT 'sistem-tertanam'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sistemtertanamsoftwarereq`
--

CREATE TABLE `sistemtertanamsoftwarereq` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `link` varchar(191) DEFAULT NULL,
  `file` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(191) NOT NULL,
  `nama` varchar(191) NOT NULL,
  `angkatan` varchar(191) NOT NULL,
  `umur` int(11) NOT NULL,
  `hobi` varchar(191) NOT NULL,
  `password` varchar(191) NOT NULL,
  `emailVerified` tinyint(1) NOT NULL DEFAULT 0,
  `emailToken` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `nim` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `_prisma_migrations`
--

CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `_prisma_migrations`
--

INSERT INTO `_prisma_migrations` (`id`, `checksum`, `finished_at`, `migration_name`, `logs`, `rolled_back_at`, `started_at`, `applied_steps_count`) VALUES
('09b1efa9-0ea0-4845-9410-fcc7d25e2f3e', '612efaa40b59aa745801f3d4c719c73dc29f22ed91b2b315f7b99871d448222f', '2025-10-21 06:27:06.437', '20251016123356_remove_format_laporan_and_deskripsi', NULL, NULL, '2025-10-21 06:27:06.421', 1),
('310f4191-d5c4-4704-b47a-f65633dc8e3f', 'fdaa9eb79e6baa786a890a34adfa54b80624dccba6b7ccb57e31b7c5a411d054', '2025-10-21 06:27:06.420', '20251014195405_add_praktikum_type_to_registrations', NULL, NULL, '2025-10-21 06:27:06.353', 1),
('34f1b116-4a6c-4248-a532-2dfc929e1e2c', '016e0a2269cd18882a4e4fc4bf970f30dcdffe1d93663001ab19a4fc405644bc', '2025-10-21 06:27:06.447', '20251021054735_add_nim_to_user', NULL, NULL, '2025-10-21 06:27:06.438', 1),
('b79334cb-f6d0-4f42-b2c0-767a626d4f8b', 'f6c66fa8e1689c38b76c6ad61f8bd59057368a46ea078d70ebadc12235a8dc7e', '2025-10-21 06:27:06.352', '20251014164949_change_to_mysql_and_separate_praktikum_models', NULL, NULL, '2025-10-21 06:27:05.714', 1),
('c08bf337-0b50-47ce-b3ee-d71dd0e6eac6', '2d04185e6696696e8034e743e5feecca488c92ae64a55f6c2c6026afedd56fea', '2025-10-21 06:27:06.453', '20251021054948_mi', NULL, NULL, '2025-10-21 06:27:06.448', 1),
('fbaa80a8-ff09-4d07-9890-23f3854cd35c', '26ff805a7d49c7a4b34deb7c5e6a42ac787739945d9fcf4c8bb4880cd4db5e03', '2025-10-21 06:27:06.458', '20251021055932_add_rejection_reason', NULL, NULL, '2025-10-21 06:27:06.453', 1);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Admin_username_key` (`username`);

--
-- Indeks untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Barang_categoryId_fkey` (`categoryId`);

--
-- Indeks untuk tabel `berita`
--
ALTER TABLE `berita`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Category_name_key` (`name`);

--
-- Indeks untuk tabel `parmodule`
--
ALTER TABLE `parmodule`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `parregistration`
--
ALTER TABLE `parregistration`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `parsoftwarereq`
--
ALTER TABLE `parsoftwarereq`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Peminjaman_userId_fkey` (`userId`);

--
-- Indeks untuk tabel `peminjamanitem`
--
ALTER TABLE `peminjamanitem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `PeminjamanItem_peminjamanId_fkey` (`peminjamanId`),
  ADD KEY `PeminjamanItem_barangId_fkey` (`barangId`);

--
-- Indeks untuk tabel `project`
--
ALTER TABLE `project`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `rangkaianlistrikmodule`
--
ALTER TABLE `rangkaianlistrikmodule`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `rangkaianlistrikregistration`
--
ALTER TABLE `rangkaianlistrikregistration`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `rangkaianlistriksoftwarereq`
--
ALTER TABLE `rangkaianlistriksoftwarereq`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `resi`
--
ALTER TABLE `resi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Resi_peminjamanId_key` (`peminjamanId`);

--
-- Indeks untuk tabel `sistemtertanammodule`
--
ALTER TABLE `sistemtertanammodule`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `sistemtertanamregistration`
--
ALTER TABLE `sistemtertanamregistration`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `sistemtertanamsoftwarereq`
--
ALTER TABLE `sistemtertanamsoftwarereq`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `User_email_key` (`email`),
  ADD UNIQUE KEY `User_emailToken_key` (`emailToken`);

--
-- Indeks untuk tabel `_prisma_migrations`
--
ALTER TABLE `_prisma_migrations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `barang`
--
ALTER TABLE `barang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `berita`
--
ALTER TABLE `berita`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `parmodule`
--
ALTER TABLE `parmodule`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `parregistration`
--
ALTER TABLE `parregistration`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `parsoftwarereq`
--
ALTER TABLE `parsoftwarereq`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `peminjamanitem`
--
ALTER TABLE `peminjamanitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `project`
--
ALTER TABLE `project`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `rangkaianlistrikmodule`
--
ALTER TABLE `rangkaianlistrikmodule`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `rangkaianlistrikregistration`
--
ALTER TABLE `rangkaianlistrikregistration`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `rangkaianlistriksoftwarereq`
--
ALTER TABLE `rangkaianlistriksoftwarereq`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `resi`
--
ALTER TABLE `resi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `sistemtertanammodule`
--
ALTER TABLE `sistemtertanammodule`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `sistemtertanamregistration`
--
ALTER TABLE `sistemtertanamregistration`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `sistemtertanamsoftwarereq`
--
ALTER TABLE `sistemtertanamsoftwarereq`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `Barang_categoryId_fkey` FOREIGN KEY (`categoryId`) REFERENCES `category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `Peminjaman_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `peminjamanitem`
--
ALTER TABLE `peminjamanitem`
  ADD CONSTRAINT `PeminjamanItem_barangId_fkey` FOREIGN KEY (`barangId`) REFERENCES `barang` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `PeminjamanItem_peminjamanId_fkey` FOREIGN KEY (`peminjamanId`) REFERENCES `peminjaman` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `resi`
--
ALTER TABLE `resi`
  ADD CONSTRAINT `Resi_peminjamanId_fkey` FOREIGN KEY (`peminjamanId`) REFERENCES `peminjaman` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
