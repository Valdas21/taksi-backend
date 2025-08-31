-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 31, 2025 at 07:19 PM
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
-- Database: `taksi`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_User` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `car`
--

CREATE TABLE `car` (
  `brand` varchar(255) DEFAULT NULL,
  `milleage` double DEFAULT NULL,
  `milleage_limit` double DEFAULT NULL,
  `id_Car` int(11) NOT NULL,
  `fk_Driverid_User` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

CREATE TABLE `client` (
  `address` varchar(255) DEFAULT NULL,
  `coordinates` varchar(255) DEFAULT NULL,
  `id_User` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client`
--

INSERT INTO `client` (`address`, `coordinates`, `id_User`) VALUES
(NULL, NULL, 2),
(NULL, NULL, 3),
(NULL, NULL, 4);

-- --------------------------------------------------------

--
-- Table structure for table `driver`
--

CREATE TABLE `driver` (
  `address` varchar(255) DEFAULT NULL,
  `coordinates` varchar(255) DEFAULT NULL,
  `income` double DEFAULT NULL,
  `money_limit` double DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `id_User` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `driverstatus`
--

CREATE TABLE `driverstatus` (
  `id_DriverStatus` int(11) NOT NULL,
  `name` char(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `driverstatus`
--

INSERT INTO `driverstatus` (`id_DriverStatus`, `name`) VALUES
(1, 'busy'),
(2, 'resting'),
(3, 'free'),
(4, 'refuelling'),
(5, 'dispechering');

-- --------------------------------------------------------

--
-- Table structure for table `operator`
--

CREATE TABLE `operator` (
  `id_User` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ride`
--

CREATE TABLE `ride` (
  `address` varchar(255) DEFAULT NULL,
  `coordinates` varchar(255) DEFAULT NULL,
  `straight_path` double DEFAULT NULL,
  `real_path` double DEFAULT NULL,
  `ride_start` date DEFAULT NULL,
  `ride_end` date DEFAULT NULL,
  `price` double DEFAULT NULL,
  `id_Ride` int(11) NOT NULL,
  `fk_Clientid_User` int(11) NOT NULL,
  `fk_Driverid_User` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `activated` tinyint(1) DEFAULT NULL,
  `id_User` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`name`, `last_name`, `email`, `password`, `activated`, `id_User`) VALUES
('Valdas', NULL, 'valdas.mizaras21@gmail.com', 'a', 0, 2),
('Valdas', 'Mizaras', 'valdas@gmail.com', 'a', 0, 3),
('klientas', 'klientas', 'klientas@taksi.lt', 'klientas', 0, 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_User`);

--
-- Indexes for table `car`
--
ALTER TABLE `car`
  ADD PRIMARY KEY (`id_Car`),
  ADD UNIQUE KEY `fk_Driverid_User` (`fk_Driverid_User`);

--
-- Indexes for table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`id_User`);

--
-- Indexes for table `driver`
--
ALTER TABLE `driver`
  ADD PRIMARY KEY (`id_User`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `driverstatus`
--
ALTER TABLE `driverstatus`
  ADD PRIMARY KEY (`id_DriverStatus`);

--
-- Indexes for table `operator`
--
ALTER TABLE `operator`
  ADD PRIMARY KEY (`id_User`);

--
-- Indexes for table `ride`
--
ALTER TABLE `ride`
  ADD PRIMARY KEY (`id_Ride`),
  ADD KEY `orders` (`fk_Clientid_User`),
  ADD KEY `completes` (`fk_Driverid_User`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_User`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `car`
--
ALTER TABLE `car`
  MODIFY `id_Car` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ride`
--
ALTER TABLE `ride`
  MODIFY `id_Ride` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_User` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`id_User`) REFERENCES `user` (`id_User`);

--
-- Constraints for table `car`
--
ALTER TABLE `car`
  ADD CONSTRAINT `drives` FOREIGN KEY (`fk_Driverid_User`) REFERENCES `driver` (`id_User`);

--
-- Constraints for table `client`
--
ALTER TABLE `client`
  ADD CONSTRAINT `client_ibfk_1` FOREIGN KEY (`id_User`) REFERENCES `user` (`id_User`);

--
-- Constraints for table `driver`
--
ALTER TABLE `driver`
  ADD CONSTRAINT `driver_ibfk_1` FOREIGN KEY (`status`) REFERENCES `driverstatus` (`id_DriverStatus`),
  ADD CONSTRAINT `driver_ibfk_2` FOREIGN KEY (`id_User`) REFERENCES `user` (`id_User`);

--
-- Constraints for table `operator`
--
ALTER TABLE `operator`
  ADD CONSTRAINT `operator_ibfk_1` FOREIGN KEY (`id_User`) REFERENCES `user` (`id_User`);

--
-- Constraints for table `ride`
--
ALTER TABLE `ride`
  ADD CONSTRAINT `completes` FOREIGN KEY (`fk_Driverid_User`) REFERENCES `driver` (`id_User`),
  ADD CONSTRAINT `orders` FOREIGN KEY (`fk_Clientid_User`) REFERENCES `client` (`id_User`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
