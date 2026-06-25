-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 25, 2026 at 05:44 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_latihan_uas`
--

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `id_menu` int NOT NULL,
  `id_restoran` int DEFAULT NULL,
  `nama_item` varchar(100) NOT NULL,
  `harga` int NOT NULL,
  `jenis` enum('Makanan','Minuman','Cemilan') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`id_menu`, `id_restoran`, `nama_item`, `harga`, `jenis`) VALUES
(1, 1, 'Sate Ayam Tanpa Kulit (10 Tusuk)', 30000, 'Makanan'),
(2, 1, 'Es Teh Manis', 5000, 'Minuman'),
(3, 2, 'Salmon Mentaki Roll', 85000, 'Makanan'),
(4, 2, 'Ocha (Green Tea)', 12000, 'Minuman'),
(5, 3, 'Sirloin Crispy Steak', 45000, 'Makanan'),
(6, 3, 'Milkshake Chocolate', 18000, 'Minuman'),
(7, 5, 'Paket Super Besar 1', 40000, 'Makanan'),
(8, 6, 'McFlurry Oreo', 15000, 'Cemilan'),
(9, 7, 'Bakmi Ayam Special GM', 38000, 'Makanan'),
(10, 8, 'Nasi Goreng Kambing Porsi Full', 48000, 'Makanan'),
(11, 9, 'Nasi Goreng Kepiting', 42000, 'Makanan'),
(12, 11, 'Rendang Daging Sapi', 25000, 'Makanan'),
(13, 12, 'Mie Iblis Level 3', 15000, 'Makanan'),
(14, 12, 'Es Genderuwo', 12000, 'Minuman'),
(15, 13, 'Paket Gudeg Ayam Suwir', 35000, 'Makanan'),
(16, 15, 'Indomie Goreng Upnormal Tanggal Tua', 12000, 'Makanan'),
(17, 16, 'Soto Ayam Campur', 22000, 'Makanan'),
(18, 17, 'Nasi Bebek Goreng Sambal Pencit', 38000, 'Makanan'),
(19, 18, 'Es Kopi Kenangan Mantan', 20000, 'Minuman'),
(20, 19, 'Alcapone Donut (1 Pcs)', 10500, 'Cemilan');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id_pesanan` int NOT NULL,
  `id_menu` int DEFAULT NULL,
  `jumlah` int NOT NULL,
  `tanggal_pesanan` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `restoran`
--

CREATE TABLE `restoran` (
  `id_restoran` int NOT NULL,
  `nama_restoran` varchar(100) NOT NULL,
  `alamat` text,
  `nomor_telepon` varchar(15) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `restoran`
--

INSERT INTO `restoran` (`id_restoran`, `nama_restoran`, `alamat`, `nomor_telepon`, `kategori`) VALUES
(1, 'Sate Ayam Madura Pak Gendut', 'Jl. Malioboro No. 10, Yogyakarta', '081234567890', 'Tradisional'),
(2, 'Sushi Tei Mall Indonesia', 'Jl. Boulevard Barat, Jakarta', '0219876543', 'Jepang'),
(3, 'Warung Steak & Shake', 'Jl. Affandi No. 22, Yogyakarta', '082134567811', 'Western'),
(4, 'Pecel Lele Lela', 'Jl. Margonda Raya No. 5, Depok', '085612345678', 'Tradisional'),
(5, 'KFC Sudirman', 'Jl. Jend. Sudirman, Jakarta', '02114022', 'Fast Food'),
(6, 'McDonalds Dago', 'Jl. Ir. H. Juanda, Bandung', '0222501234', 'Fast Food'),
(7, 'Bakmi GM Thamrin', 'Jl. MH Thamrin No. 8, Jakarta', '0215678901', 'Chinese'),
(8, 'Nasi Goreng Kambing Kebon Sirih', 'Jl. Kebon Sirih, Jakarta', '081398765432', 'Tradisional'),
(9, 'Solaria Grand Indonesia', 'Jl. MH Thamrin, Jakarta', '0213192345', 'Casual Dining'),
(10, 'Hanamasa Dago', 'Jl. Ir. H. Juanda No. 120, Bandung', '0224204567', 'All You Can Eat'),
(11, 'Ampera Masakan Padang', 'Jl. Soekarno Hatta, Bandung', '0227301122', 'Padang'),
(12, 'Mie Gacoan Dipatiukur', 'Jl. Dipatiukur No. 40, Bandung', '08991234567', 'Mie Pedas'),
(13, 'Gudug Wijilan Bu Slamet', 'Jl. Wijilan No. 5, Yogyakarta', '0274376543', 'Tradisional'),
(14, 'Burger King Sunset Boulevard', 'Jl. Sunset Road, Bali', '0361750000', 'Fast Food'),
(15, 'Warunk Upnormal', 'Jl. Cihampelas No. 96, Bandung', '0222051234', 'Cafe/Warmindo'),
(16, 'Soto Ayam Lamongan Cak Har', 'Jl. Ir. H. Soekarno, Surabaya', '0315911234', 'Tradisional'),
(17, 'Bebek Sinjay Bangkalan', 'Jl. Raya Ketengan, Madura', '08113344556', 'Tradisional'),
(18, 'Kopi Kenangan Junction', 'Jl. Gatot Subroto, Medan', '0614567890', 'Kopi/Kafe'),
(19, 'J.CO Donuts & Coffee', 'Jl. Teuku Umar, Denpasar', '0361234567', 'Cemilan/Kafe'),
(20, 'Holycow! Steakhouse', 'Jl. Raden Saleh, Jakarta', '0212920123', 'Western');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id_menu`),
  ADD KEY `id_restoran` (`id_restoran`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id_pesanan`),
  ADD KEY `id_menu` (`id_menu`);

--
-- Indexes for table `restoran`
--
ALTER TABLE `restoran`
  ADD PRIMARY KEY (`id_restoran`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `id_menu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id_pesanan` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `restoran`
--
ALTER TABLE `restoran`
  MODIFY `id_restoran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `menu`
--
ALTER TABLE `menu`
  ADD CONSTRAINT `menu_ibfk_1` FOREIGN KEY (`id_restoran`) REFERENCES `restoran` (`id_restoran`) ON DELETE CASCADE;

--
-- Constraints for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `pesanan_ibfk_1` FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
