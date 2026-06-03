-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 25, 2025 at 05:00 PM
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
-- Database: `galeryfoto`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_admin`
--

CREATE TABLE `tb_admin` (
  `admin_id` int(11) NOT NULL,
  `admin_name` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `admin_email` varchar(50) NOT NULL,
  `admin_image` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tb_admin`
--

INSERT INTO `tb_admin` (`admin_id`, `admin_name`, `username`, `password`, `admin_email`, `admin_image`) VALUES
(10, 'Muhammad Alliyah Tilla Ilwa Fathami', 'aliganteng717', '$2y$10$0pjlmsRWM/.XGZT.XuOQUum.6I4YsN8/CkwpRV1rEhZhKgbyQgGw.', 'aligagah16@gmail.com', NULL),
(11, 'Muhammad Rizky Raditya', 'rizkyroar77', '$2y$10$LTrROi/ONz.Hi.TEFaralu3/NjA7Bb3UrCcHkBDYUWNWN6RksOJ8.', 'rizky@gmail.com', NULL),
(12, 'Muhammad Rama Fahrezy', 'Atapbesi', '$2y$10$kdRCdi3H.gNZCJH7jTbj4O7a35IWtQgzQ5lh//Egm6Y9QAK9NAthi', 'atapbesi@gmail.com', NULL),
(13, 'Boy', 'boy17', '$2y$10$DOrdsraUYjxvesd/la2XAuAPtnD0dIuan4gVsH9WoAJSli0So2O3a', 'boy@gmai', NULL),
(14, 'Fandi Nurrezky', 'fand1', '$2y$10$QJnktInRMRAFeLazmxPlaOAcVSSwVuVmygjuN5ODwQuUb3zw6eEOK', 'fandi@gmail.com', NULL),
(15, 'Cihuy', 'cihuy', '$2y$10$.KyuVhN.DFHxK8khV1tlJOaJR7Hx111MmugclaxFLblXCgku0qbrq', 'cihuy@gmail.com', 'profile_1764085299.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tb_category`
--

CREATE TABLE `tb_category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tb_category`
--

INSERT INTO `tb_category` (`category_id`, `category_name`) VALUES
(14, 'Perjalanan'),
(15, 'Bawah Air'),
(16, 'Hewan Peliharaan'),
(17, 'Satwa Liar'),
(18, 'Makanan'),
(19, 'Olahraga'),
(20, 'Fashion'),
(21, 'Seni Rupa'),
(22, 'Dokumenter'),
(23, 'Arsitektur'),
(24, 'Game'),
(26, 'Tumbuhan'),
(27, 'Kartun');

-- --------------------------------------------------------

--
-- Table structure for table `tb_image`
--

CREATE TABLE `tb_image` (
  `image_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `admin_name` varchar(100) NOT NULL,
  `image_name` varchar(100) NOT NULL,
  `image_description` text NOT NULL,
  `image` varchar(100) NOT NULL,
  `image_status` tinyint(1) NOT NULL,
  `date_created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tb_image`
--

INSERT INTO `tb_image` (`image_id`, `category_id`, `category_name`, `admin_id`, `admin_name`, `image_name`, `image_description`, `image`, `image_status`, `date_created`) VALUES
(49, 14, 'Perjalanan', 10, 'Muhammad Alliyah Tilla Ilwa Fathami', 'Gunung everest di daki Kratos', 'Ini kratos', 'foto1764073994.jpg', 1, '2025-11-25 13:16:49'),
(50, 27, 'Kartun', 10, 'Muhammad Alliyah Tilla Ilwa Fathami', 'Batman aku keren', 'Ini pilihanku', 'foto1764074604.jpg', 1, '2025-11-25 12:43:24'),
(51, 24, 'Game', 11, 'Muhammad Rizky Raditya', 'Pokemon Favoritku', 'Lucu begitu', 'foto1764074880.jpg', 1, '2025-11-25 12:48:00'),
(52, 19, 'Olahraga', 12, 'Muhammad Rama Fahrezy', 'Cunha', 'Fav pemain bola akuh', 'foto1764075119.jpg', 1, '2025-11-25 12:51:59'),
(53, 26, 'Tumbuhan', 12, 'Muhammad Rama Fahrezy', 'Bunga Bibir', 'Bunga ini bentuk bibir loh guys', 'foto1764075404.jpg', 1, '2025-11-25 12:56:44'),
(54, 22, 'Dokumenter', 12, 'Muhammad Rama Fahrezy', 'Bahlil', 'Calon pemimpin masa depan', 'foto1764075690.jpg', 1, '2025-11-25 13:01:30'),
(55, 27, 'Kartun', 13, 'Boy', 'Mas adam dan Mbak inul', 'Cowo tampan', 'foto1764075817.jpg', 1, '2025-11-25 13:03:37'),
(56, 22, 'Dokumenter', 13, 'Boy', 'Sahroni', 'Salah satu calon pemimpin', 'foto1764075908.jpg', 1, '2025-11-25 13:05:08'),
(57, 20, 'Fashion', 14, 'Fandi Nurrezky', 'Ivan Gunawan', 'Ini inspirasi fashion ku', 'foto1764076329.jpg', 1, '2025-11-25 13:12:09'),
(59, 20, 'Fashion', 15, 'Cihuy', 'rappp', 'SUPPPPP', 'foto1764084191.jpg', 1, '2025-11-25 15:23:11'),
(61, 24, 'Game', 15, 'Cihuy', 'cod', 'codm', 'foto1764084545.png', 1, '2025-11-25 15:29:05'),
(62, 14, 'Perjalanan', 15, 'Cihuy', 'YNKTS', 'With ma Hommiee ?', 'foto1764085954.jpg', 1, '2025-11-25 15:52:34'),
(63, 19, 'Olahraga', 15, 'Cihuy', 'GOAT', 'RONALDO IS GOAT, MESSI IS PESSI', 'foto1764086263.jpg', 1, '2025-11-25 15:57:43');

-- --------------------------------------------------------

--
-- Table structure for table `tb_like`
--

CREATE TABLE `tb_like` (
  `like_id` int(11) NOT NULL,
  `image_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `tanggal_like` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_like`
--

INSERT INTO `tb_like` (`like_id`, `image_id`, `admin_id`, `tanggal_like`) VALUES
(15, 49, 10, '2025-11-25 12:43:46'),
(16, 50, 10, '2025-11-25 12:43:54'),
(17, 49, 11, '2025-11-25 12:44:42'),
(18, 50, 11, '2025-11-25 12:44:48'),
(19, 51, 12, '2025-11-25 12:52:06'),
(20, 52, 12, '2025-11-25 12:52:12'),
(21, 49, 12, '2025-11-25 12:52:19'),
(22, 53, 12, '2025-11-25 12:56:54'),
(24, 59, 15, '2025-11-25 15:31:48'),
(25, 50, 15, '2025-11-25 15:34:28'),
(27, 61, 15, '2025-11-25 15:48:02');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `tb_category`
--
ALTER TABLE `tb_category`
  ADD PRIMARY KEY (`category_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `tb_image`
--
ALTER TABLE `tb_image`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `tb_like`
--
ALTER TABLE `tb_like`
  ADD PRIMARY KEY (`like_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tb_category`
--
ALTER TABLE `tb_category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `tb_image`
--
ALTER TABLE `tb_image`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `tb_like`
--
ALTER TABLE `tb_like`
  MODIFY `like_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tb_image`
--
ALTER TABLE `tb_image`
  ADD CONSTRAINT `tb_image_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `tb_admin` (`admin_id`),
  ADD CONSTRAINT `tb_image_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `tb_category` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
