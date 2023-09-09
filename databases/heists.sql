-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 02, 2022 at 01:56 AM
-- Server version: 10.3.34-MariaDB-0ubuntu0.20.04.1
-- PHP Version: 7.4.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rjryt`
--

-- --------------------------------------------------------

--
-- Table structure for table `heists`
--

CREATE TABLE `heists` (
  `hID` int(11) NOT NULL,
  `type` int(10) DEFAULT 0,
  `leaderid` int(10) DEFAULT 0,
  `leadername` varchar(24) DEFAULT NULL,
  `houseid` int(10) DEFAULT 0,
  `vehpos_x` float DEFAULT 0,
  `vehpos_y` float DEFAULT 0,
  `vehpos_z` float DEFAULT 0,
  `vehpos_a` float DEFAULT 0,
  `member1` int(10) DEFAULT 0,
  `member2` int(10) DEFAULT 0,
  `member3` int(10) DEFAULT 0,
  `firstmission` int(10) DEFAULT 0,
  `secondmission` int(10) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='for heist';

--
-- Dumping data for table `heists`
--

INSERT INTO `heists` (`hID`, `type`, `leaderid`, `leadername`, `houseid`, `vehpos_x`, `vehpos_y`, `vehpos_z`, `vehpos_a`, `member1`, `member2`, `member3`, `firstmission`, `secondmission`) VALUES
(0, 1, 1, 'Simon_Josh', 30, 0, 0, 0, 0, 21, 0, 0, 0, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `heists`
--
ALTER TABLE `heists`
  ADD PRIMARY KEY (`hID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `heists`
--
ALTER TABLE `heists`
  MODIFY `hID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
