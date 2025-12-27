-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 28, 2025 at 12:15 AM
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
-- Database: `produk_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `harga` int(11) NOT NULL,
  `gambar` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id`, `nama`, `deskripsi`, `harga`, `gambar`) VALUES
(9, 'Laptop Mahasiswa', 'Laptop ringan cocok untuk kuliah dan coding', 5500000, 'https://picsum.photos/seed/laptop1/200'),
(10, 'Laptop Gaming', 'Laptop gaming entry level performa tinggi', 9500000, 'https://picsum.photos/seed/laptop2/200'),
(11, 'Keyboard Mechanical Blue', 'Keyboard mechanical blue switch', 750000, 'https://picsum.photos/seed/keyboard1/200'),
(12, 'Keyboard Mechanical Red', 'Keyboard mechanical red switch lebih senyap', 820000, 'https://picsum.photos/seed/keyboard2/200'),
(13, 'Mouse Gaming RGB', 'Mouse gaming RGB DPI tinggi', 250000, 'https://picsum.photos/seed/mouse1/200'),
(14, 'Mouse Wireless', 'Mouse wireless silent click', 180000, 'https://picsum.photos/seed/mouse2/200'),
(15, 'Headset Gaming', 'Headset gaming dengan mic jernih', 450000, 'https://picsum.photos/seed/headset1/200'),
(16, 'Headset Wireless', 'Headset wireless nyaman', 1200000, 'https://picsum.photos/seed/headset2/200'),
(17, 'Monitor 22 Inch', 'Monitor 22 inch Full HD', 1800000, 'https://picsum.photos/seed/monitor1/200'),
(18, 'Monitor 24 Inch IPS', 'Monitor IPS 24 inch', 2200000, 'https://picsum.photos/seed/monitor2/200'),
(19, 'Monitor 27 Inch', 'Monitor besar resolusi tinggi', 3800000, 'https://picsum.photos/seed/monitor3/200'),
(20, 'Flashdisk 32GB', 'Flashdisk USB 3.0', 75000, 'https://picsum.photos/seed/flashdisk1/200'),
(21, 'Flashdisk 64GB', 'Flashdisk kapasitas besar', 120000, 'https://picsum.photos/seed/flashdisk2/200'),
(22, 'SSD 256GB', 'SSD SATA cepat', 450000, 'https://picsum.photos/seed/ssd1/200'),
(23, 'SSD 512GB NVMe', 'SSD NVMe performa tinggi', 850000, 'https://picsum.photos/seed/ssd2/200'),
(24, 'Harddisk 1TB', 'Harddisk internal 1TB', 650000, 'https://picsum.photos/seed/hdd1/200'),
(25, 'Harddisk External', 'Harddisk external USB 3.0', 950000, 'https://picsum.photos/seed/hdd2/200'),
(26, 'RAM DDR4 8GB', 'RAM DDR4 untuk multitasking', 420000, 'https://picsum.photos/seed/ram1/200'),
(27, 'RAM DDR4 16GB', 'RAM besar performa tinggi', 780000, 'https://picsum.photos/seed/ram2/200'),
(28, 'Webcam Full HD', 'Webcam untuk meeting online', 350000, 'https://picsum.photos/seed/webcam1/200'),
(29, 'Printer Inkjet', 'Printer inkjet warna', 1250000, 'https://picsum.photos/seed/printer1/200'),
(30, 'Printer Laser', 'Printer laser cepat', 1950000, 'https://picsum.photos/seed/printer2/200'),
(31, 'Scanner Dokumen', 'Scanner resolusi tinggi', 1650000, 'https://picsum.photos/seed/scanner1/200'),
(32, 'Speaker Bluetooth', 'Speaker portable', 320000, 'https://picsum.photos/seed/speaker1/200'),
(33, 'Speaker Multimedia', 'Speaker PC', 280000, 'https://picsum.photos/seed/speaker2/200'),
(34, 'Router WiFi', 'Router dual band', 450000, 'https://picsum.photos/seed/router1/200'),
(35, 'Modem USB', 'Modem 4G LTE', 350000, 'https://picsum.photos/seed/modem1/200'),
(36, 'Kabel HDMI', 'Kabel HDMI premium', 65000, 'https://picsum.photos/seed/hdmi1/200'),
(37, 'Kabel LAN', 'Kabel LAN Cat6', 85000, 'https://picsum.photos/seed/lan1/200'),
(38, 'Cooling Pad Laptop', 'Cooling pad 5 kipas', 250000, 'https://picsum.photos/seed/cooling1/200'),
(39, 'Tas Laptop', 'Tas laptop waterproof', 280000, 'https://picsum.photos/seed/tas1/200'),
(40, 'Mousepad Gaming', 'Mousepad gaming besar', 150000, 'https://picsum.photos/seed/mousepad1/200'),
(41, 'Microphone Condenser', 'Mic podcast & streaming', 520000, 'https://picsum.photos/seed/mic1/200'),
(42, 'Tripod Kamera', 'Tripod fleksibel', 175000, 'https://picsum.photos/seed/tripod1/200'),
(43, 'Power Bank 20000mAh', 'Power bank fast charging', 350000, 'https://picsum.photos/seed/powerbank1/200'),
(44, 'Charger Universal', 'Charger multi laptop', 420000, 'https://picsum.photos/seed/charger1/200'),
(45, 'Smartwatch', 'Smartwatch kesehatan', 850000, 'https://picsum.photos/seed/watch1/200'),
(46, 'Tablet Android', 'Tablet untuk belajar', 2500000, 'https://picsum.photos/seed/tablet1/200'),
(47, 'Stylus Pen', 'Stylus untuk tablet', 180000, 'https://picsum.photos/seed/stylus1/200');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
