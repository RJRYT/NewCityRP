-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Host: 20.193.149.11
-- Generation Time: Jun 09, 2023 at 08:03 AM
-- Server version: 10.3.38-MariaDB-0ubuntu0.20.04.1
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `s10_ncrp`
--

-- --------------------------------------------------------

--
-- Table structure for table `anticheat_settings`
--

CREATE TABLE `anticheat_settings` (
  `ac_code` int(2) NOT NULL,
  `ac_code_trigger_type` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `anticheat_settings`
--

INSERT INTO `anticheat_settings` (`ac_code`, `ac_code_trigger_type`) VALUES
(0, 2),
(1, 1),
(2, 0),
(3, 1),
(4, 0),
(5, 0),
(6, 0),
(7, 0),
(8, 0),
(9, 0),
(10, 1),
(11, 2),
(12, 0),
(13, 2),
(14, 1),
(15, 0),
(16, 0),
(17, 0),
(18, 0),
(19, 2),
(20, 0),
(21, 1),
(22, 0),
(23, 1),
(24, 0),
(25, 0),
(26, 0),
(27, 0),
(28, 0),
(29, 0),
(30, 1),
(31, 0),
(32, 1),
(33, 1),
(34, 0),
(35, 0),
(36, 0),
(37, 0),
(38, 0),
(39, 0),
(40, 0),
(41, 0),
(42, 2),
(43, 0),
(44, 0),
(45, 2),
(46, 2),
(47, 2),
(48, 0),
(49, 0),
(50, 0),
(51, 2),
(52, 0);

-- --------------------------------------------------------

--
-- Table structure for table `atms`
--

CREATE TABLE `atms` (
  `id` int(10) NOT NULL,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_r` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `atms`
--

INSERT INTO `atms` (`id`, `pos_x`, `pos_y`, `pos_z`, `pos_r`) VALUES
(1, 1928.6, -1779.94, 13.1369, 90),
(2, 1493.29, -1772.31, 18.3857, 180),
(3, 1102.3, -1438.38, 15.3969, 90),
(4, 563.903, -1293.95, 16.8582, 180),
(5, 2233.27, -1158.04, 25.5407, 270),
(6, 827.125, -1345.75, 13.1821, 270),
(7, 827.125, -1346.81, 13.1821, 270),
(8, 1093.04, 29.2625, 1000.31, 0),
(9, -14.3774, -180.6, 1003.19, 180),
(10, 9.33401, -31.0442, 1003.16, 270),
(11, -24.4135, -91.8064, 1003.13, 180),
(12, -21.1258, -140.439, 1003.17, 180),
(13, -24.2908, -57.9467, 1003.18, 180),
(14, 1274.57, -946.802, 1084.5, 0),
(15, 2228.39, -1714.26, 13.1583, 270);

-- --------------------------------------------------------

--
-- Table structure for table `bans`
--

CREATE TABLE `bans` (
  `id` int(10) NOT NULL,
  `username` varchar(24) DEFAULT NULL,
  `ip` varchar(16) DEFAULT NULL,
  `bannedby` varchar(50) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `reason` varchar(128) DEFAULT NULL,
  `permanent` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `businesses`
--

CREATE TABLE `businesses` (
  `id` int(10) NOT NULL,
  `ownerid` int(10) DEFAULT 0,
  `owner` varchar(24) DEFAULT 'Nobody',
  `name` varchar(64) DEFAULT 'Unamed Business',
  `message` varchar(128) DEFAULT 'Welcome to the business!',
  `type` tinyint(2) DEFAULT 0,
  `price` int(10) DEFAULT 0,
  `entryfee` int(10) DEFAULT 0,
  `locked` tinyint(1) DEFAULT 1,
  `timestamp` int(10) DEFAULT 0,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_a` float DEFAULT 0,
  `int_x` float DEFAULT 0,
  `int_y` float DEFAULT 0,
  `int_z` float DEFAULT 0,
  `int_a` float DEFAULT 0,
  `interior` tinyint(2) DEFAULT 0,
  `world` int(10) DEFAULT 0,
  `outsideint` tinyint(2) DEFAULT 0,
  `outsidevw` int(10) DEFAULT 0,
  `cash` int(10) DEFAULT 0,
  `products` int(10) DEFAULT 500,
  `robbed` smallint(6) NOT NULL DEFAULT 3,
  `robbing` int(11) DEFAULT NULL,
  `prices0` int(11) NOT NULL DEFAULT 1000,
  `prices1` int(11) NOT NULL DEFAULT 1000,
  `prices2` int(11) NOT NULL DEFAULT 1000,
  `prices3` int(11) NOT NULL DEFAULT 1000,
  `prices4` int(11) NOT NULL DEFAULT 1000,
  `prices5` int(11) NOT NULL DEFAULT 1000,
  `prices6` int(11) NOT NULL DEFAULT 1000,
  `prices7` int(11) NOT NULL DEFAULT 1000,
  `prices8` int(11) NOT NULL DEFAULT 1000,
  `prices9` int(11) NOT NULL DEFAULT 1000,
  `prices10` int(11) NOT NULL DEFAULT 1000,
  `prices11` int(11) NOT NULL DEFAULT 1000,
  `prices12` int(11) NOT NULL DEFAULT 1000,
  `prices13` int(11) NOT NULL DEFAULT 1000,
  `prices14` int(11) NOT NULL DEFAULT 1000,
  `prices15` int(11) NOT NULL DEFAULT 1000,
  `prices16` int(11) NOT NULL DEFAULT 1000,
  `prices17` int(11) NOT NULL DEFAULT 1000,
  `prices18` int(11) NOT NULL DEFAULT 1000,
  `prices19` int(11) NOT NULL DEFAULT 1000,
  `prices20` int(11) NOT NULL DEFAULT 1000,
  `prices21` int(11) NOT NULL DEFAULT 1000,
  `prices22` int(11) NOT NULL DEFAULT 1000,
  `prices23` int(11) NOT NULL DEFAULT 1000,
  `prices24` int(11) NOT NULL DEFAULT 1000,
  `Car0PosX` float NOT NULL DEFAULT 0,
  `Car0PosY` float NOT NULL DEFAULT 0,
  `Car0PosZ` float NOT NULL DEFAULT 0,
  `Car0PosAngle` float NOT NULL DEFAULT 0,
  `Car0ModelId` int(11) NOT NULL DEFAULT 0,
  `Car0Price` int(11) NOT NULL DEFAULT 0,
  `Car1PosX` float NOT NULL DEFAULT 0,
  `Car1PosY` float NOT NULL DEFAULT 0,
  `Car1PosZ` float NOT NULL DEFAULT 0,
  `Car1PosAngle` float NOT NULL DEFAULT 0,
  `Car1ModelId` int(11) NOT NULL DEFAULT 0,
  `Car1Price` int(11) NOT NULL DEFAULT 0,
  `Car2PosX` float NOT NULL DEFAULT 0,
  `Car2PosY` float NOT NULL DEFAULT 0,
  `Car2PosZ` float NOT NULL DEFAULT 0,
  `Car2PosAngle` float NOT NULL DEFAULT 0,
  `Car2ModelId` int(11) NOT NULL DEFAULT 0,
  `Car2Price` int(11) NOT NULL DEFAULT 0,
  `Car3PosX` float NOT NULL DEFAULT 0,
  `Car3PosY` float NOT NULL DEFAULT 0,
  `Car3PosZ` float NOT NULL DEFAULT 0,
  `Car3PosAngle` float NOT NULL DEFAULT 0,
  `Car3ModelId` int(11) NOT NULL DEFAULT 0,
  `Car3Price` int(11) NOT NULL DEFAULT 0,
  `Car1Stock` int(11) NOT NULL DEFAULT 0,
  `Car2Stock` int(11) NOT NULL DEFAULT 0,
  `Car3Stock` int(11) NOT NULL DEFAULT 0,
  `Car1Order` int(11) NOT NULL DEFAULT 0,
  `Car2Order` int(11) NOT NULL DEFAULT 0,
  `Car3Order` int(11) NOT NULL DEFAULT 0,
  `Car4PosX` float NOT NULL DEFAULT 0,
  `Car4PosY` float NOT NULL DEFAULT 0,
  `Car4PosZ` float NOT NULL DEFAULT 0,
  `Car4PosAngle` float NOT NULL DEFAULT 0,
  `Car4ModelId` int(11) NOT NULL DEFAULT 0,
  `Car4Price` int(11) NOT NULL DEFAULT 0,
  `Car5PosX` int(11) NOT NULL DEFAULT 0,
  `Car5PosY` float NOT NULL DEFAULT 0,
  `Car5PosZ` float NOT NULL DEFAULT 0,
  `Car5PosAngle` float NOT NULL DEFAULT 0,
  `Car5ModelId` int(11) NOT NULL DEFAULT 0,
  `Car5Price` int(11) NOT NULL DEFAULT 0,
  `Car6PosX` float NOT NULL DEFAULT 0,
  `Car6PosY` float NOT NULL DEFAULT 0,
  `Car6PosZ` float NOT NULL DEFAULT 0,
  `Car6PosAngle` float NOT NULL DEFAULT 0,
  `Car6ModelId` int(11) NOT NULL DEFAULT 0,
  `Car6Price` int(11) NOT NULL DEFAULT 0,
  `Car7PosX` float NOT NULL DEFAULT 0,
  `Car7PosY` float NOT NULL DEFAULT 0,
  `Car7PosZ` float NOT NULL DEFAULT 0,
  `Car7PosAngle` float NOT NULL DEFAULT 0,
  `Car7ModelId` int(11) NOT NULL DEFAULT 0,
  `Car7Price` int(11) NOT NULL DEFAULT 0,
  `Car8PosX` float NOT NULL DEFAULT 0,
  `Car8PosY` float NOT NULL DEFAULT 0,
  `Car8PosZ` float NOT NULL DEFAULT 0,
  `Car8PosAngle` float NOT NULL DEFAULT 0,
  `Car8ModelId` int(11) NOT NULL DEFAULT 0,
  `Car8Price` int(11) NOT NULL DEFAULT 0,
  `Car9PosX` float NOT NULL DEFAULT 0,
  `Car9PosY` float NOT NULL DEFAULT 0,
  `Car9PosZ` float NOT NULL DEFAULT 0,
  `Car9PosAngle` float NOT NULL DEFAULT 0,
  `Car9ModelId` int(11) NOT NULL DEFAULT 0,
  `Car9Price` int(11) NOT NULL DEFAULT 0,
  `PurchaseX` float NOT NULL DEFAULT 0,
  `PurchaseY` float NOT NULL DEFAULT 0,
  `PurchaseZ` float NOT NULL DEFAULT 0,
  `PurchaseAngle` float NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `businesses`
--

INSERT INTO `businesses` (`id`, `ownerid`, `owner`, `name`, `message`, `type`, `price`, `entryfee`, `locked`, `timestamp`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `int_x`, `int_y`, `int_z`, `int_a`, `interior`, `world`, `outsideint`, `outsidevw`, `cash`, `products`, `robbed`, `robbing`, `prices0`, `prices1`, `prices2`, `prices3`, `prices4`, `prices5`, `prices6`, `prices7`, `prices8`, `prices9`, `prices10`, `prices11`, `prices12`, `prices13`, `prices14`, `prices15`, `prices16`, `prices17`, `prices18`, `prices19`, `prices20`, `prices21`, `prices22`, `prices23`, `prices24`, `Car0PosX`, `Car0PosY`, `Car0PosZ`, `Car0PosAngle`, `Car0ModelId`, `Car0Price`, `Car1PosX`, `Car1PosY`, `Car1PosZ`, `Car1PosAngle`, `Car1ModelId`, `Car1Price`, `Car2PosX`, `Car2PosY`, `Car2PosZ`, `Car2PosAngle`, `Car2ModelId`, `Car2Price`, `Car3PosX`, `Car3PosY`, `Car3PosZ`, `Car3PosAngle`, `Car3ModelId`, `Car3Price`, `Car1Stock`, `Car2Stock`, `Car3Stock`, `Car1Order`, `Car2Order`, `Car3Order`, `Car4PosX`, `Car4PosY`, `Car4PosZ`, `Car4PosAngle`, `Car4ModelId`, `Car4Price`, `Car5PosX`, `Car5PosY`, `Car5PosZ`, `Car5PosAngle`, `Car5ModelId`, `Car5Price`, `Car6PosX`, `Car6PosY`, `Car6PosZ`, `Car6PosAngle`, `Car6ModelId`, `Car6Price`, `Car7PosX`, `Car7PosY`, `Car7PosZ`, `Car7PosAngle`, `Car7ModelId`, `Car7Price`, `Car8PosX`, `Car8PosY`, `Car8PosZ`, `Car8PosAngle`, `Car8ModelId`, `Car8Price`, `Car9PosX`, `Car9PosY`, `Car9PosZ`, `Car9PosAngle`, `Car9ModelId`, `Car9Price`, `PurchaseX`, `PurchaseY`, `PurchaseZ`, `PurchaseAngle`) VALUES
(76, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 20000000, 0, 0, 1674397196, 1419.69, -1623.86, 13.547, -92.653, 363.328, -74.65, 1001.51, 315, 10, 3000076, 0, 0, 24000, 0, 0, NULL, 250, 250, 250, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(78, 8, 'Devil_Dude', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Ammunation (500 Products left). Type /buy to purchase from this business.', 1, 50000000, 0, 0, 1682857336, 1368.57, -1279.94, 13.547, 92.332, 316.287, -169.647, 999.601, 0, 6, 3000078, 0, 0, 40000, 496, 0, NULL, 10000, 30000, 2000, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(99, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 10000000, 0, 0, 1674392986, 1118.92, -1370.15, 13.984, 145.389, 204.386, -168.459, 1000.52, 0, 14, 3000099, 0, 0, 21600, 476, 0, NULL, 1000, 500, 800, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(101, 8, 'Devil_Dude', 'KARMA', 'DRUG IS INJURE HEALTH ', 7, 1000000, 0, 1, 1673975880, 2293.87, 548.304, 1.794, -157.909, 6.016, -31.035, 1003.55, 0, 10, 3000101, 0, 0, 7000, 498, 0, NULL, 499, 599, 750, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(103, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 5000000, 0, 1, 0, 2423.03, -1761.06, 13.539, 80.331, 363.328, -74.65, 1001.51, 315, 10, 3000103, 0, 0, 0, 500, 0, NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(106, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 0, 20000000, 0, 0, 1674930888, 1133.46, -1370.1, 13.984, 171.274, -27.438, -57.611, 1003.55, 0, 6, 3000106, 0, 0, 453500, 4974, 0, NULL, 5000, 5000, 5000, 4000, 7000, 5000, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(107, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 15000000, 0, 0, 1674392977, 1125.99, -1370.03, 13.984, -171.208, 363.328, -74.65, 1001.51, 315, 10, 3000107, 0, 0, 73450, 111, 0, NULL, 250, 300, 150, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(109, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 9, 25000000, 0, 0, 1674392996, 1112.18, -1370.06, 13.984, -164.793, 6.016, -31.035, 1003.55, 0, 10, 3000109, 0, 0, 41800, 9989, 0, NULL, 8000, 5000, 5000, 10000, 2000, 1000, 800, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(111, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Gym. /buy to purchase a fighting style.', 3, 5000000, 0, 0, 1674393005, 1104.74, -1370.03, 13.984, -179.606, 773.78, -78.258, 1000.66, 0, 7, 3000111, 0, 0, 0, 500, 0, NULL, 10000, 10000, 10000, 10000, 10000, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(112, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 1000000, 0, 0, 1674393730, 982.449, -1418.34, 13.502, 6.723, 204.386, -168.459, 1000.52, 0, 14, 3000112, 0, 0, 14500, 493, 0, NULL, 2500, 2000, 1500, 1200, 1250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(113, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 15000000, 0, 0, 1674393706, 928.517, -1352.89, 13.344, 90.637, 363.328, -74.65, 1001.51, 315, 10, 3000113, 0, 0, 38750, 390, 0, NULL, 500, 500, 250, 250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(114, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Club/Bar (500 Products left). Type /buy to purchase from this business.', 6, 5000000, 0, 1, 0, 1022.45, -1121.42, 23.865, 169.787, 501.869, -68.005, 998.758, 179.612, 11, 3000114, 0, 0, 0, 500, 0, NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(115, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 0, 17500000, 0, 0, 1674396503, 1000.58, -919.821, 42.328, 98.89, -27.438, -57.611, 1003.55, 0, 6, 3000115, 0, 0, 0, 500, 0, NULL, 10000, 5000, 2500, 3000, 5000, 6000, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(119, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 10000000, 0, 0, 1674394614, 1199.32, -918.629, 43.127, -172.362, 363.328, -74.65, 1001.51, 315, 10, 3000119, 0, 0, 0, 500, 0, NULL, 300, 250, 300, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `carstorage`
--

CREATE TABLE `carstorage` (
  `Id` int(12) DEFAULT 0,
  `itemID` int(12) NOT NULL,
  `itemName` varchar(32) DEFAULT NULL,
  `itemModel` int(12) DEFAULT 0,
  `itemQuantity` int(12) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `carstorage`
--

INSERT INTO `carstorage` (`Id`, `itemID`, `itemName`, `itemModel`, `itemQuantity`) VALUES
(25, 608, 'M4', 356, 22),
(25, 609, 'Magazine', 2039, 80),
(25, 610, 'First Aid', 11738, 95),
(25, 611, 'MP5', 353, 6),
(25, 612, 'milk', 19569, 40),
(25, 613, 'pizza', 2702, 40),
(25, 614, 'Repair Kit', 920, 30),
(25, 615, 'Fuel Can', 1650, 3),
(25, 618, 'white money', 1212, 10000),
(25, 620, 'Diamond', 1559, 1);

-- --------------------------------------------------------

--
-- Table structure for table `changes`
--

CREATE TABLE `changes` (
  `slot` tinyint(2) DEFAULT NULL,
  `text` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `changes`
--

INSERT INTO `changes` (`slot`, `text`) VALUES
(1, '# Auto Influence Turf'),
(2, '# Custom Vehicles'),
(3, '# Dynamic Fuel Stations'),
(4, '# Bank Heist'),
(5, '# Five-M Meth Cooking'),
(6, '# Custom Jobs : Fuelworker , Timber Job, etc....'),
(7, '# New Vehicle Trunk Feature');

-- --------------------------------------------------------

--
-- Table structure for table `charges`
--

CREATE TABLE `charges` (
  `id` int(10) NOT NULL,
  `uid` int(10) DEFAULT NULL,
  `chargedby` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `reason` varchar(128) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `charges`
--

INSERT INTO `charges` (`id`, `uid`, `chargedby`, `date`, `reason`) VALUES
(41, 18, 'Henry_Fok', '2023-04-08 10:44:43', 'provoiking'),
(42, 18, 'Henry_Fok', '2023-04-08 10:44:45', 'provoiking');

-- --------------------------------------------------------

--
-- Table structure for table `clothing`
--

CREATE TABLE `clothing` (
  `id` int(10) NOT NULL,
  `uid` int(10) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `modelid` smallint(5) DEFAULT NULL,
  `boneid` tinyint(2) DEFAULT NULL,
  `attached` tinyint(1) DEFAULT NULL,
  `pos_x` float DEFAULT NULL,
  `pos_y` float DEFAULT NULL,
  `pos_z` float DEFAULT NULL,
  `rot_x` float DEFAULT NULL,
  `rot_y` float DEFAULT NULL,
  `rot_z` float DEFAULT NULL,
  `scale_x` float DEFAULT NULL,
  `scale_y` float DEFAULT NULL,
  `scale_z` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `clothing`
--

INSERT INTO `clothing` (`id`, `uid`, `name`, `modelid`, `boneid`, `attached`, `pos_x`, `pos_y`, `pos_z`, `rot_x`, `rot_y`, `rot_z`, `scale_x`, `scale_y`, `scale_z`) VALUES
(227, 37, 'Blue tinted shades', 19009, 2, 0, 0, 0.03, 0, 0, 0, 0, 0, 0, 0),
(230, 37, 'Camo bandana mask', 18914, 2, 1, 55, 33.4, 2, 90, 90, 270, 1, 1, 1),
(232, 37, 'Green sunglasses', 19029, 2, 0, 0, 0.04, 0.09, 0, 0, 0, 0, 0, 0),
(233, 37, 'Clear sunglasses', 19022, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `divisions`
--

CREATE TABLE `divisions` (
  `id` tinyint(2) DEFAULT NULL,
  `divisionid` tinyint(2) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `divisions`
--

INSERT INTO `divisions` (`id`, `divisionid`, `name`) VALUES
(1, 0, 'cid');

-- --------------------------------------------------------

--
-- Table structure for table `dropped`
--

CREATE TABLE `dropped` (
  `ID` int(12) NOT NULL,
  `itemName` varchar(32) DEFAULT NULL,
  `itemModel` int(12) DEFAULT 0,
  `itemX` float DEFAULT 0,
  `itemY` float DEFAULT 0,
  `itemZ` float DEFAULT 0,
  `itemInt` int(12) DEFAULT 0,
  `itemWorld` int(12) DEFAULT 0,
  `itemQuantity` int(12) DEFAULT 0,
  `itemAmmo` int(12) DEFAULT 0,
  `itemWeapon` int(12) DEFAULT 0,
  `itemPlayer` varchar(24) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entrances`
--

CREATE TABLE `entrances` (
  `id` int(10) NOT NULL,
  `ownerid` int(10) DEFAULT 0,
  `owner` varchar(24) DEFAULT NULL,
  `name` varchar(40) DEFAULT NULL,
  `iconid` smallint(5) DEFAULT 1239,
  `locked` tinyint(1) DEFAULT 0,
  `radius` float DEFAULT 3,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_a` float DEFAULT 0,
  `int_x` float DEFAULT 0,
  `int_y` float DEFAULT 0,
  `int_z` float DEFAULT 0,
  `int_a` float DEFAULT 0,
  `interior` tinyint(2) DEFAULT 0,
  `world` int(10) DEFAULT 0,
  `outsideint` tinyint(2) DEFAULT 0,
  `outsidevw` int(10) DEFAULT 0,
  `adminlevel` tinyint(2) DEFAULT 0,
  `factiontype` tinyint(2) DEFAULT 0,
  `vip` tinyint(2) DEFAULT 0,
  `vehicles` tinyint(1) DEFAULT 0,
  `freeze` tinyint(1) DEFAULT 0,
  `password` varchar(64) DEFAULT 'None',
  `label` tinyint(1) DEFAULT 1,
  `mapicon` tinyint(2) NOT NULL DEFAULT -1,
  `color` int(10) NOT NULL DEFAULT -256
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `entrances`
--

INSERT INTO `entrances` (`id`, `ownerid`, `owner`, `name`, `iconid`, `locked`, `radius`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `int_x`, `int_y`, `int_z`, `int_a`, `interior`, `world`, `outsideint`, `outsidevw`, `adminlevel`, `factiontype`, `vip`, `vehicles`, `freeze`, `password`, `label`, `mapicon`, `color`) VALUES
(25, 0, NULL, 'NCRP Police Department', 1247, 0, 3, 1554.03, -1675.63, 16.195, 89.941, 2375.08, 81.405, 1502.01, 86.425, 0, 5000, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 30, -256),
(28, 0, NULL, 'City Hall', 1314, 0, 3, 1481.01, -1772.31, 18.789, 34.193, 676.666, -95.921, -77.402, 96.867, 1, 1, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 56, -256),
(29, 0, NULL, 'NCRP Bank', 1550, 0, 3, 1458.07, -1010.1, 26.844, 169.553, 1667.62, -995.568, 683.691, 355.903, 1, 4000029, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 52, -256),
(30, 0, NULL, 'Backdoor', 1239, 0, 3, 1656.2, -971.498, 683.683, 258.386, 1433.84, -967.634, 37.391, 56.506, 0, 0, 1, 4000029, 0, 0, 0, 0, 1, 'None', 1, -1, -256),
(32, 0, NULL, 'Garage', 1239, 0, 3, 1618.69, 1566.61, 10.836, 180.238, 1568.89, -1691.47, 5.891, 4.48, 0, 0, 1, 1, 0, 1, 0, 0, 1, 'None', 1, -1, -256),
(50, 0, NULL, 'Crack Lab', 1239, 0, 3, 2352, -1170.67, 28.075, -0.12, 2352.79, -1180.94, 1027.98, 92.316, 5, 4000050, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 12, -256),
(51, 0, NULL, 'Drug House', 1239, 0, 3, 2165.92, -1671.21, 15.073, -135.096, 318.829, 1114.48, 1083.88, 359.864, 5, 4000051, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 24, -256),
(61, 0, NULL, 'Church', 1239, 0, 3, -1989.35, 1118.06, 54.469, -80.52, 0, 0, 0, 0, 0, 4000061, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(62, 0, NULL, 'Church', 1239, 0, 3, 2439.14, 1293.45, 11.012, 87.572, 0, 0, 0, 0, 0, 4000062, 0, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(69, 0, NULL, 'Church', 1239, 0, 3, -2482.06, 2406.68, 17.109, 127.284, 298.653, -1338.36, 53.442, 217.312, 0, 4000069, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(70, 0, NULL, 'Crack Factory', 1239, 0, 3, 412.019, -1729.02, 9.285, -4.595, 2204.4, 1552.29, 1008.72, 93.624, 1, 4000070, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 23, -256),
(71, 0, NULL, 'Casino', 19320, 0, 3, 2019.32, 1007.7, 10.82, -93.893, 2019.06, 1018.16, 996.875, 96.725, 10, 4000071, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 25, -256),
(72, 0, NULL, 'Casino', 19132, 0, 3, 2196.96, 1677.06, 12.367, 87.258, 1133.34, -15.827, 1000.68, 5.975, 12, 4000072, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 25, -256),
(75, 859, 'RJR_YT', 'mapicon', 19300, 1, 3, 2143.31, -2263.31, 13.298, 138.512, 0, 0, 0, 0, 0, 4000075, 0, 0, 0, 0, 0, 0, 0, 'None', 0, 23, -256),
(108, 0, 'Nobody', 'Staff Headquarters', 1239, 0, 3, 1653.94, -1654.76, 22.516, 177.394, 1298.99, -797.007, 1084.01, 0.034, 5, 4000108, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(115, 0, NULL, 'CHURCH', 1239, 1, 3, 1720.47, -1740.93, 13.547, 170.388, -2029.07, 1019.36, 1418.5, 89.606, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(116, 0, NULL, 'Rooftop', 1239, 0, 3, 1606.3, 1569.67, 10.836, -114.354, 1565.03, -1666.89, 28.396, 357.297, 0, 0, 1, 1, 0, 1, 0, 0, 1, 'None', 1, -1, -256),
(118, 0, NULL, 'Staff Meeting Room', 1239, 0, 3, 1699.73, -1667.81, 20.208, 100.549, 0, 0, 0, 0, 0, 4000118, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(126, 0, NULL, 'Press \'Y\' to go inside.', 19605, 0, 3, 1852.28, 458.197, 19.287, -32.511, 1825.1, -1717.79, 5202.59, 267.447, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -16776961),
(127, 0, NULL, 'Press \'Y\' to go outside.', 19605, 0, 2, 1825, -1717.73, 5202.59, 97.128, 1852.2, 457.904, 19.287, 180.952, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'None', 1, 0, -16776961),
(130, 0, NULL, 'LS NEWS DEPARTMENT', 19132, 0, 3, 648.408, -1357.32, 13.563, 85.323, -192.48, 1345.3, 1500.98, 197.17, 18, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 47, -256),
(136, 0, NULL, 'OPEN MEETING ROOM', 1239, 0, 3, 368.27, 194.207, 1008.38, -45.57, 0, 0, 0, 0, 0, 4000136, 3, 1, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(138, 0, NULL, '2nd floor to 3rd floor', 1239, 0, 3, 344.676, 178.503, 1014.19, -171.318, 0, 0, 0, 0, 0, 4000138, 3, 1, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(139, 0, NULL, 'canteen', 1239, 0, 3, 333.397, 160.522, 1014.19, -79.534, 0, 0, 0, 0, 0, 4000139, 3, 1, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(142, 0, 'Nobody', 'REST HOUSE', 1239, 0, 3, 1764.77, -1342.71, 15.757, 158.199, 2215.66, -1150.64, 1025.8, 75.453, 15, 4000142, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 21, 591330047),
(143, 0, 'Nobody', 'LOS SANTOS GOVERNMENT', 19133, 0, 4, 327.066, -1512.88, 36.033, -125.883, 389.983, 173.606, 1008.38, 84.661, 3, 4000143, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 39, -256),
(145, 0, NULL, 'AIRPORT', 1239, 0, 3, 131.12, -68.053, 1.578, 38.532, 1629, -2237.75, 13.515, 171.489, 0, 4000145, 0, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(148, 0, NULL, 'ROOFTOP', 1239, 0, 1, 1243.97, -1297.69, 1061.14, 356.348, 1163.6, -1342.9, 26.616, 358.257, 0, 0, 18, 1000, 0, 2, 0, 0, 1, 'None', 1, -1, -256),
(150, 0, NULL, 'ROOFTOP ACCES', 1239, 0, 3, 1189.79, -1346.47, 2423.26, 179.568, 0, 0, 0, 0, 0, 4000150, 1, 1, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(154, 0, NULL, 'ROOFTOP', 1239, 0, 3, 1189.76, -1346.48, 2423.26, 174.181, 2049.57, -1405.47, 48.336, 88.53, 0, 0, 1, 2, 0, 2, 0, 0, 1, 'None', 1, -1, -256),
(157, 0, NULL, 'ROOFTOP 1', 1239, 0, 3, 1240.72, -1293.2, 1061.15, 260.322, 1161.38, -1330.02, 31.498, 175.708, 0, 4000157, 18, 1000, 0, 2, 0, 0, 1, 'None', 1, -1, -256),
(160, 0, NULL, 'Rooftop', 1239, 0, 3, 1092.53, -1159.98, 64.5, 131.549, 1123.87, -1160.53, 32.028, 83.378, 0, 4000160, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(173, 0, 'Nobody', 'JEWELRY', 1239, 0, 3, 476.609, -1498.95, 20.483, 271.248, 195.447, 1851.81, 994.373, 63.085, 1, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 56, -256),
(174, 0, NULL, 'rooftop', 1242, 0, 3, -2776.19, 377.091, 3001.09, 271.083, 1564.84, -1666.78, 28.396, 356.781, 0, 0, 0, 5000, 0, 1, 0, 0, 1, 'None', 0, 0, -256),
(175, 0, NULL, 'BackDoor', 1239, 0, 3, -143.142, -1182.93, 5.48, 155.221, 1260.64, -785.359, 1091.91, 95.199, 5, 4000175, 0, 4000157, 0, 0, 0, 0, 0, '123', 1, -1, -256),
(182, 0, NULL, 'Allsaints Hospital', 19132, 0, 5, 1172.08, -1322.97, 15.401, 87.591, 1266.47, -1291.82, 1061.15, 307.011, 18, 1000, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 22, -256),
(185, 0, NULL, 'ammu', 1239, 0, 3, 1243.15, -1314.32, 1006, 78.029, 0, 0, 0, 0, 0, 4000185, 0, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(187, 0, NULL, 'FOUR DRAGON CASINO', 1239, 0, 3, 2695.25, -1704.56, 11.844, 58.974, 2019.06, 1018.31, 996.875, 100.623, 10, 4000187, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(192, 0, NULL, 'ADMIN HQ', 1239, 0, 3, 37.439, -1173.35, 7.581, 116.556, 0, 0, 0, 0, 0, 4000192, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(194, 0, NULL, 'hatdog', 19132, 0, 3, 1736.62, -1115.41, 24.078, 89.63, 0, 0, 0, 0, 0, 4000194, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(210, 0, NULL, 'Hide Out', 19132, 0, 3, 2316.15, -1144.42, 1054.31, 178.974, 2757.25, -1421.84, 16.25, 265.722, 0, 0, 12, 69, 0, 0, 0, 0, 1, 'onlymadrazo', 1, -1, -256),
(218, 0, NULL, 'Eating And Chilling Lounge', 19132, 0, 3, 2332.51, -1144.07, 1054.31, 358.754, 1628.89, -1169.42, 613.149, 353.579, 0, 69, 12, 69, 0, 0, 0, 0, 1, 'None', 1, -1, -256),
(221, 0, NULL, 'Armory And Meeting Room', 1239, 0, 3, 2335.94, -1142.43, 1054.31, 176.572, 1634.59, -1161.16, 608.749, 190.007, 0, 69, 12, 69, 0, 0, 0, 0, 1, 'None', 1, -1, -256),
(229, 0, NULL, 'CLUB', 1239, 0, 3, 1154.96, -1180.96, 32.813, 100.022, -2634.29, 1409.62, 906.461, 102.849, 3, 4000229, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 46, -256),
(237, 0, NULL, 'Guest Room', 19132, 0, 3, -171.887, -1180.15, 7.8, -97.58, 23.892, 1340.16, 1084.38, 358.638, 10, 4000237, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(252, 979, 'Johnx_Madrazo', 'ROOFTOP', 19132, 1, 3, 2332.67, -1144.42, 1054.31, 0.814, 605.861, -1278.06, 64.188, 183.461, 0, 0, 12, 1000055, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(256, 0, 'Nobody', 'chill', 2057, 0, 3, -350.097, -1036.13, 59.664, 0.98, 226.301, 1114.05, 1080.99, 276.401, 5, 4000256, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(260, 0, NULL, 'STAR TOWER', 1239, 0, 3, 1570.44, -1337.45, 16.484, -42.838, 1548.34, -1363.77, 326.211, 174.126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 34, -256),
(262, 0, NULL, 'LIGHT HOUSE', 1239, 0, 3, 154.315, -1946.61, 5.381, 2.129, 155.609, -1950.02, 47.401, 9.295, 0, 4000262, 0, 4000260, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(267, 0, NULL, 'Mafia Boss Headquarters', 1239, 0, 3, 1106.55, -299.664, 74.539, 93.623, 223.272, 1287.08, 1082.14, 167.566, 1, 4000267, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(273, 0, NULL, '2nd Floor', 1239, 0, 3, 1568.82, -1679.04, 2113.03, -97.324, 1565.38, -1693.59, 62.201, 359.713, 0, 59, 0, 59, 0, 0, 0, 0, 1, 'None', 1, -1, -256),
(276, 0, NULL, 'Armory', 1239, 0, 2, 1557.21, -1685.19, 2113.03, 259.796, 1555.63, -1685.2, 2113.03, 272.724, 0, 59, 0, 59, 0, 1, 0, 0, 0, 'None', 1, -1, -256),
(281, 0, NULL, 'Train', 1239, 0, 3, 3585.68, 521.027, 1519.53, -2.96, 0, 0, 0, 0, 0, 4000281, 0, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(287, 0, NULL, 'S', 1239, 0, 3, 865.929, 1955.6, -94.397, -52.673, 0, 0, 0, 0, 0, 4000287, 0, 1000090, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(290, 0, NULL, 'DRUG SELLING', 1239, 0, 3, 2792.91, -1087.86, 31.258, -119.359, 1204.66, -13.852, 1000.92, 199.099, 2, 4000290, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(291, 0, NULL, 'fire exit', 1239, 0, 3, 1220.7, -16.629, 1001.53, -91.676, 2790.35, -1088.8, 94.187, 84.444, 0, 4000291, 2, 4000290, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(292, 0, NULL, 'Lux', 1239, 0, 3, 1808.56, -1443.86, 995.046, -84.117, 0, 0, 0, 0, 0, 4000292, 0, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(293, 0, NULL, 'RESERVE PD', 1239, 0, 3, 1527.75, -1677.12, 2110.21, -80.665, 0, 0, 0, 0, 0, 4000293, 0, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(294, 0, NULL, 'RESERVE HQ', 1239, 0, 3, 2111.87, -1431.92, 1118.61, -94.059, 0, 0, 0, 0, 0, 4000294, 0, 59, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(296, 0, NULL, 'Veetayadi Vellayadi GH LSD', 1239, 0, 3, 1122.85, -2036.95, 69.894, 94.039, -548.683, 2257.36, 1500.97, 90.52, 0, 4000296, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 16, -256),
(299, 0, NULL, 'Exit', 19300, 0, 3, 1266.41, -1291.67, 1061.15, -88.338, 1183.38, -1324.55, 13.573, 268.579, 0, 0, 1, 2, 0, 0, 0, 0, 1, 'None', 0, 0, -256),
(300, 0, NULL, 'roof', 19135, 0, 3, 246.714, 87.9, 1003.64, -4.064, 1563.87, -1684.15, 28.396, 164.761, 0, 0, 6, 59, 0, 1, 0, 0, 1, 'None', 1, -1, -256),
(301, 0, NULL, 'Devalokam GH', 1239, 0, 3, 669.602, -2194.2, 19.011, 240.419, 2495.83, -1692.22, 1014.74, 169.273, 3, 4000301, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(302, 0, NULL, 'jail', 1239, 0, 3, 250.097, 87.048, 1002.96, 84.222, 251.634, 87.135, 1002.45, 266.76, 6, 1, 6, 59, 0, 0, 0, 0, 1, 'None', 1, -1, -256),
(310, 0, NULL, 'exit', 1239, 0, 3, 2155.85, 1598.3, 999.968, -106.355, 1710.2, -1740.92, 13.534, 262.523, 0, 0, 1, 1, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(311, 0, NULL, 'exit', 1239, 0, 3, 2155.78, 1597.92, 999.967, 93.962, 1712.26, -1741.15, 13.538, 272.168, 0, 0, 1, 4, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(312, 0, NULL, '/getmats', 1279, 0, 3, 588.267, -1527.05, 15.17, 124.987, 0, 0, 0, 0, 0, 4000312, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(313, 0, NULL, '0', 1239, 0, 3, 1251.09, -1299.28, 1061.87, -2.925, 0, 0, 0, 0, 0, 4000313, 1, 98, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(316, 0, NULL, '::', 1239, 0, 3, 1836.83, -1683.3, 13.33, -62.017, 2233.95, 1714.31, 1012.38, 165.089, 1, 4000316, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 34, -256),
(317, 0, NULL, 'cell', 1239, 0, 3, -2776.56, 390.279, 3001.09, 155.175, 1227.43, -1317.69, 796.751, 163.416, 7, 4000317, 0, 5000, 0, 1, 0, 0, 1, 'None', 1, 0, -256),
(318, 0, NULL, 'L V Police Department', 1247, 0, 3, 2286.86, 2432.36, 10.82, 152.484, 246.716, 108.054, 1003.22, 356.253, 10, 4000318, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 20, -256),
(319, 0, NULL, 'BLACKMARKET', 2044, 0, 3, 2814.86, 973.5, 10.75, 183.888, 2140.54, -1173.59, -10.893, 356.145, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 18, -256),
(321, 0, NULL, 'SRRA  TOURS AND TRAVELS', 1239, 0, 3, 1752.57, -1894.11, 13.553, -95.37, 246.069, 108.984, 1002.78, 80.788, 10, 4000321, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(322, 0, 'Nobody', 'Washmoney', 1212, 0, 1, 1324.03, 286.234, 20.045, 336.574, 2541.89, -1304.31, 1025.07, 273.493, 2, 0, 0, 0, 0, 0, 0, 0, 1, '5858', 1, 46, -256),
(323, 0, NULL, 'AMbi', 1239, 0, 3, 986.771, -1553.72, 21.508, -88.808, 248.31, -1378.35, 53.109, 148.388, 0, 4000323, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(325, 0, NULL, 'light_top', 19300, 0, 3, 151.516, -1946.52, 3.773, 20.66, 154.41, -1951.9, 47.875, 337.754, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'None', 0, 0, -256),
(327, 0, NULL, 'bank', 1239, 0, 3, 1393.64, -21.464, 1000.93, 296.825, 0, 0, 0, 0, 0, 4000327, 22, 111, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(329, 0, NULL, 'Studio', 1239, 0, 3, -170.394, 1344.47, 1500.98, 270.813, -160.436, 1334.52, 1500.99, 254.138, 18, 4000329, 18, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(330, 0, NULL, 'bank', 1239, 0, 3, -2692.32, 791.153, 1500.97, 46.003, 0, 0, 0, 0, 0, 4000330, 90, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(331, 0, NULL, '/robbank1', 19605, 0, 3, -2694.43, 810.929, 1500.97, 92.919, 1427.84, 1426.91, 10.969, 273.276, 0, 4000331, 90, 4000029, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(332, 0, NULL, 'vault', 1239, 0, 3, 1463.49, 1426.67, 11.109, -85.547, 1920.62, -2443.14, 13.735, 276.715, 0, 4000332, 0, 4000331, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(334, 0, NULL, 'LV Planning Department', 1239, 0, 3, 2412.51, 1124.14, 10.82, 106.823, 390.764, 173.942, 1008.38, 79.524, 3, 4000334, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 30, -256),
(335, 0, NULL, 'LV Hospital', 11738, 0, 3, 1607.12, 1815.25, 10.82, 4.292, -1772.27, -2019.08, 1500.79, 352.579, 90, 4000335, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 22, -256),
(336, 0, NULL, 'lv airport', 19300, 1, 3, 1529.99, 1416.29, 10.43, -38.096, 0, 0, 0, 0, 0, 4000336, 0, 0, 0, 0, 0, 0, 0, 'None', 0, 5, -256),
(337, 0, NULL, '@here', 1239, 0, 3, -1421.56, -288.997, 14.148, -45, 0, 0, 0, 0, 0, 4000337, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(338, 0, NULL, 'abhi punda', 1239, 0, 3, 1534.96, -88.961, 19.522, -45.453, 1519.15, -80.172, 26.602, 326.703, 0, 4000338, 0, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(340, 0, NULL, 'PAWNSHOP', 1239, 0, 3, 1163.16, -1489.63, 15.413, -137.711, 81.833, 2496.38, 2001.09, 350.77, 1, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(345, 0, NULL, '.', 19300, 0, 3, 1266.31, -1291.44, 1061.15, 116.341, 1184.08, -1319.03, 13.569, 275.838, 0, 4000345, 1, 1000, 0, 0, 0, 0, 1, 'None', 0, 0, -256),
(346, 679, 'Sasuke_Uchiha', 'backdoor', 19300, 0, 3, 484.8, -1114.19, 82.359, -31.995, 1372.41, -2143.21, 1050.59, 166.233, 3, 4000346, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(348, 0, NULL, 'exit', 1239, 0, 3, 1162.12, -1336.81, 31.5, 5.807, 1148.21, -1342.83, 13.647, 148.67, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(349, 0, NULL, 'top', 1239, 0, 3, 1147.87, -1342.74, 13.638, 174.385, 1161.93, -1336.67, 31.5, 147.259, 0, 4000349, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(351, 0, NULL, 'bank new', 1239, 0, 3, 259.698, -1377, 53.109, 120.061, -2693.78, 795.817, 1500.97, 221.447, 90, 4000351, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(354, 0, NULL, 'LSPD HELIPAD', 1239, 0, 3, 1524.48, -1677.91, 6.219, -101.341, 1564.91, -1667, 28.396, 176.362, 0, 4000354, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(356, 0, NULL, 'GARAGE', 1239, 0, 3, 1568.69, -1690.65, 5.891, 350.873, 2341.85, 74.733, 1501.99, 186.121, 0, 5000, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(357, 0, NULL, 'GARAGE', 1239, 0, 3, -2795.3, 363.059, 3004.6, 157.593, 1568.61, -1689.98, 6.219, 5.149, 0, 0, 0, 5000, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(366, 0, NULL, 'top', 1239, 0, 3, 282.757, -1615.45, 33.044, -18.123, 279.605, -1619.11, 114.678, 261.634, 0, 4000366, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(372, 0, NULL, 'ROOF TOP', 1239, 0, 3, 1292.54, -786.2, 1089.94, -177.124, -1065.89, -997.33, 147.783, 4.545, 0, 4000372, 5, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(375, 21, 'Cruz_Annan', 'boss secondhand shop call 2255', 1239, 0, 3, 2568.48, 1416.31, 11.07, -90.209, 0, 0, 0, 0, 0, 4000375, 0, 0, 7, 0, 0, 0, 0, 'None', 1, -1, -256),
(376, 0, NULL, 'PEAKY BLINDERS [ CLUB ]', 1239, 0, 3, -1330.98, 476.04, 7.188, 126.148, 0, 0, 0, 0, 0, 4000376, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 23, -256),
(377, 0, NULL, 'VIP LOUNGE', 19133, 0, 3, 1797.61, -1578.94, 14.085, 279.025, 975.32, -8.705, 1001.15, 64.958, 3, 4000377, 0, 0, 0, 0, 1, 0, 1, 'None', 1, 44, -256),
(384, 0, NULL, 'EMPLOYMENT OFFICE ', 1239, 0, 3, 1289.15, -1271.52, 13.54, -174.728, 1285.81, -1270.22, 13.594, 157.768, 0, 4000384, 0, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(385, 0, NULL, 'Newbie 24/7 ', 1239, 0, 3, 820.793, -1386.98, 13.62, 283.904, -27.217, -57.274, 1003.55, 357.991, 6, 4000385, 0, 0, 0, 0, 0, 0, 1, 'None', 1, -1, -256);

-- --------------------------------------------------------

--
-- Table structure for table `factiongarage`
--

CREATE TABLE `factiongarage` (
  `id` int(10) NOT NULL,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_r` float DEFAULT 0,
  `pos_a` float DEFAULT 0,
  `pos_b` float DEFAULT 0,
  `pos_c` float DEFAULT 0,
  `pos_d` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `factiongarage`
--

INSERT INTO `factiongarage` (`id`, `pos_x`, `pos_y`, `pos_z`, `pos_r`, `pos_a`, `pos_b`, `pos_c`, `pos_d`) VALUES
(1, 1150.93, -1250.79, 14.749, 6.82, 1151.37, -1231.33, 16.739, 187.158),
(2, 1572.94, -1624.9, 13.383, 143.297, 1571.07, -1612.24, 13.383, 80.254),
(3, 1633.65, -1796, 13.51, 350.729, 1633.53, -1803.94, 13.516, 204.312),
(4, 778.073, -1362.04, 13.533, 354.471, 778.436, -1350.14, 13.534, 358.945);

-- --------------------------------------------------------

--
-- Table structure for table `factionlockers`
--

CREATE TABLE `factionlockers` (
  `id` int(10) NOT NULL,
  `factionid` tinyint(2) DEFAULT NULL,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `interior` tinyint(2) DEFAULT 0,
  `world` int(10) DEFAULT 0,
  `iconid` smallint(5) DEFAULT 1239,
  `label` tinyint(1) DEFAULT 1,
  `weapon_kevlar` tinyint(1) DEFAULT 1,
  `weapon_medkit` tinyint(1) DEFAULT 1,
  `weapon_nitestick` varchar(1) DEFAULT '0',
  `weapon_mace` tinyint(1) DEFAULT 0,
  `weapon_deagle` tinyint(1) DEFAULT 1,
  `weapon_shotgun` tinyint(1) DEFAULT 1,
  `weapon_mp5` tinyint(1) DEFAULT 1,
  `weapon_m4` tinyint(1) DEFAULT 1,
  `weapon_spas12` tinyint(1) DEFAULT 1,
  `weapon_sniper` tinyint(1) DEFAULT 1,
  `weapon_camera` tinyint(1) DEFAULT 0,
  `weapon_fire_extinguisher` tinyint(1) DEFAULT 0,
  `weapon_painkillers` tinyint(1) DEFAULT 0,
  `price_kevlar` smallint(5) DEFAULT 100,
  `price_medkit` smallint(5) DEFAULT 50,
  `price_nitestick` smallint(5) DEFAULT 0,
  `price_mace` smallint(5) DEFAULT 0,
  `price_deagle` smallint(5) DEFAULT 850,
  `price_shotgun` smallint(5) DEFAULT 1000,
  `price_mp5` smallint(5) DEFAULT 1500,
  `price_m4` smallint(5) DEFAULT 2500,
  `price_spas12` smallint(5) DEFAULT 3500,
  `price_sniper` smallint(5) DEFAULT 5000,
  `price_camera` smallint(5) DEFAULT 0,
  `price_fire_extinguisher` smallint(5) DEFAULT 0,
  `price_painkillers` smallint(5) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=COMPACT;

--
-- Dumping data for table `factionlockers`
--

INSERT INTO `factionlockers` (`id`, `factionid`, `pos_x`, `pos_y`, `pos_z`, `interior`, `world`, `iconid`, `label`, `weapon_kevlar`, `weapon_medkit`, `weapon_nitestick`, `weapon_mace`, `weapon_deagle`, `weapon_shotgun`, `weapon_mp5`, `weapon_m4`, `weapon_spas12`, `weapon_sniper`, `weapon_camera`, `weapon_fire_extinguisher`, `weapon_painkillers`, `price_kevlar`, `price_medkit`, `price_nitestick`, `price_mace`, `price_deagle`, `price_shotgun`, `price_mp5`, `price_m4`, `price_spas12`, `price_sniper`, `price_camera`, `price_fire_extinguisher`, `price_painkillers`) VALUES
(1, 1, 2326.52, 63.016, 1502, 0, 5000, 1239, 1, 1, 1, '0', 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 100, 50, 0, 0, 850, 1000, 1500, 2500, 3500, 5000, 0, 0, 0),
(3, 4, 1654.41, -1791.97, 13.784, 0, 0, 1239, 1, 1, 1, '0', 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 100, 50, 0, 0, 850, 1000, 1500, 2500, 3500, 5000, 0, 0, 0),
(5, 2, 1174.1, -1356.14, 14.303, 0, 0, 1239, 1, 1, 1, '0', 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 100, 50, 0, 0, 850, 1000, 1500, 2500, 3500, 5000, 0, 0, 0),
(6, 3, -210.311, 1297.38, 1507.67, 18, 0, 1239, 1, 1, 1, '0', 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 100, 50, 0, 0, 850, 1000, 1500, 2500, 3500, 5000, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `factionpay`
--

CREATE TABLE `factionpay` (
  `id` tinyint(2) DEFAULT NULL,
  `rank` tinyint(2) DEFAULT NULL,
  `amount` int(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `factionpay`
--

INSERT INTO `factionpay` (`id`, `rank`, `amount`) VALUES
(1, 6, 100000),
(1, 5, 80000),
(1, 4, 60000),
(1, 3, 50000),
(1, 2, 25000),
(1, 1, 15000),
(1, 0, 10000),
(4, 5, 100000),
(4, 4, 80000),
(4, 3, 60000),
(4, 2, 40000),
(4, 1, 20000);

-- --------------------------------------------------------

--
-- Table structure for table `factionranks`
--

CREATE TABLE `factionranks` (
  `id` tinyint(2) DEFAULT NULL,
  `rank` tinyint(2) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `factionranks`
--

INSERT INTO `factionranks` (`id`, `rank`, `name`) VALUES
(1, 5, 'ADGP'),
(1, 4, 'SI'),
(1, 3, 'CI'),
(1, 2, 'HEAD CONSTABLE'),
(1, 1, 'CONSTABLE'),
(1, 0, 'TRAINEE'),
(1, 6, 'DGP'),
(4, 5, 'Chief Mechanic'),
(4, 4, 'Senior Mechanic'),
(4, 1, 'Trainee Mechanic'),
(4, 3, 'General Mechanic'),
(4, 2, 'Junior Mechanic'),
(2, 0, 'ASSISTANT DOCTOR'),
(2, 1, 'JUNIOR DOCTOR'),
(2, 2, 'SENIOR DOCTOR'),
(2, 3, 'SENIOR SURGEON'),
(2, 4, 'HEAD DOCTOR'),
(3, 0, 'Trainee'),
(3, 1, 'Camerman'),
(3, 2, 'Junior Reporter '),
(3, 3, 'Senior Reporter'),
(3, 4, 'Head Reporter'),
(3, 5, 'Chief Reporter'),
(2, 5, 'CHIEF DOCTOR');

-- --------------------------------------------------------

--
-- Table structure for table `factions`
--

CREATE TABLE `factions` (
  `id` tinyint(2) DEFAULT NULL,
  `name` varchar(48) DEFAULT NULL,
  `shortname` tinytext DEFAULT NULL,
  `leader` varchar(24) DEFAULT 'No-one',
  `type` tinyint(2) DEFAULT 0,
  `color` int(10) DEFAULT -1,
  `rankcount` tinyint(2) DEFAULT 6,
  `lockerx` float DEFAULT 0,
  `lockery` float DEFAULT 0,
  `lockerz` float DEFAULT 0,
  `lockerinterior` tinyint(2) DEFAULT 0,
  `lockerworld` int(10) DEFAULT 0,
  `turftokens` int(11) DEFAULT 0,
  `fstashx` float DEFAULT 0,
  `fstashy` float DEFAULT 0,
  `fstashz` float DEFAULT 0,
  `fstashinterior` tinyint(2) DEFAULT 0,
  `fstashworld` int(10) DEFAULT 0,
  `fpainkillers` int(10) DEFAULT 0,
  `fcash` int(10) DEFAULT 0,
  `fdirtycash` int(10) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `factions`
--

INSERT INTO `factions` (`id`, `name`, `shortname`, `leader`, `type`, `color`, `rankcount`, `lockerx`, `lockery`, `lockerz`, `lockerinterior`, `lockerworld`, `turftokens`, `fstashx`, `fstashy`, `fstashz`, `fstashinterior`, `fstashworld`, `fpainkillers`, `fcash`, `fdirtycash`) VALUES
(1, 'NCRP POLICE DEPARTMENT', NULL, 'No-one', 1, 1044480, 7, 934.969, 1280.76, 7.726, 0, 0, 3, 2331.15, 94.79, 1502, 0, 5000, 0, 0, 0),
(2, 'NCRP MEDICAL DEPARTMENT', NULL, 'No-one', 2, -1727426560, 6, 1541.68, -1675.15, 13.553, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 'NCRP NEWS', NULL, 'No-one', 3, 10066176, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 'NCRP MECHANIC SERVICE', NULL, 'No-one', 7, 16711680, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `factionskins`
--

CREATE TABLE `factionskins` (
  `id` tinyint(2) DEFAULT NULL,
  `slot` tinyint(2) DEFAULT NULL,
  `skinid` smallint(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `factionskins`
--

INSERT INTO `factionskins` (`id`, `slot`, `skinid`) VALUES
(1, 0, 300),
(1, 1, 280),
(1, 2, 281),
(1, 3, 282),
(1, 4, 288),
(4, 0, 50),
(4, 1, 42),
(4, 2, 0),
(2, 0, 275),
(2, 1, 276),
(2, 2, 274),
(1, 5, 283),
(1, 6, 306),
(1, 7, 309),
(3, 5, 147),
(3, 0, 188),
(3, 1, 17),
(3, 2, 187),
(3, 3, 147),
(3, 4, 147);

-- --------------------------------------------------------

--
-- Table structure for table `flags`
--

CREATE TABLE `flags` (
  `id` int(10) NOT NULL,
  `uid` int(10) DEFAULT NULL,
  `flaggedby` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(128) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `furniture`
--

CREATE TABLE `furniture` (
  `id` int(10) NOT NULL,
  `houseid` int(10) DEFAULT NULL,
  `modelid` smallint(5) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `price` int(10) DEFAULT NULL,
  `pos_x` float DEFAULT NULL,
  `pos_y` float DEFAULT NULL,
  `pos_z` float DEFAULT NULL,
  `rot_x` float DEFAULT NULL,
  `rot_y` float DEFAULT NULL,
  `rot_z` float DEFAULT NULL,
  `interior` tinyint(2) DEFAULT NULL,
  `world` int(10) DEFAULT NULL,
  `door_opened` tinyint(1) DEFAULT 0,
  `door_locked` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ganggarage`
--

CREATE TABLE `ganggarage` (
  `id` int(10) NOT NULL,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_r` float DEFAULT 0,
  `pos_a` float DEFAULT 0,
  `pos_b` float DEFAULT 0,
  `pos_c` float DEFAULT 0,
  `pos_d` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ganggarage`
--

INSERT INTO `ganggarage` (`id`, `pos_x`, `pos_y`, `pos_z`, `pos_r`, `pos_a`, `pos_b`, `pos_c`, `pos_d`) VALUES
(1, 2505.94, -1236.45, 37.205, 168.337, 2497.59, -1219.49, 36.633, 77.059);

-- --------------------------------------------------------

--
-- Table structure for table `gangranks`
--

CREATE TABLE `gangranks` (
  `id` tinyint(2) DEFAULT NULL,
  `rank` tinyint(2) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `gangranks`
--

INSERT INTO `gangranks` (`id`, `rank`, `name`) VALUES
(1, 6, 'Raajav'),
(1, 5, 'Thala'),
(1, 4, 'Thamburan'),
(1, 3, 'Shonna'),
(1, 2, 'Shinnan'),
(1, 1, 'Kenda'),
(1, 0, 'Tettam'),
(2, 0, 'Boss');

-- --------------------------------------------------------

--
-- Table structure for table `gangs`
--

CREATE TABLE `gangs` (
  `id` tinyint(2) DEFAULT NULL,
  `name` varchar(32) DEFAULT 'None',
  `motd` varchar(128) DEFAULT 'None',
  `leader` varchar(24) DEFAULT 'No-one',
  `color` int(10) DEFAULT -256,
  `strikes` tinyint(1) DEFAULT 0,
  `level` tinyint(2) DEFAULT 1,
  `points` int(10) DEFAULT 0,
  `turftokens` int(10) DEFAULT 0,
  `stash_x` float DEFAULT 0,
  `stash_y` float DEFAULT 0,
  `stash_z` float DEFAULT 0,
  `stashinterior` tinyint(2) DEFAULT 0,
  `stashworld` int(10) DEFAULT 0,
  `cash` int(10) DEFAULT 0,
  `materials` int(10) DEFAULT 0,
  `ammo` int(10) DEFAULT 0,
  `pot` int(10) DEFAULT 0,
  `crack` int(10) DEFAULT 0,
  `meth` int(10) DEFAULT 0,
  `painkillers` int(10) DEFAULT 0,
  `pistolammo` int(10) DEFAULT 0,
  `shotgunammo` int(10) DEFAULT 0,
  `smgammo` int(10) DEFAULT 0,
  `arammo` int(10) DEFAULT 0,
  `rifleammo` int(10) DEFAULT 0,
  `hpammo` int(10) DEFAULT 0,
  `poisonammo` int(10) DEFAULT 0,
  `fmjammo` int(10) DEFAULT 0,
  `weapon_9mm` int(10) DEFAULT 0,
  `weapon_sdpistol` int(10) DEFAULT 0,
  `weapon_deagle` int(10) DEFAULT 0,
  `weapon_shotgun` int(10) DEFAULT 0,
  `weapon_spas12` int(10) DEFAULT 0,
  `weapon_sawnoff` int(10) DEFAULT 0,
  `weapon_tec9` int(10) DEFAULT 0,
  `weapon_uzi` int(10) DEFAULT 0,
  `weapon_mp5` int(10) DEFAULT 0,
  `weapon_ak47` int(10) DEFAULT 0,
  `weapon_m4` int(10) DEFAULT 0,
  `weapon_rifle` int(10) DEFAULT 0,
  `weapon_sniper` int(10) DEFAULT 0,
  `weapon_molotov` int(10) DEFAULT 0,
  `armsdealer` tinyint(1) DEFAULT 0,
  `drugdealer` tinyint(1) DEFAULT 0,
  `arms_x` float DEFAULT 0,
  `arms_y` float DEFAULT 0,
  `arms_z` float DEFAULT 0,
  `arms_a` float DEFAULT 0,
  `drug_x` float DEFAULT 0,
  `drug_y` float DEFAULT 0,
  `drug_z` float DEFAULT 0,
  `drug_a` float DEFAULT 0,
  `armsworld` int(10) DEFAULT 0,
  `drugworld` int(10) DEFAULT 0,
  `drugweed` int(10) DEFAULT 0,
  `drugcocaine` int(10) DEFAULT 0,
  `drugmeth` int(10) DEFAULT 0,
  `drugcrack` int(10) DEFAULT 0,
  `drugpot` int(10) DEFAULT 0,
  `crack_price` int(10) DEFAULT 0,
  `pot_price` int(10) DEFAULT 0,
  `armsmaterials` int(10) DEFAULT 0,
  `armsprice_1` int(10) DEFAULT 0,
  `armsprice_2` int(10) DEFAULT 0,
  `armsprice_3` int(10) DEFAULT 0,
  `armsprice_4` int(10) DEFAULT 0,
  `armsprice_5` int(10) DEFAULT 0,
  `armsprice_6` int(10) DEFAULT 0,
  `armsprice_7` int(10) DEFAULT 0,
  `armsprice_8` int(10) DEFAULT 0,
  `armsprice_9` int(10) DEFAULT 0,
  `armsprice_10` int(10) DEFAULT 0,
  `armsprice_11` int(10) DEFAULT 0,
  `armsprice_12` int(10) DEFAULT 0,
  `weed_price` int(10) DEFAULT 0,
  `cocaine_price` int(10) DEFAULT 0,
  `meth_price` int(10) DEFAULT 0,
  `armsammo` int(10) DEFAULT 0,
  `alliance` int(10) NOT NULL DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `gangs`
--

INSERT INTO `gangs` (`id`, `name`, `motd`, `leader`, `color`, `strikes`, `level`, `points`, `turftokens`, `stash_x`, `stash_y`, `stash_z`, `stashinterior`, `stashworld`, `cash`, `materials`, `ammo`, `pot`, `crack`, `meth`, `painkillers`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `weapon_9mm`, `weapon_sdpistol`, `weapon_deagle`, `weapon_shotgun`, `weapon_spas12`, `weapon_sawnoff`, `weapon_tec9`, `weapon_uzi`, `weapon_mp5`, `weapon_ak47`, `weapon_m4`, `weapon_rifle`, `weapon_sniper`, `weapon_molotov`, `armsdealer`, `drugdealer`, `arms_x`, `arms_y`, `arms_z`, `arms_a`, `drug_x`, `drug_y`, `drug_z`, `drug_a`, `armsworld`, `drugworld`, `drugweed`, `drugcocaine`, `drugmeth`, `drugcrack`, `drugpot`, `crack_price`, `pot_price`, `armsmaterials`, `armsprice_1`, `armsprice_2`, `armsprice_3`, `armsprice_4`, `armsprice_5`, `armsprice_6`, `armsprice_7`, `armsprice_8`, `armsprice_9`, `armsprice_10`, `armsprice_11`, `armsprice_12`, `weed_price`, `cocaine_price`, `meth_price`, `armsammo`, `alliance`) VALUES
(1, 'LATIN EAGLES', 'None', 'Moro_Exe', -1727987968, 0, 1, 7, 13, 2516.2, -1224.95, 39.016, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1),
(2, 'SAMHRA 51', 'None', '0', 13382400, 0, 1, 1, 9, 986.923, -671.114, 121.976, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1);

-- --------------------------------------------------------

--
-- Table structure for table `gangskins`
--

CREATE TABLE `gangskins` (
  `id` tinyint(2) DEFAULT NULL,
  `slot` tinyint(2) DEFAULT NULL,
  `skinid` smallint(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `gangskins`
--

INSERT INTO `gangskins` (`id`, `slot`, `skinid`) VALUES
(1, 0, 132),
(1, 1, 230);

-- --------------------------------------------------------

--
-- Table structure for table `garages`
--

CREATE TABLE `garages` (
  `id` int(10) NOT NULL,
  `ownerid` int(10) DEFAULT 0,
  `owner` varchar(24) DEFAULT NULL,
  `type` tinyint(1) DEFAULT 0,
  `price` int(10) DEFAULT 0,
  `locked` tinyint(1) DEFAULT 0,
  `timestamp` int(10) DEFAULT 0,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_a` float DEFAULT 0,
  `exit_x` float DEFAULT 0,
  `exit_y` float DEFAULT 0,
  `exit_z` float DEFAULT 0,
  `exit_a` float DEFAULT 0,
  `world` int(10) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gasstation`
--

CREATE TABLE `gasstation` (
  `id` int(10) NOT NULL,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_a` float DEFAULT 0,
  `stock` int(10) DEFAULT 0,
  `price` int(10) DEFAULT 0,
  `lockerinterior` int(10) DEFAULT 0,
  `lockerworld` int(10) DEFAULT 0,
  `lockery` float DEFAULT 0,
  `lockerz` float DEFAULT 0,
  `lockerx` float DEFAULT 0,
  `cash` int(10) DEFAULT 10,
  `owner` varchar(20) DEFAULT 'The State',
  `ownerid` int(10) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gasstation`
--

INSERT INTO `gasstation` (`id`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `stock`, `price`, `lockerinterior`, `lockerworld`, `lockery`, `lockerz`, `lockerx`, `cash`, `owner`, `ownerid`) VALUES
(1, 1004.13, -940.171, 42.18, 174.817, 172, 70, 0, 0, 0, 0, 0, 32000, 'Simon_Josh', 1),
(2, 1003.77, -933.362, 42.18, 159.868, 266, 70, 0, 0, 0, 0, 0, 4210, 'Simon_Josh', 1);

-- --------------------------------------------------------

--
-- Table structure for table `gates`
--

CREATE TABLE `gates` (
  `gateID` int(12) NOT NULL,
  `gateModel` int(12) DEFAULT 980,
  `gateSpeed` float DEFAULT 0,
  `gateTime` int(12) DEFAULT 0,
  `gateX` float DEFAULT 0,
  `gateY` float DEFAULT 0,
  `gateZ` float DEFAULT 0,
  `gateRX` float DEFAULT 0,
  `gateRY` float DEFAULT 0,
  `gateRZ` float DEFAULT 0,
  `gateInterior` int(12) DEFAULT 0,
  `gateWorld` int(12) DEFAULT 0,
  `gateMoveX` float DEFAULT 0,
  `gateMoveY` float DEFAULT 0,
  `gateMoveZ` float DEFAULT 0,
  `gateMoveRX` float DEFAULT 0,
  `gateMoveRY` float DEFAULT 0,
  `gateMoveRZ` float DEFAULT 0,
  `gateLinkID` int(12) DEFAULT 0,
  `gateFaction` int(12) DEFAULT 0,
  `gatePass` varchar(32) DEFAULT NULL,
  `gateRadius` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `gates`
--

INSERT INTO `gates` (`gateID`, `gateModel`, `gateSpeed`, `gateTime`, `gateX`, `gateY`, `gateZ`, `gateRX`, `gateRY`, `gateRZ`, `gateInterior`, `gateWorld`, `gateMoveX`, `gateMoveY`, `gateMoveZ`, `gateMoveRX`, `gateMoveRY`, `gateMoveRZ`, `gateLinkID`, `gateFaction`, `gatePass`, `gateRadius`) VALUES
(5, 2990, 6, 0, 264.139, -1333.56, 56.1151, 0.4999, -1.2999, 35.9482, 0, 0, 264.238, -1333.4, 48.6273, 0.4999, -1.2999, 35.9482, -1, -1, 'kandari', 5),
(11, 18981, 3, 0, -874.117, -1285, 3125.43, 0, 0, -177.07, 0, 4000007, -870.162, -1284.8, 3106.91, -1000, -1000, -1000, -1, -1, '', 5),
(13, 1660, 3, 0, 376.594, -2096.15, 3.9449, 0, 0, 357.903, 0, 0, 376.672, -2091.82, -2.1649, -1000, -1000, -1000, -1, -1, '', 5),
(14, 3361, 3, 0, 356.977, -2090.67, 4.715, 0, 0, -179.349, 0, 0, 356.977, -2090.67, 4.715, 0, 0, -179.349, -1, -1, '', 4),
(15, 3406, 3, 0, 352.807, -2093.49, 0.554, 0, 0, 90.5705, 0, 0, 352.807, -2093.49, 0.554, 0, 0, 90.5705, -1, -1, '', 5),
(16, 3406, 3, 0, 348.975, -2099.35, -1.1351, 0, 0, 179.869, 0, 0, 348.972, -2100.52, -1.7851, 0, 0, 179.869, -1, -1, '', 5),
(20, 3604, 3, 0, 274.957, -1211.31, 76.5645, 0, 2, -44.8136, 0, 0, 242.699, -1228.75, 76.0508, 0, 0, 39.7863, -1, -1, '', 5),
(28, 18850, 3, 0, -117.689, -1743.17, -9.2622, 0, 0, 66.094, 0, 0, -98.9493, -1734.23, -6.2722, -1000, -1000, -1000, -1, -1, '', 5),
(38, 980, 3, 0, 1622.87, -1861.46, 13.5437, 0, 0, 179.075, 0, 0, 1623.76, -1860.33, 3.5428, -1000, -1000, -1000, -1, 7, '', 5),
(52, 980, 3, 0, 262.772, 90.8347, 1002.43, 0, 0, 277.774, 6, 59, 262.772, 90.8347, 992.433, -1000, -1000, -1000, -1, 1, '', 5),
(69, 980, 0, 0, 488.53, -1735.42, 11.9446, -0.4999, 0, 173.742, 0, 0, 488.53, -1735.42, 11.9446, -0.4999, 0, 173.742, -1, -1, '', 5),
(70, 980, 0, 0, 1024.82, -1029.38, 32.0577, 0, -0.4, -0.3966, 0, 0, 1024.89, -1029.86, 21.8982, -1000, -1000, -1000, -1, -1, '', 5),
(96, 980, 0, 0, 2071.26, -1831.32, 13.5468, 0, 0, 89.4222, 0, 0, 2071.26, -1831.32, 3.5468, -1000, -1000, -1000, -1, -1, '', 5),
(112, 980, 3, 0, 1588.32, -1638.03, 13.8926, -1.1999, 0.2998, 179.682, 0, 0, 1588.59, -1638.25, 3.3894, -1000, -1000, -1000, -1, 1, '', 5),
(122, 980, 0, 0, 1227.23, -1316.81, 796.75, 0, 0, 4.0732, 7, 1, 1227.23, -1316.81, 786.75, -1000, -1000, -1000, -1, -1, '', 5),
(127, 980, 0, 0, 1227.67, -1316.74, 796.75, 0, 0, 351.357, 7, 4000317, 1227.67, -1316.74, 786.75, -1000, -1000, -1000, -1, -1, '', 5),
(147, 980, 3, 0, 1525.61, 2778.03, 12.3618, 0, 0, 269.63, 0, 0, 1524.34, 2777.97, 0.6718, -1000, -1000, -1000, 148, -1, 'rex', 5),
(148, 980, 3, 0, 1525.38, 2768, 12.3318, 0, 0, 267.939, 0, 0, 1524.73, 2768.07, 0.6718, -1000, -1000, -1000, 147, -1, 'rex', 5),
(150, 2949, 3, 0, 2118.15, -2274.56, 19.6728, 0.3, 0.3998, 42.3451, 0, 0, 2118.15, -2274.56, 19.6728, 0.3, 0.3998, 115.945, -1, -1, '6565', 5),
(152, 1495, 20, 0, 923.689, -486.493, 842.907, 0, 0, 90.1864, 7, 1000321, 923.689, -486.493, 842.907, 0, 0, -179.314, -1, -1, '5858', 5),
(153, 976, 3, 0, 1301.16, -2057.6, 57.5377, -0.0996, 0.5999, -88.8526, 0, 0, 1301.16, -2057.57, 54.0377, -0.0996, 0.5999, -88.8526, 154, 4, '7025', 5),
(154, 976, 3, 0, 1300.8, -2048.65, 57.6543, 0, 0, -86.605, 0, 0, 1300.8, -2048.65, 54.0345, 0, 0, -86.605, 153, 4, '2255', 5),
(155, 985, 3, 0, 1260.67, -2049.22, 60.0069, 0, 0, -179.984, 0, 0, 1255.18, -2049.22, 60.0069, 0, 0, -179.984, 159, -1, '7025', 5),
(156, 986, 3, 0, 923.77, -484.918, 845.407, 0, 0, -2.4328, 0, 0, 296.181, -1358.48, 53.2455, 0, 0, 130.895, 155, -1, '5858', 5),
(159, 986, 3, 0, 1268.66, -2049.39, 60.0161, 0, 0, 177.877, 0, 0, 1274.88, -2049.63, 60.0161, 0, 0, 177.877, 155, -1, '7025', 5),
(164, 7657, 3, 0, 1527.38, 663.375, 11.455, 0, 0, 0.3075, 0, 0, 1547.42, 663.483, 11.455, 0, 0, 0.3075, -1, -1, '', 5),
(166, 7657, 3, 0, 1447.46, 663.341, 11.3573, 0, 0, 0.5746, 0, 0, 1427.48, 663.14, 11.3573, 0, 0, 0.5746, -1, -1, '', 5),
(169, 989, 3, 0, 1328.36, 294.235, 20.4545, 0, 0, 82.8143, 0, 0, 1328.36, 294.235, 17.1046, 0, 0, 82.8143, -1, -1, '1', 5),
(174, 980, 3, 0, 1002.22, -644.405, 122.21, 0, 0, 23.0309, 0, 0, 1003.87, -644.117, 111.244, -1000, -1000, -1000, -1, -1, '', 5),
(180, 980, 3, 0, -1335.06, 487.695, 12.1976, 0, 0, 359.605, 0, 0, -1334.64, 487.707, 2.1971, -1000, -1000, -1000, -1, -1, '007', 5),
(181, 980, 3, 0, -1529.94, 481.822, 7.1796, 0, 0, 179.017, 0, 0, -1529.64, 483.499, -2.8203, -1000, -1000, -1000, -1, -1, '007', 5);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='for the heist';

-- --------------------------------------------------------

--
-- Table structure for table `houses`
--

CREATE TABLE `houses` (
  `id` int(10) NOT NULL,
  `ownerid` int(10) DEFAULT 0,
  `owner` varchar(24) DEFAULT 'Nobody',
  `type` tinyint(2) DEFAULT 0,
  `price` int(10) DEFAULT 0,
  `rentprice` int(10) DEFAULT 0,
  `level` tinyint(2) DEFAULT 0,
  `locked` tinyint(1) DEFAULT 0,
  `timestamp` int(10) DEFAULT 0,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_a` float DEFAULT 0,
  `int_x` float DEFAULT 0,
  `int_y` float DEFAULT 0,
  `int_z` float DEFAULT 0,
  `int_a` float DEFAULT 0,
  `interior` tinyint(2) DEFAULT 0,
  `world` int(10) DEFAULT 0,
  `outsideint` int(10) DEFAULT 0,
  `outsidevw` int(10) DEFAULT 0,
  `cash` int(10) DEFAULT 0,
  `materials` int(10) DEFAULT 0,
  `pot` int(10) DEFAULT 0,
  `crack` int(10) DEFAULT 0,
  `meth` int(10) DEFAULT 0,
  `painkillers` int(10) DEFAULT 0,
  `weapon_1` tinyint(2) DEFAULT 0,
  `weapon_2` tinyint(2) DEFAULT 0,
  `weapon_3` tinyint(2) DEFAULT 0,
  `weapon_4` tinyint(2) DEFAULT 0,
  `weapon_5` tinyint(2) DEFAULT 0,
  `weapon_6` tinyint(2) DEFAULT 0,
  `weapon_7` tinyint(2) DEFAULT 0,
  `weapon_8` tinyint(2) DEFAULT 0,
  `weapon_9` tinyint(2) DEFAULT 0,
  `weapon_10` tinyint(2) DEFAULT 0,
  `ammo_1` smallint(5) DEFAULT 0,
  `ammo_2` smallint(5) DEFAULT 0,
  `ammo_3` smallint(5) DEFAULT 0,
  `ammo_4` smallint(5) DEFAULT 0,
  `ammo_5` smallint(5) DEFAULT 0,
  `ammo_6` tinyint(2) DEFAULT 0,
  `ammo_7` tinyint(2) DEFAULT 0,
  `ammo_8` tinyint(2) DEFAULT 0,
  `ammo_9` tinyint(2) DEFAULT 0,
  `ammo_10` tinyint(2) DEFAULT 0,
  `pistolammo` smallint(5) DEFAULT 0,
  `shotgunammo` smallint(5) DEFAULT 0,
  `smgammo` smallint(5) DEFAULT 0,
  `arammo` smallint(5) DEFAULT 0,
  `rifleammo` smallint(5) DEFAULT 0,
  `hpammo` smallint(5) DEFAULT 0,
  `poisonammo` smallint(5) DEFAULT 0,
  `fmjammo` smallint(5) DEFAULT 0,
  `robbed` smallint(6) NOT NULL DEFAULT 3,
  `robbing` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `houses`
--

INSERT INTO `houses` (`id`, `ownerid`, `owner`, `type`, `price`, `rentprice`, `level`, `locked`, `timestamp`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `int_x`, `int_y`, `int_z`, `int_a`, `interior`, `world`, `outsideint`, `outsidevw`, `cash`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `robbed`, `robbing`) VALUES
(2, 0, 'Nobody', 0, 20000, 0, 0, 0, 0, 1179.89, -1260.97, 18.898, -79.01, 244.2, 305.068, 999.148, 270.219, 1, 1000002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 0, 'Nobody', 1, 22000, 0, 0, 0, 0, 1187.44, -1261.03, 18.898, 81.617, 1434.08, -1832.79, 1313.56, 270, 2, 1000003, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 0, 'Nobody', 2, 23000, 0, 0, 0, 0, 1179.82, -1254.7, 18.898, -97.774, 2259.76, -1135.88, 1050.63, 270, 10, 1000004, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 0, 'Nobody', 3, 24000, 0, 0, 0, 0, 1187.36, -1254.54, 18.898, 87.807, 2008.83, -1698.85, 1165.7, 90, 8, 1000005, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 23, 'Black_Venom', 18, 1, 0, 0, 1, 1680891112, 1497.07, -687.894, 95.563, 176.643, 1298.87, -796.205, 1084.01, 0, 5, 1000007, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `insta_msgs`
--

CREATE TABLE `insta_msgs` (
  `id` int(10) NOT NULL,
  `user` int(10) DEFAULT 0,
  `username` varchar(24) DEFAULT NULL,
  `msg` varchar(500) DEFAULT NULL,
  `postDate` date DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `insta_msgs`
--

INSERT INTO `insta_msgs` (`id`, `user`, `username`, `msg`, `postDate`) VALUES
(12, 6, 'Professor Dinkan', 'hi guys', '2023-05-07'),
(18, 1, 'Simon Josh', 'hello', '2023-05-14');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `ID` int(12) DEFAULT 0,
  `invID` int(12) NOT NULL,
  `invItem` varchar(32) DEFAULT NULL,
  `invModel` int(12) DEFAULT 0,
  `invQuantity` int(12) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`) VALUES
(1, 1, 'white money', 1212, 2876858),
(2, 2, 'white money', 1212, 53530),
(3, 3, 'white money', 1212, 70000),
(4, 4, 'white money', 1212, 140937),
(1, 5, 'Driving License', 1581, 1),
(6, 6, 'white money', 1212, 29975),
(7, 8, 'white money', 1212, 101968),
(9, 10, 'white money', 1212, 119950),
(10, 11, 'white money', 1212, 44150),
(11, 14, 'white money', 1212, 169101),
(9, 15, 'Camera', 367, 1),
(9, 16, 'Cigars', 19897, 10),
(4, 17, 'Portable Radio', 18868, 1),
(6, 21, 'burger', 2703, 18),
(6, 22, 'pizza', 2702, 20),
(10, 23, 'Driving License', 1581, 1),
(13, 31, 'white money', 1212, 995000),
(8, 35, 'Pachila', 1578, 1),
(8, 37, 'burger', 2703, 4),
(8, 38, 'Mask', 11704, 1),
(10, 40, 'Portable Radio', 18868, 1),
(10, 41, 'Cigars', 19897, 8),
(12, 42, 'Portable Radio', 18868, 1),
(15, 47, 'white money', 1212, 4579),
(12, 48, 'Driving License', 1581, 1),
(15, 49, 'Portable Radio', 18868, 1),
(15, 51, 'Driving License', 1581, 1),
(20, 52, 'white money', 1212, 154700),
(8, 57, 'Black Money', 1550, 643999),
(19, 67, 'white money', 1212, 159850),
(21, 70, 'Driving License', 1581, 1),
(21, 71, 'Portable Radio', 18868, 1),
(21, 74, 'Cigars', 19897, 7),
(16, 75, 'white money', 1212, 49030),
(15, 76, 'burger', 2703, 7),
(15, 77, 'water', 1484, 9),
(16, 78, 'Portable Radio', 18868, 1),
(23, 80, 'white money', 1212, 5571968),
(10, 83, 'First Aid', 11738, 9),
(10, 85, 'burger', 2703, 19),
(10, 86, 'milk', 19569, 18),
(15, 90, 'Spray Can', 365, 1),
(15, 91, 'First Aid', 11738, 8),
(15, 92, 'M4', 356, 1),
(15, 98, 'Magazine', 2039, 9),
(26, 99, 'white money', 1212, 159796),
(26, 100, 'Pachila Seeds', 2328, 35),
(26, 101, 'Ephedrine', 19897, 5),
(28, 102, 'white money', 1212, 155000),
(28, 103, 'Portable Radio', 18868, 1),
(22, 104, 'white money', 1212, 160000),
(22, 105, 'Portable Radio', 18868, 1),
(16, 107, 'M4', 356, 1),
(16, 110, 'Magazine', 2039, 2),
(16, 112, 'Crack', 2891, 49),
(9, 114, 'Repair Kit', 920, 1),
(10, 117, 'Magazine', 2039, 2),
(8, 121, 'Repair Kit', 920, 3),
(29, 122, 'white money', 1212, 81000),
(15, 123, 'NiteStick', 334, 1),
(9, 124, 'Driving License', 1581, 1),
(10, 125, 'Repair Kit', 920, 1),
(30, 126, 'white money', 1212, 169220),
(2, 128, 'Spray Can', 365, 1),
(2, 129, 'PainKillers', 1241, 1),
(9, 130, 'Spray Can', 365, 1),
(4, 131, 'Repair Kit', 920, 2),
(1, 133, 'Pachila', 1578, 14),
(1, 134, 'Spray Can', 365, 24),
(9, 141, 'burger', 2703, 8),
(9, 142, 'milk', 19569, 13),
(21, 145, 'Camera', 367, 1),
(31, 146, 'white money', 1212, 65000),
(33, 147, 'white money', 1212, 6900),
(33, 148, 'Portable Radio', 18868, 1),
(33, 149, 'Music Player', 2103, 1),
(23, 150, 'First Aid', 11738, 3),
(23, 151, 'PainKillers', 1241, 15),
(6, 153, 'Driving License', 1581, 1),
(23, 156, 'Driving License', 1581, 1),
(33, 158, 'Driving License', 1581, 1),
(35, 159, 'white money', 1212, 132200),
(35, 160, 'burger', 2703, 10),
(35, 161, 'Portable Radio', 18868, 1),
(35, 162, 'Cigars', 19897, 10),
(35, 163, 'Music Player', 2103, 1),
(35, 164, 'Camera', 367, 1),
(21, 167, 'NiteStick', 334, 2),
(12, 171, 'First Aid', 11738, 32),
(8, 173, 'white money', 1212, 12499),
(8, 175, 'rope', 19469, 1),
(18, 178, 'First Aid', 11738, 2),
(2, 181, 'Black Money', 1550, 6000),
(18, 183, 'Driving License', 1581, 1),
(36, 184, 'white money', 1212, 141700),
(36, 185, 'baking soda', 19573, 1),
(36, 186, 'Mask', 11704, 1),
(36, 187, 'Portable Radio', 18868, 1),
(36, 188, 'Cigars', 19897, 9),
(2, 202, 'Driving License', 1581, 1),
(21, 211, 'Repair Kit', 920, 4),
(37, 216, 'white money', 1212, 40350),
(37, 217, 'Camera', 367, 1),
(37, 218, 'water', 1484, 20),
(37, 219, 'Driving License', 1581, 1),
(38, 227, 'white money', 1212, 85000),
(37, 228, 'Repair Kit', 920, 1),
(38, 231, 'M4', 356, 1),
(38, 232, 'Magazine', 2039, 1),
(21, 239, 'Shotgun', 349, 2),
(4, 243, 'Burger', 2703, 4),
(1, 244, 'Repair Kit', 920, 7),
(4, 247, 'Water', 2958, 4),
(1, 248, 'Water', 2958, 42),
(6, 253, 'Repair Kit', 920, 3),
(21, 254, 'white money', 1212, 2515),
(21, 255, 'milk', 19569, 6),
(21, 256, 'water', 1484, 10),
(2, 257, 'Fuel Can', 1650, 16),
(1, 259, 'Portable Radio', 18868, 1),
(5, 260, 'white money', 1212, 140500),
(25, 261, 'white money', 1212, 140470),
(25, 262, 'Portable Radio', 18868, 1),
(25, 263, 'Cigars', 19897, 10),
(5, 264, 'Portable Radio', 18868, 1),
(5, 265, 'Music Player', 2103, 1),
(5, 266, 'Camera', 367, 1),
(5, 267, 'Cigars', 19897, 9),
(42, 268, 'white money', 1212, 169950),
(43, 269, 'white money', 1212, 80890),
(43, 270, 'Cigars', 19897, 10),
(43, 271, 'Portable Radio', 18868, 1),
(43, 272, 'Driving License', 1581, 1),
(43, 274, 'Shotgun', 349, 1),
(43, 275, 'PainKillers', 1241, 2),
(44, 277, 'white money', 1212, 160000),
(39, 281, 'white money', 1212, 5339),
(7, 283, 'First Aid', 11738, 9),
(39, 287, 'Portable Radio', 18868, 1),
(43, 288, 'Fuel Can', 1650, 3),
(46, 289, 'white money', 1212, 53138),
(2, 290, 'burger', 2703, 1),
(46, 291, 'Driving License', 1581, 1),
(46, 292, 'First Aid', 11738, 4),
(46, 293, 'Bandage', 11747, 5),
(46, 294, 'water', 1484, 20),
(46, 295, 'burger', 2703, 20),
(48, 296, 'white money', 1212, 29685),
(1, 298, 'Fuel Can', 1650, 2),
(15, 299, 'Repair Kit', 920, 1),
(15, 300, 'Shotgun', 349, 1),
(45, 302, 'white money', 1212, 1),
(18, 304, 'white money', 1212, 51015),
(48, 309, 'Camera', 367, 1),
(48, 310, 'Music Player', 2103, 1),
(48, 311, 'Portable Radio', 18868, 1),
(51, 312, 'white money', 1212, 66834),
(51, 313, 'burger', 2703, 8),
(51, 314, 'water', 1484, 5),
(51, 315, 'Driving License', 1581, 1),
(51, 316, 'Diamond', 1559, 1),
(53, 318, 'white money', 1212, 100000),
(6, 319, 'water', 1484, 18),
(6, 320, 'milk', 19569, 20),
(6, 321, 'M4', 356, 1),
(21, 334, 'Magazine', 2039, 3),
(21, 335, 'First Aid', 11738, 3),
(21, 337, 'rope', 19469, 1),
(21, 338, 'M4', 356, 1),
(59, 339, 'white money', 1212, 179955),
(59, 340, 'Portable Radio', 18868, 1),
(60, 341, 'white money', 1212, 42932),
(60, 342, 'Portable Radio', 18868, 1),
(60, 346, 'Driving License', 1581, 1),
(48, 347, 'rope', 19469, 2),
(1, 348, 'Music Player', 2103, 1),
(62, 350, 'white money', 1212, 165000),
(64, 351, 'white money', 1212, 170000),
(51, 352, 'Cigars', 19897, 10),
(65, 353, 'white money', 1212, 70000),
(66, 354, 'white money', 1212, 165000),
(67, 355, 'white money', 1212, 169950),
(7, 356, 'M4', 356, 1),
(7, 357, 'Magazine', 2039, 4),
(71, 358, 'white money', 1212, 54950),
(71, 359, 'Portable Radio', 18868, 1);

-- --------------------------------------------------------

--
-- Table structure for table `jobgarage`
--

CREATE TABLE `jobgarage` (
  `id` tinyint(10) NOT NULL,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_r` float DEFAULT 0,
  `pos_a` float DEFAULT 0,
  `pos_b` float DEFAULT 0,
  `pos_c` float DEFAULT 0,
  `pos_d` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jobgarage`
--

INSERT INTO `jobgarage` (`id`, `pos_x`, `pos_y`, `pos_z`, `pos_r`, `pos_a`, `pos_b`, `pos_c`, `pos_d`) VALUES
(1, 2186.8, -1986.3, 13.547, 154.137, 2192.25, -1979.64, 13.549, 325.141),
(2, 2433.36, -2113.8, 13.616, 170.222, 2448.49, -2089.55, 13.547, 236.777),
(3, 2095.9, -1796.58, 13.383, 179.389, 2096.61, -1814.22, 13.383, 180.83),
(4, 1747.69, -1858.31, 13.414, 278.476, 1758.67, -1858.12, 13.414, 267.602),
(5, 279.841, 1387.32, 10.586, 188.5, 279.459, 1371.14, 10.586, 177.375),
(6, 1592.36, -1525.8, 13.655, 312.563, 1576.07, -1531.01, 13.63, 187.378),
(12, -377.483, -1431.76, 25.727, 14.023, -377.76, -1419.96, 25.727, 11.944),
(13, 230.804, -2010.21, -0.524, 185.475, 213.763, -2028.56, -0.433, 182.739);

-- --------------------------------------------------------

--
-- Table structure for table `kills`
--

CREATE TABLE `kills` (
  `id` int(10) NOT NULL,
  `killer_uid` int(10) DEFAULT NULL,
  `target_uid` int(10) DEFAULT NULL,
  `killer` varchar(24) DEFAULT NULL,
  `target` varchar(24) DEFAULT NULL,
  `reason` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `kills`
--

INSERT INTO `kills` (`id`, `killer_uid`, `target_uid`, `killer`, `target`, `reason`, `date`) VALUES
(1, 4, 7, 'Raju_Annan', 'Ragnar_Lothbrok', 'Fists', '2023-01-17 16:15:10'),
(2, 9, 4, 'Ins_Marri', 'Raju_Annan', 'Fists', '2023-01-17 16:15:30'),
(3, 2, 7, 'Cruz_Annan', 'Ragnar_Lothbrok', 'Vehicle', '2023-01-17 17:40:26'),
(4, 8, 9, 'Devil_Dude', 'Ins_Marri', 'Fists', '2023-01-17 17:48:29'),
(5, 7, 10, 'Ragnar_Lothbrok', 'Angoor_Rawther', 'Vehicle', '2023-01-17 17:50:12'),
(6, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'Shotgun', '2023-01-17 17:56:51'),
(7, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'Shotgun', '2023-01-17 17:57:28'),
(8, 10, 9, 'Angoor_Rawther', 'Ins_Marri', 'Shotgun', '2023-01-17 18:01:55'),
(9, 7, 10, 'Ragnar_Lothbrok', 'Angoor_Rawther', 'Fists', '2023-01-17 18:03:11'),
(10, 0, 1, 'NPC_2', 'Simon_Josh', 'Splat', '2023-01-18 10:56:42'),
(11, 2, 10, 'Cruz_Annan', 'Angoor_Rawther', 'Explosion', '2023-01-18 17:28:50'),
(12, 8, 1, 'Devil_Dude', 'Simon_Josh', 'AK47', '2023-01-20 12:43:26'),
(13, 0, 1, 'Guard_0_0', 'Simon_Josh', 'Colt 45', '2023-01-21 16:41:12'),
(14, 0, 9, 'Guard_0_0', 'Ins_Marri', 'Colt 45', '2023-01-21 16:42:39'),
(15, 8, 3, 'Devil_Dude', 'Dark_Devil', 'Minigun', '2023-01-21 17:20:50'),
(16, 0, 7, 'Guard_3_0', 'Ragnar_Lothbrok', 'Desert Eagle', '2023-01-21 17:45:40'),
(17, 7, 8, 'Ragnar_Lothbrok', 'Devil_Dude', 'Vehicle', '2023-01-21 17:54:17'),
(18, 4, 10, 'Raju_Annan', 'Angoor_Rawther', 'Explosion', '2023-01-22 11:13:50'),
(19, 4, 10, 'Raju_Annan', 'Angoor_Rawther', 'Explosion', '2023-01-22 11:14:11'),
(20, 10, 4, 'Angoor_Rawther', 'Raju_Annan', 'Fists', '2023-01-22 11:14:31'),
(21, 10, 4, 'MAZHAVIL_BOT', 'Raju_Annan', 'Helicopter Blades', '2023-01-22 11:45:30'),
(22, 10, 8, 'MAZHAVIL_BOT', 'Devil_Dude', 'M4', '2023-01-22 15:49:52'),
(23, 8, 10, 'Devil_Dude', 'Angoor_Rawther', 'AK47', '2023-01-22 15:55:59'),
(24, 7, 8, 'Ragnar_Lothbrok', 'Devil_Dude', 'Vehicle', '2023-01-22 16:13:14'),
(25, 18, 8, 'Ml_Mathen', 'Devil_Dude', 'Fists', '2023-01-22 16:16:01'),
(26, 7, 18, 'Ragnar_Lothbrok', 'Ml_Mathen', 'Fists', '2023-01-22 16:18:54'),
(27, 7, 15, 'Ragnar_Lothbrok', 'Tarson_Antony', 'M4', '2023-01-22 16:34:04'),
(28, 7, 2, 'Ragnar_Lothbrok', 'Cruz_Annan', 'Silenced Pistol', '2023-01-22 17:18:07'),
(29, 0, 2, 'Guard_4_0', 'Cruz_Annan', 'Desert Eagle', '2023-01-22 17:23:28'),
(30, 0, 10, 'Guard_4_0', 'Angoor_Rawther', 'Desert Eagle', '2023-01-22 17:24:01'),
(31, 0, 2, 'Guard_4_0', 'Cruz_Annan', 'Desert Eagle', '2023-01-22 17:25:20'),
(32, 0, 10, 'Guard_4_0', 'Angoor_Rawther', 'Desert Eagle', '2023-01-22 17:25:22'),
(33, 0, 10, 'Guard_4_0', 'Angoor_Rawther', 'Desert Eagle', '2023-01-22 17:25:31'),
(34, 3, 2, 'Dark_Devil', 'Cruz_Annan', 'Splat', '2023-01-23 06:08:03'),
(35, 2, 10, 'Cruz_Annan', 'Angoor_Rawther', 'Splat', '2023-01-23 10:54:52'),
(36, 10, 15, 'Angoor_Rawther', 'Tarson_Antony', 'M4', '2023-01-23 15:57:03'),
(37, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-23 16:44:26'),
(38, 8, 10, 'Devil_Dude', 'Angoor_Rawther', 'AK47', '2023-01-23 17:05:02'),
(39, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-23 17:05:16'),
(40, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-23 17:24:30'),
(41, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-23 17:24:43'),
(42, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-23 17:25:03'),
(43, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-23 17:27:49'),
(44, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-23 17:28:16'),
(45, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-23 17:28:52'),
(46, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-23 17:29:20'),
(47, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-23 17:29:51'),
(48, 0, 1, 'RJRYT', 'Simon_Josh', 'Colt 45', '2023-01-24 08:29:39'),
(49, 0, 4, 'alph_il', 'Raju_Annan', 'Desert Eagle', '2023-01-24 12:16:40'),
(50, 0, 8, 'alph_il', 'Devil_Dude', 'Desert Eagle', '2023-01-24 12:18:21'),
(51, 8, 10, 'Devil_Dude', 'Angoor_Rawther', 'M4', '2023-01-24 12:23:19'),
(52, 1, 10, 'Simon_Josh', 'Angoor_Rawther', 'M4', '2023-01-24 12:28:12'),
(53, 8, 10, 'Devil_Dude', 'Angoor_Rawther', 'M4', '2023-01-24 12:30:19'),
(54, 8, 10, 'Devil_Dude', 'Angoor_Rawther', 'M4', '2023-01-24 12:30:54'),
(55, 8, 1, 'Devil_Dude', 'Simon_Josh', 'Fists', '2023-01-24 12:33:32'),
(56, 1, 8, 'Simon_Josh', 'Devil_Dude', 'M4', '2023-01-24 12:33:57'),
(57, 12, 10, 'Starlord_Ak', 'MAZHAVIL_BOT', 'M4', '2023-01-24 12:43:09'),
(58, 4, 8, 'Raju_Annan', 'Devil_Dude', 'Fists', '2023-01-24 12:43:57'),
(59, 8, 4, 'Devil_Dude', 'Raju_Annan', 'Fists', '2023-01-24 12:47:08'),
(60, 10, 8, 'Angoor_Rawther', 'Devil_Dude', 'M4', '2023-01-24 15:27:06'),
(61, 23, 8, 'Black_Venom', 'Devil_Dude', 'Fists', '2023-01-26 06:41:12'),
(62, 8, 2, 'Devil_Dude', 'Cruz_Annan', 'Knife', '2023-01-26 16:42:49'),
(63, 10, 8, 'MAZHAVIL_BOT', 'Devil_Dude', 'Fists', '2023-01-26 17:16:04'),
(64, 10, 38, 'Angoor_Rawther', 'Jonathan_Luker', 'M4', '2023-01-29 05:52:59'),
(65, 38, 10, 'Jonathan_Luker', 'Angoor_Rawther', 'M4', '2023-01-29 05:56:42'),
(66, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'Fists', '2023-01-29 11:47:17'),
(67, 8, 12, 'Devil_Dude', 'Starlord_Ak', 'Explosion', '2023-01-31 12:22:42'),
(68, 8, 6, 'Devil_Dude', 'Professor_Dinkan', 'M4', '2023-01-31 12:33:30'),
(69, 8, 12, 'Devil_Dude', 'Starlord_Ak', 'M4', '2023-01-31 12:42:53'),
(70, 12, 8, 'Starlord_Ak', 'Devil_Dude', 'M4', '2023-01-31 12:43:02'),
(71, 12, 8, 'Starlord_Ak', 'Devil_Dude', 'M4', '2023-01-31 12:43:36'),
(72, 12, 8, 'Starlord_Ak', 'Devil_Dude', 'M4', '2023-01-31 12:45:11'),
(73, 1, 12, 'Simon_Josh', 'Starlord_Ak', 'Vehicle', '2023-02-01 11:15:06'),
(74, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'Minigun', '2023-02-01 12:24:48'),
(75, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'Minigun', '2023-02-01 12:26:00'),
(76, 2, 29, 'Cruz_Annan', 'Britto_God', 'Fists', '2023-04-06 04:09:15'),
(77, 1, 2, 'Simon_Josh', 'Cruz_Annan', 'M4', '2023-04-06 04:10:02'),
(78, 7, 10, 'Henry_Fok', 'Angoor_Rawther', 'M4', '2023-04-06 07:21:20'),
(79, 7, 10, 'Henry_Fok', 'Angoor_Rawther', 'M4', '2023-04-06 07:22:15'),
(80, 10, 7, 'Angoor_Rawther', 'Henry_Fok', 'Fists', '2023-04-06 07:29:36'),
(81, 10, 7, 'Angoor_Rawther', 'Henry_Fok', 'Fists', '2023-04-06 07:29:55'),
(82, 39, 1, 'Jerry_Op', 'Simon_Josh', 'Fists', '2023-04-20 17:31:02'),
(83, 2, 39, 'Cruz_Annan', 'Jerry_Op', 'Fists', '2023-04-20 17:33:21'),
(84, 2, 39, 'Cruz_Annan', 'Jerry_Op', 'Fists', '2023-04-30 17:46:16'),
(85, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'Fists', '2023-05-04 18:02:33'),
(86, 1, 2, 'Simon_Josh', 'Cruz_Annan', 'Fists', '2023-05-04 18:04:09');

-- --------------------------------------------------------

--
-- Table structure for table `landobjects`
--

CREATE TABLE `landobjects` (
  `id` int(10) NOT NULL,
  `landid` int(10) DEFAULT NULL,
  `modelid` smallint(5) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `price` int(10) DEFAULT NULL,
  `pos_x` float DEFAULT NULL,
  `pos_y` float DEFAULT NULL,
  `pos_z` float DEFAULT NULL,
  `rot_x` float DEFAULT NULL,
  `rot_y` float DEFAULT NULL,
  `rot_z` float DEFAULT NULL,
  `door_opened` tinyint(1) DEFAULT 0,
  `door_locked` tinyint(1) DEFAULT 0,
  `move_x` float DEFAULT 0,
  `move_y` float DEFAULT 0,
  `move_z` float DEFAULT 0,
  `move_rx` float DEFAULT 0,
  `move_ry` float DEFAULT 0,
  `move_rz` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lands`
--

CREATE TABLE `lands` (
  `id` int(10) NOT NULL,
  `ownerid` int(10) DEFAULT 0,
  `owner` varchar(24) DEFAULT 'Nobody',
  `price` int(10) DEFAULT 0,
  `min_x` float DEFAULT 0,
  `min_y` float DEFAULT 0,
  `max_x` float DEFAULT 0,
  `max_y` float DEFAULT 0,
  `height` float DEFAULT 0,
  `lx` float NOT NULL,
  `ly` float NOT NULL,
  `lz` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_admin`
--

CREATE TABLE `log_admin` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `log_admin`
--

INSERT INTO `log_admin` (`id`, `date`, `description`) VALUES
(1, '2023-01-11 22:45:02', ' (uid: 0) whitelist Simon_Josh\'s account.'),
(2, '2023-01-12 01:10:41', 'Simon_Josh (uid: 1) has made Simon_Josh (uid: 1) a gang moderator.'),
(3, '2023-01-12 01:10:49', 'Simon_Josh (uid: 1) has made Simon_Josh (uid: 1) a faction moderator.'),
(4, '2023-01-12 01:15:47', 'Simon_Josh (uid: 1) whitelist cruz_annan\'s account.'),
(5, '2023-01-12 01:39:25', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) phone to 2255'),
(6, '2023-01-12 01:39:46', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) phone to 2255'),
(7, '2023-01-12 01:41:00', ' (uid: 0) whitelist dark_devil\'s account.'),
(8, '2023-01-12 01:42:56', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) carlicense to 1'),
(9, '2023-01-14 07:50:54', ' (uid: 0) whitelist Raju_Annan\'s account.'),
(10, '2023-01-14 17:44:44', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) atm to 2255'),
(11, '2023-01-14 18:07:09', 'Cruz_Annan (uid: 2) whitelist Mr_Dinkan\'s account.'),
(12, '2023-01-16 16:08:41', ' (uid: 0) whitelist A_Gfx\'s account.'),
(13, '2023-01-16 16:15:50', 'Cruz_Annan (uid: 2) has made Cruz_Annan (uid: 2) a gang moderator.'),
(14, '2023-01-16 16:16:59', 'A_Gfx (uid: 6) has removed A_Gfx\'s (uid: 6) gang moderator status.'),
(15, '2023-01-16 16:17:03', 'A_Gfx (uid: 6) has made A_Gfx (uid: 6) a gang moderator.'),
(16, '2023-01-16 16:29:46', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) gps to 1'),
(17, '2023-01-16 16:37:11', 'A_Gfx (uid: 6) has given A_Gfx (uid: 6) their own Sultan.'),
(18, '2023-01-17 15:58:02', ' (uid: 0) whitelist Ragnar_Lothbrok\'s account.'),
(19, '2023-01-17 16:00:37', 'Ragnar_Lothbrok (uid: 7) whitelist Devil_Dude\'s account.'),
(20, '2023-01-17 16:06:21', 'Ragnar_Lothbrok (uid: 7) whitelist Ins_Marri\'s account.'),
(21, '2023-01-17 16:47:24', 'Ragnar_Lothbrok (uid: 7) has used /givemoney to give $1 to Ragnar_Lothbrok (uid: 7).'),
(22, '2023-01-17 16:55:54', 'Ragnar_Lothbrok (uid: 7) has made Ragnar_Lothbrok (uid: 7) a faction moderator.'),
(23, '2023-01-17 16:56:52', 'Ragnar_Lothbrok (uid: 7) has removed Ragnar_Lothbrok\'s (uid: 7) gang moderator status.'),
(24, '2023-01-17 16:56:56', 'Ragnar_Lothbrok (uid: 7) has made Ragnar_Lothbrok (uid: 7) a gang moderator.'),
(25, '2023-01-17 16:57:27', 'Ragnar_Lothbrok (uid: 7) has made Ragnar_Lothbrok (uid: 7) a ban appealer.'),
(26, '2023-01-17 17:23:32', 'Ins_Marri (uid: 9) whitelist Angoor_Rawther\'s account.'),
(27, '2023-01-17 17:54:58', 'Devil_Dude (uid: 8) set Angoor_Rawther\'s (uid: 10) gunlicense to 1'),
(28, '2023-01-17 17:56:03', 'Devil_Dude (uid: 8) set Angoor_Rawther\'s (uid: 10) weaponrestricted to 0'),
(29, '2023-01-17 18:07:50', 'Ins_Marri (uid: 9) whitelist Rex_Annan\'s account.'),
(30, '2023-01-18 17:14:39', 'Devil_Dude (uid: 8) set Devil_Dude\'s (uid: 8) mask to 1'),
(31, '2023-01-18 17:14:57', 'Devil_Dude (uid: 8) set Devil_Dude\'s (uid: 8) mask to 0'),
(32, '2023-01-18 17:37:15', 'Devil_Dude (uid: 8) set Devil_Dude\'s (uid: 8) gps to 1'),
(33, '2023-01-20 11:05:41', ' (uid: 0) whitelist Starlord_Ak\'s account.'),
(34, '2023-01-21 07:39:04', '(undercover) Simon_Josh (uid: 1) changed their name to phie_ington.'),
(35, '2023-01-21 07:45:17', '(undercover) Simon_Josh (uid: 1) changed their name to tephen_n.'),
(36, '2023-01-21 07:47:45', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) phone to 5050'),
(37, '2023-01-21 07:48:26', '(undercover) Simon_Josh (uid: 1) changed their name to an_son.'),
(38, '2023-01-21 08:29:12', '(undercover) Simon_Josh (uid: 1) changed their name to em_Johnson.'),
(39, '2023-01-21 08:33:02', '(undercover) Simon_Josh (uid: 1) changed their name to hony_il.'),
(40, '2023-01-21 09:07:13', ' (uid: 0) whitelist Robin_Tyson\'s account.'),
(41, '2023-01-21 09:08:59', 'Raju_Annan (uid: 4) set Robin_Tyson\'s (uid: 13) admin level to 7'),
(42, '2023-01-21 09:09:27', 'Robin_Tyson (uid: 13) has used /givemoney to give $1000000 to Robin_Tyson (uid: 13).'),
(43, '2023-01-22 10:55:30', 'Ragnar_Lothbrok (uid: 7) set Angoor_Rawther\'s (uid: 10) admin level to 7'),
(44, '2023-01-22 11:03:58', 'Cruz_Annan (uid: 2) has made Cruz_Annan (uid: 2) a faction moderator.'),
(45, '2023-01-22 13:16:40', 'Devil_Dude (uid: 8) has used /givemoney to give $5000 to Devil_Dude (uid: 8).'),
(46, '2023-01-22 14:10:07', 'Devil_Dude (uid: 8) set Devil_Dude\'s (uid: 8) gunlicense to 1'),
(47, '2023-01-22 14:14:23', 'Devil_Dude (uid: 8) has used /givemoney to give $50000 to Devil_Dude (uid: 8).'),
(48, '2023-01-22 14:40:36', ' (uid: 0) whitelist Tarson_Antony\'s account.'),
(49, '2023-01-22 14:49:56', 'Tarson_Antony (uid: 15) whitelist Pangaya_Suran\'s account.'),
(50, '2023-01-22 14:56:51', 'Tarson_Antony (uid: 15) whitelist Ml_Mathen\'s account.'),
(51, '2023-01-22 15:35:37', 'Angoor_Rawther (uid: 10) whitelist Memo_Exe\'s account.'),
(52, '2023-01-22 15:35:51', 'Ragnar_Lothbrok (uid: 7) has made Angoor_Rawther (uid: 10) a gang moderator.'),
(53, '2023-01-22 15:37:46', 'Devil_Dude (uid: 8) has used /givemoney to give $300000 to Angoor_Rawther (uid: 10).'),
(54, '2023-01-22 15:39:19', 'MAZHAVIL_BOT (uid: 10) whitelist Thu_Nder\'s account.'),
(55, '2023-01-22 15:40:52', 'Devil_Dude (uid: 8) fined MAZHAVIL_BOT (uid: 10) for $300000, reason: .'),
(56, '2023-01-22 15:44:12', 'Devil_Dude (uid: 8) has used /givemoney to give $300000 to MAZHAVIL_BOT (uid: 10).'),
(57, '2023-01-22 15:48:29', 'Devil_Dude (uid: 8) has used /givemoney to give $1000000 to MAZHAVIL_BOT (uid: 10).'),
(58, '2023-01-22 15:49:51', 'Ragnar_Lothbrok (uid: 7) set MAZHAVIL_BOT\'s (uid: 10) mask to 1'),
(59, '2023-01-22 15:49:59', 'Ragnar_Lothbrok (uid: 7) set MAZHAVIL_BOT\'s (uid: 10) mask to 0'),
(60, '2023-01-22 15:50:17', 'Ragnar_Lothbrok (uid: 7) set MAZHAVIL_BOT\'s (uid: 10) marriage to 3'),
(61, '2023-01-22 15:50:43', 'Ragnar_Lothbrok (uid: 7) set MAZHAVIL_BOT\'s (uid: 10) weaponskill to 1'),
(62, '2023-01-22 16:29:10', 'Cruz_Annan (uid: 2) fined Starlord_Ak (uid: 12) for $100000, reason: dont use cultureless woeds'),
(63, '2023-01-22 16:29:36', 'Cruz_Annan (uid: 2) fined Devil_Dude (uid: 8) for $100000, reason: dont use cultureless words'),
(64, '2023-01-23 02:38:32', ' (uid: 16) whitelist Moro_Exe\'s account.'),
(65, '2023-01-23 08:50:04', ' (uid: 0) whitelist Black_Venom\'s account.'),
(66, '2023-01-23 09:41:07', 'Starlord_Ak (uid: 12) has made Starlord_Ak (uid: 12) a faction moderator.'),
(67, '2023-01-23 16:19:34', 'Sound_Toma (uid: 0) whitelist Khalil_Ibrahim\'s account.'),
(68, '2023-01-23 16:19:34', ' (uid: 0) whitelist Khalil_Ibrahim\'s account.'),
(69, '2023-01-23 16:21:04', 'Sound_Toma (uid: 26) whitelist Bellari_Raja\'s account.'),
(70, '2023-01-23 16:21:04', ' (uid: 0) whitelist Bellari_Raja\'s account.'),
(71, '2023-01-23 16:21:24', 'Sound_Toma (uid: 26) whitelist Babz_Abraham\'s account.'),
(72, '2023-01-23 16:21:24', ' (uid: 0) whitelist Babz_Abraham\'s account.'),
(73, '2023-01-23 16:21:53', ' (uid: 0) whitelist Sound_Toma\'s account.'),
(74, '2023-01-23 16:21:53', 'Sound_Toma (uid: 26) whitelist Sound_Toma\'s account.'),
(75, '2023-01-23 17:34:29', ' (uid: 10) whitelist Ag_Binshad\'s account.'),
(76, '2023-01-23 17:34:29', 'Cruz_Annan (uid: 2) whitelist Ag_Binshad\'s account.'),
(77, '2023-01-24 04:59:12', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) hours to 1'),
(78, '2023-01-24 04:59:23', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) hours to 3'),
(79, '2023-01-24 05:27:47', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) hours to 1'),
(80, '2023-01-24 05:27:51', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) hours to 3'),
(81, '2023-01-24 05:27:56', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) hours to 2'),
(82, '2023-01-24 05:28:01', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) hours to 1'),
(83, '2023-01-24 06:15:16', 'Simon_Josh (uid: 1) has used /givemoney to give $67899 to Simon_Josh (uid: 1).'),
(84, '2023-01-24 11:04:39', 'Ragnar_Lothbrok (uid: 7) has given Ragnar_Lothbrok (uid: 7) their own SFPD Car.'),
(85, '2023-01-24 11:07:34', 'Ragnar_Lothbrok (uid: 7) has given Ragnar_Lothbrok (uid: 7) their own Police Maverick.'),
(86, '2023-01-24 11:08:26', 'Ragnar_Lothbrok (uid: 7) has given Ragnar_Lothbrok (uid: 7) their own Police Rancher.'),
(87, '2023-01-24 11:12:40', 'Ragnar_Lothbrok (uid: 7) has given Ragnar_Lothbrok (uid: 7) their own Police Rancher.'),
(88, '2023-01-24 11:13:00', 'Ragnar_Lothbrok (uid: 7) has given Ragnar_Lothbrok (uid: 7) their own Police Rancher.'),
(89, '2023-01-24 11:14:41', 'Ragnar_Lothbrok (uid: 7) has given Ragnar_Lothbrok (uid: 7) their own LSPD Car.'),
(90, '2023-01-24 11:15:40', 'Ragnar_Lothbrok (uid: 7) has given Ragnar_Lothbrok (uid: 7) their own SFPD Car.'),
(91, '2023-01-24 12:57:19', 'Devil_Dude (uid: 8) has made Ins_Marri (uid: 9) a gang moderator.'),
(92, '2023-01-24 13:03:05', 'Devil_Dude (uid: 8) set Ins_Marri\'s (uid: 9) admin level to 1'),
(93, '2023-01-24 13:07:16', 'Devil_Dude (uid: 8) has used /givemoney to give $5000 to Devil_Dude (uid: 8).'),
(94, '2023-01-24 13:12:22', 'Devil_Dude (uid: 8) has removed Ins_Marri\'s (uid: 9) gang moderator status.'),
(95, '2023-01-24 13:12:42', 'Devil_Dude (uid: 8) has made Ins_Marri (uid: 9) a faction moderator.'),
(96, '2023-01-24 13:26:43', 'Devil_Dude (uid: 8) has made Devil_Dude (uid: 8) a faction moderator.'),
(97, '2023-01-24 13:44:04', 'Angoor_Rawther (uid: 10) has given Angoor_Rawther (uid: 10) their own Sultan.'),
(98, '2023-01-24 13:46:40', 'Angoor_Rawther (uid: 10) has given Angoor_Rawther (uid: 10) their own Police Maverick.'),
(99, '2023-01-24 14:57:58', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 3'),
(100, '2023-01-24 14:58:02', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 4'),
(101, '2023-01-24 14:58:05', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 5'),
(102, '2023-01-24 14:58:07', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 6'),
(103, '2023-01-24 14:58:10', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 7'),
(104, '2023-01-24 14:58:13', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 8'),
(105, '2023-01-24 14:58:17', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 9'),
(106, '2023-01-24 14:58:20', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 10'),
(107, '2023-01-24 14:58:23', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 11'),
(108, '2023-01-24 15:08:24', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) gps to 1'),
(109, '2023-01-24 15:18:02', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(110, '2023-01-24 15:18:05', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 2'),
(111, '2023-01-24 15:18:07', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 0'),
(112, '2023-01-24 15:50:54', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 0'),
(113, '2023-01-24 15:50:56', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(114, '2023-01-24 16:06:19', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 0'),
(115, '2023-01-24 16:08:34', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 11'),
(116, '2023-01-24 16:10:17', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 0'),
(117, '2023-01-24 16:10:24', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(118, '2023-01-24 16:10:28', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 2'),
(119, '2023-01-24 16:16:31', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 3'),
(120, '2023-01-24 16:16:35', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 4'),
(121, '2023-01-24 16:16:38', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 5'),
(122, '2023-01-24 16:16:41', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 6'),
(123, '2023-01-24 16:22:47', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 7'),
(124, '2023-01-24 16:22:51', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 8'),
(125, '2023-01-24 16:22:55', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 9'),
(126, '2023-01-24 16:22:58', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 10'),
(127, '2023-01-24 16:31:20', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 11'),
(128, '2023-01-24 16:31:22', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 12'),
(129, '2023-01-24 16:31:25', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 13'),
(130, '2023-01-24 16:31:28', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 14'),
(131, '2023-01-24 16:31:33', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 15'),
(132, '2023-01-24 16:42:19', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 15'),
(133, '2023-01-25 08:59:18', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 15'),
(134, '2023-01-25 11:20:01', 'Starlord_Ak (uid: 12) has given Starlord_Ak (uid: 12) their own Police Rancher.'),
(135, '2023-01-25 11:29:40', 'Starlord_Ak (uid: 12) has given Tarson_Antony (uid: 15) their own LSPD Car.'),
(136, '2023-01-25 11:42:32', 'Simon_Josh (uid: 1) has used /givemoney to give $467899 to Simon_Josh (uid: 1).'),
(137, '2023-01-25 11:42:43', 'Simon_Josh (uid: 1) has used /givemoney to give $467899 to Simon_Josh (uid: 1).'),
(138, '2023-01-25 11:43:09', 'Simon_Josh (uid: 1) has used /givemoney to give $467899 to Simon_Josh (uid: 1).'),
(139, '2023-01-25 11:43:25', 'Simon_Josh (uid: 1) has used /givemoney to give $467899 to Simon_Josh (uid: 1).'),
(140, '2023-01-25 11:44:04', 'Simon_Josh (uid: 1) has used /givemoney to give $4678990 to Simon_Josh (uid: 1).'),
(141, '2023-01-25 12:13:59', 'Starlord_Ak (uid: 12) set Starlord_Ak\'s (uid: 12) helper level to 3'),
(142, '2023-01-25 13:30:45', 'A_Gfx (uid: 6) set A_Gfx\'s (uid: 6) helper level to 0'),
(143, '2023-01-25 13:31:08', 'A_Gfx (uid: 6) has removed A_Gfx\'s (uid: 6) faction moderator status.'),
(144, '2023-01-25 13:31:17', 'Ragnar_Lothbrok (uid: 7) set Ragnar_Lothbrok\'s (uid: 7) admin level to 7'),
(145, '2023-01-25 13:31:18', 'A_Gfx (uid: 6) has removed A_Gfx\'s (uid: 6) gang moderator status.'),
(146, '2023-01-25 13:32:16', 'Ragnar_Lothbrok (uid: 7) has made Ragnar_Lothbrok (uid: 7) a gang moderator.'),
(147, '2023-01-25 13:32:39', 'Ragnar_Lothbrok (uid: 7) has removed Ragnar_Lothbrok\'s (uid: 7) gang moderator status.'),
(148, '2023-01-26 03:50:34', 'A_Gfx (uid: 6) set A_Gfx\'s (uid: 6) level to 10'),
(149, '2023-01-26 05:55:16', 'Starlord_Ak (uid: 12) has given Tarson_Antony (uid: 15) their own LSPD Car.'),
(150, '2023-01-26 05:59:06', 'A_Gfx (uid: 6) has made A_Gfx (uid: 6) a faction moderator.'),
(151, '2023-01-26 06:05:35', 'Devil_Dude (uid: 8) has removed A_Gfx\'s (uid: 6) faction moderator status.'),
(152, '2023-01-26 06:08:50', 'A_Gfx (uid: 6) changed A_Gfx\'s (uid: 6) name to Professor_Dinkan.'),
(153, '2023-01-26 06:11:15', 'Professor_Dinkan (uid: 6) has given Professor_Dinkan (uid: 6) their own Buffalo.'),
(154, '2023-01-26 06:21:28', 'Professor_Dinkan (uid: 6) set Professor_Dinkan\'s (uid: 6) level to 1'),
(155, '2023-01-26 06:31:28', 'Starlord_Ak (uid: 12) has given Black_Venom (uid: 23) their own Bullet.'),
(156, '2023-01-26 06:47:31', 'Devil_Dude (uid: 8) has used /givemoney to give $5000 to Devil_Dude (uid: 8).'),
(157, '2023-01-26 07:21:46', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 4'),
(158, '2023-01-26 07:21:48', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 2'),
(159, '2023-01-26 07:21:54', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(160, '2023-01-26 07:40:26', 'Starlord_Ak (uid: 12) has used /givemoney to give $10000 to Starlord_Ak (uid: 12).'),
(161, '2023-01-26 07:41:43', 'Starlord_Ak (uid: 12) fined Starlord_Ak (uid: 12) for $5000, reason: ,'),
(162, '2023-01-26 08:46:04', 'Simon_Josh (uid: 1) has offline set professor_dinkan\'s admin level to 7.'),
(163, '2023-01-26 08:50:41', 'Starlord_Ak (uid: 12) has used /givemoney to give $10000 to Starlord_Ak (uid: 12).'),
(164, '2023-01-26 13:56:46', 'Starlord_Ak (uid: 12) has given Daniel_Alexander (uid: 21) their own LSPD Car.'),
(165, '2023-01-26 14:04:57', 'Professor_Dinkan (uid: 6) has given Professor_Dinkan (uid: 6) their own News Van.'),
(166, '2023-01-26 14:07:36', 'Starlord_Ak (uid: 12) has given Daniel_Alexander (uid: 21) their own HPV1000.'),
(167, '2023-01-26 14:07:47', 'Starlord_Ak (uid: 12) has given Tarson_Antony (uid: 15) their own HPV1000.'),
(168, '2023-01-26 14:08:53', 'Starlord_Ak (uid: 12) has given Starlord_Ak (uid: 12) their own HPV1000.'),
(169, '2023-01-26 14:09:03', 'Professor_Dinkan (uid: 6) has given Professor_Dinkan (uid: 6) their own News Van.'),
(170, '2023-01-26 14:09:56', 'Professor_Dinkan (uid: 6) has given Professor_Dinkan (uid: 6) their own News Chopper.'),
(171, '2023-01-26 15:29:02', 'Starlord_Ak (uid: 12) has given Angoor_Rawther (uid: 10) their own Police Rancher.'),
(172, '2023-01-26 15:29:07', 'Angoor_Rawther (uid: 10) has given Angoor_Rawther (uid: 10) their own Savanna.'),
(173, '2023-01-26 15:29:29', 'Starlord_Ak (uid: 12) has given Angoor_Rawther (uid: 10) their own HPV1000.'),
(174, '2023-01-26 15:29:44', 'Starlord_Ak (uid: 12) has given Angoor_Rawther (uid: 10) their own Police Maverick.'),
(175, '2023-01-26 15:50:42', 'Devil_Dude (uid: 8) has used /givemoney to give $5000 to Devil_Dude (uid: 8).'),
(176, '2023-01-26 15:52:16', 'Devil_Dude (uid: 8) has used /givemoney to give $9999 to Devil_Dude (uid: 8).'),
(177, '2023-01-26 16:37:50', 'Devil_Dude (uid: 8) set Professor_Dinkan\'s (uid: 6) admin level to 6'),
(178, '2023-01-26 17:11:49', 'Simon_Josh (uid: 1) has used /givemoney to give $2000 to Simon_Josh (uid: 1).'),
(179, '2023-01-26 17:52:08', 'Cruz_Annan (uid: 2) has used /givemoney to give $10000 to Simon_Josh (uid: 1).'),
(180, '2023-01-27 10:12:55', 'Cruz_Annan (uid: 2) has used /givemoney to give $6000 to Daniel_Alexander (uid: 21).'),
(181, '2023-01-27 17:03:25', 'Simon_Josh (uid: 1) has used /givemoney to give $67899 to Starlord_Ak (uid: 12).'),
(182, '2023-01-27 17:03:32', 'Simon_Josh (uid: 1) has used /givemoney to give $67899 to Simon_Josh (uid: 1).'),
(183, '2023-01-27 17:03:39', 'Simon_Josh (uid: 1) has used /givemoney to give $-7990988 to Starlord_Ak (uid: 12).'),
(184, '2023-01-27 17:07:54', 'Starlord_Ak (uid: 12) set Starlord_Ak\'s (uid: 12) bank to 0'),
(185, '2023-01-27 17:08:28', 'Starlord_Ak (uid: 12) set Starlord_Ak\'s (uid: 12) bank to 927618'),
(186, '2023-01-29 08:28:59', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) atm to 5050'),
(187, '2023-01-29 08:38:18', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own FCR-900.'),
(188, '2023-01-29 08:38:42', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own FCR-900.'),
(189, '2023-01-30 14:54:24', 'Starlord_Ak (uid: 12) has used /givemoney to give $10000 to Starlord_Ak (uid: 12).'),
(190, '2023-01-31 03:56:31', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own Sunrise.'),
(191, '2023-01-31 05:30:26', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own Sunrise.'),
(192, '2023-01-31 07:39:31', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 11'),
(193, '2023-01-31 07:39:35', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 10'),
(194, '2023-01-31 07:39:50', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 12'),
(195, '2023-01-31 10:37:57', 'Simon_Josh (uid: 1) has given Raju_Annan (uid: 4) their own Sunrise.'),
(196, '2023-01-31 10:56:48', 'Simon_Josh (uid: 1) has used /givemoney to give $700000 to Simon_Josh (uid: 1).'),
(197, '2023-01-31 11:03:18', 'Cruz_Annan (uid: 2) has given Cruz_Annan (uid: 2) their own Sultan.'),
(198, '2023-01-31 11:16:16', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) hunger to 5'),
(199, '2023-01-31 11:16:25', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) thirst to 5'),
(200, '2023-01-31 12:48:07', 'Devil_Dude (uid: 8) set Devil_Dude\'s (uid: 8) level to 2'),
(201, '2023-01-31 12:48:50', 'Starlord_Ak (uid: 12) set Starlord_Ak\'s (uid: 12) cash to 300'),
(202, '2023-01-31 12:49:02', 'Devil_Dude (uid: 8) has used /givemoney to give $100000 to Devil_Dude (uid: 8).'),
(203, '2023-01-31 14:24:26', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 0'),
(204, '2023-01-31 14:24:28', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(205, '2023-01-31 14:24:31', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 2'),
(206, '2023-01-31 14:24:33', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 3'),
(207, '2023-01-31 14:24:35', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 4'),
(208, '2023-01-31 14:24:38', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 5'),
(209, '2023-01-31 14:29:21', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 11'),
(210, '2023-02-01 10:48:40', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 5'),
(211, '2023-02-01 10:48:43', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 6'),
(212, '2023-02-01 10:48:45', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 7'),
(213, '2023-02-01 10:48:48', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 8'),
(214, '2023-02-01 10:48:50', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 9'),
(215, '2023-02-01 10:48:52', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 10'),
(216, '2023-02-01 10:48:54', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 11'),
(217, '2023-02-01 10:48:56', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 12'),
(218, '2023-02-01 10:48:58', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 13'),
(219, '2023-04-06 03:49:31', 'Cruz_Annan (uid: 2) has made Maari_Ins (uid: 43) a faction moderator.'),
(220, '2023-04-06 04:10:52', 'Simon_Josh (uid: 1) has made Maari_Ins (uid: 43) a faction moderator.'),
(221, '2023-04-06 05:03:16', 'Ragnar_Lothbrok (uid: 7) accepted Ragnar_Lothbrok\'s (uid: 7) free namechange to Henry_Fok.'),
(222, '2023-04-06 14:30:38', 'Cruz_Annan (uid: 2) accepted Tarson_Antony\'s (uid: 15) free namechange to Antony_Op.'),
(223, '2023-04-07 05:24:33', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 2'),
(224, '2023-04-07 05:24:35', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 3'),
(225, '2023-04-07 05:24:37', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(226, '2023-04-07 05:24:40', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 4'),
(227, '2023-04-07 05:24:42', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 5'),
(228, '2023-04-07 05:24:57', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(229, '2023-04-07 05:25:00', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 5'),
(230, '2023-04-07 05:31:41', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 12'),
(231, '2023-04-07 05:31:44', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 11'),
(232, '2023-04-07 05:38:00', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 14'),
(233, '2023-04-07 05:38:04', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 13'),
(234, '2023-04-07 05:38:13', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 12'),
(235, '2023-04-07 05:38:22', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 11'),
(236, '2023-04-07 05:38:27', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 10'),
(237, '2023-04-07 18:32:40', 'Black_Venom (uid: 23) has used /givemoney to give $1000000000 to Black_Venom (uid: 23).'),
(238, '2023-04-07 18:36:16', 'Black_Venom (uid: 23) has used /givemoney to give $1800000 to Black_Venom (uid: 23).'),
(239, '2023-04-07 18:37:43', 'Black_Venom (uid: 23) has used /givemoney to give $1000000 to Black_Venom (uid: 23).'),
(240, '2023-04-07 18:41:00', 'Black_Venom (uid: 23) has used /givemoney to give $10000000 to Black_Venom (uid: 23).'),
(241, '2023-04-07 18:53:36', 'Cruz_Annan (uid: 2) offline fined black_venom for $100000000, reason: money hack'),
(242, '2023-04-07 18:53:46', 'Cruz_Annan (uid: 2) offline fined black_venom for $100000000, reason: money hack'),
(243, '2023-04-07 18:53:49', 'Cruz_Annan (uid: 2) offline fined black_venom for $100000000, reason: money hack'),
(244, '2023-04-07 18:55:29', 'Cruz_Annan (uid: 2) has offline set starlord_ak\'s admin level to 0.'),
(245, '2023-04-08 09:09:30', 'Henry_Fok (uid: 7) accepted Mr_Pyari\'s (uid: 30) free namechange to Zayden_Marcus.'),
(246, '2023-04-20 17:26:34', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 14'),
(247, '2023-04-20 17:29:54', 'Cruz_Annan (uid: 2) set Jerry_Op\'s (uid: 39) admin level to 7'),
(248, '2023-04-29 16:52:02', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own FCR-900.'),
(249, '2023-04-29 16:52:11', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own NRG-500.'),
(250, '2023-04-29 16:52:25', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own Sultan.'),
(251, '2023-04-29 16:52:34', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own Mesa.'),
(252, '2023-04-29 16:52:52', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own PCJ-600.'),
(253, '2023-04-29 17:17:20', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own Patriot.'),
(254, '2023-04-29 18:09:40', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own FCR-900.'),
(255, '2023-04-29 18:28:33', 'Simon_Josh (uid: 1) has used /givemoney to give $2889999 to Simon_Josh (uid: 1).'),
(256, '2023-05-09 17:25:17', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) mp3player to 1'),
(257, '2023-05-11 16:07:53', 'Henry_Fok (uid: 7) set Henry_Fok\'s (uid: 7) weaponskill to 1000'),
(258, '2023-05-11 16:08:04', 'Henry_Fok (uid: 7) set Henry_Fok\'s (uid: 7) weaponskill to 100000'),
(259, '2023-05-14 23:31:59', 'Cruz_Annan (uid: 2) has given Keerikkadan_Jose (uid: 51) their own Euros.'),
(260, '2023-05-17 00:02:44', 'Henry_Fok (uid: 7) set Henry_Fok\'s (uid: 7) hunger to 100'),
(261, '2023-05-17 00:03:23', 'Henry_Fok (uid: 7) set Henry_Fok\'s (uid: 7) thirst to 100');

-- --------------------------------------------------------

--
-- Table structure for table `log_bans`
--

CREATE TABLE `log_bans` (
  `id` int(10) NOT NULL,
  `uid` int(10) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `log_bans`
--

INSERT INTO `log_bans` (`id`, `uid`, `date`, `description`) VALUES
(1, 1, '2023-05-15 19:45:07', 'Simon_Josh (IP: 127.0.0.1) was banned by Server, reason: Unauthorized RCON login'),
(2, 1, '2023-05-15 19:45:07', 'Simon_Josh (IP: 127.0.0.1) was banned by Server, reason: Unauthorized RCON login');

-- --------------------------------------------------------

--
-- Table structure for table `log_cheat`
--

CREATE TABLE `log_cheat` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `log_cheat`
--

INSERT INTO `log_cheat` (`id`, `date`, `description`) VALUES
(1, '2023-01-11 22:46:28', 'Simon_Josh (uid: 1) possibly teleport hacked (distance: 114.4)'),
(2, '2023-01-12 01:17:22', 'Cruz_Annan (uid: 2) possibly teleport hacked (distance: 115.3)'),
(3, '2023-01-14 08:50:38', 'Raju_Annan (uid: 4) possibly teleport hacked (distance: 118.1)'),
(4, '2023-01-16 16:09:41', 'A_Gfx (uid: 6) possibly teleport hacked (distance: 126.5)'),
(5, '2023-01-17 15:58:45', 'Ragnar_Lothbrok (uid: 7) possibly teleport hacked (distance: 119.9)'),
(6, '2023-01-17 16:01:44', 'Devil_Dude (uid: 8) possibly teleport hacked (distance: 117.9)'),
(7, '2023-01-17 16:07:13', 'Ins_Marri (uid: 9) possibly teleport hacked (distance: 113.6)'),
(8, '2023-01-17 17:24:13', 'Angoor_Rawther (uid: 10) possibly teleport hacked (distance: 116.1)'),
(9, '2023-01-17 18:08:38', 'Rex_Annan (uid: 11) possibly teleport hacked (distance: 118.1)'),
(10, '2023-01-18 17:13:44', 'Angoor_Rawther (uid: 10) possibly teleport hacked (distance: 119.0)'),
(11, '2023-01-18 17:38:55', 'VAZHA (uid: 0) possibly teleport hacked (distance: 2922.0)'),
(12, '2023-01-20 12:50:00', 'Starlord_Ak (uid: 12) possibly teleport hacked (distance: 116.3)'),
(13, '2023-01-21 04:45:18', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 1106.8)'),
(14, '2023-01-21 08:26:02', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 628.3)'),
(15, '2023-01-21 09:08:00', 'Robin_Tyson (uid: 13) possibly teleport hacked (distance: 115.5)'),
(16, '2023-01-22 15:02:05', 'Ml_Mathen (uid: 18) possibly teleport hacked (distance: 116.2)'),
(17, '2023-01-22 15:36:20', 'Memo_Exe (uid: 20) possibly teleport hacked (distance: 120.5)'),
(18, '2023-01-22 15:42:20', 'Tarson_Antony (uid: 15) possibly used airbreak.'),
(19, '2023-01-22 16:32:46', 'Tarson_Antony (uid: 15) possibly used airbreak.'),
(20, '2023-01-22 16:46:08', 'Thu_Nder (uid: 19) possibly teleport hacked (distance: 117.3)'),
(21, '2023-01-22 16:58:25', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 115.6)'),
(22, '2023-01-23 08:51:26', 'Black_Venom (uid: 23) possibly teleport hacked (distance: 120.1)'),
(23, '2023-01-23 13:09:58', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 496.1)'),
(24, '2023-01-23 17:57:19', 'Draken_Scythe (uid: 28) possibly teleport hacked (distance: 119.7)'),
(25, '2023-01-24 08:36:20', 'Daniel_Alexander (uid: 21) possibly used airbreak.'),
(26, '2023-01-24 09:01:32', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 120.2)'),
(27, '2023-01-24 13:08:58', 'Ins_Marri (uid: 9) possibly teleport hacked (distance: 1203.5)'),
(28, '2023-01-24 13:59:16', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 1756.2)'),
(29, '2023-01-24 13:59:23', 'Daniel_Alexander (uid: 0) possibly teleport hacked (distance: 580.6)'),
(30, '2023-01-24 15:03:43', 'Tarson_Antony (uid: 15) possibly teleport hacked (distance: 260.9)'),
(31, '2023-01-24 15:54:28', 'Britto_God (uid: 29) possibly teleport hacked (distance: 116.5)'),
(32, '2023-01-24 16:07:44', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 896.8)'),
(33, '2023-01-24 16:18:31', 'Tarson_Antony (uid: 15) possibly used airbreak.'),
(34, '2023-01-24 17:19:40', 'Mr_Pyari (uid: 30) possibly teleport hacked (distance: 115.4)'),
(35, '2023-01-25 05:55:01', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 2844.6)'),
(36, '2023-01-25 07:02:50', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 1676.9)'),
(37, '2023-01-25 11:31:40', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 1429.8)'),
(38, '2023-01-25 12:04:53', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 885.6)'),
(39, '2023-01-25 14:16:19', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 683.1)'),
(40, '2023-01-25 14:39:48', 'Tarson_Antony (uid: 15) possibly teleport hacked (distance: 119.7)'),
(41, '2023-01-26 04:49:08', 'Highrange_Vasco (uid: 31) possibly teleport hacked (distance: 114.8)'),
(42, '2023-01-26 05:48:50', 'Eren_Yeager (uid: 0) possibly teleport hacked (distance: 644.4)'),
(43, '2023-01-26 05:59:03', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 1112.1)'),
(44, '2023-01-26 06:37:26', 'Eren_Yeager (uid: 0) possibly teleport hacked (distance: 981.4)'),
(45, '2023-01-26 08:19:46', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 735.1)'),
(46, '2023-01-26 08:39:08', 'Lsd_Saleo (uid: 35) possibly teleport hacked (distance: 120.9)'),
(47, '2023-01-26 08:46:36', 'Eren_Yeager (uid: 0) possibly teleport hacked (distance: 998.3)'),
(48, '2023-01-26 14:53:07', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 116.4)'),
(49, '2023-01-26 15:03:49', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 115.7)'),
(50, '2023-01-26 16:35:06', 'Devil_Dude (uid: 0) possibly teleport hacked (distance: 3058.4)'),
(51, '2023-01-27 06:19:30', 'Blacks_Mon (uid: 36) possibly teleport hacked (distance: 122.8)'),
(52, '2023-01-27 11:11:15', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 118.2)'),
(53, '2023-01-27 11:28:46', 'Tarson_Antony (uid: 15) possibly teleport hacked (distance: 229.2)'),
(54, '2023-01-28 08:06:42', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 3189.9)'),
(55, '2023-01-28 16:21:23', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 448.6)'),
(56, '2023-01-28 16:43:48', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 3333.7)'),
(57, '2023-01-28 17:24:18', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 383.3 km/h'),
(58, '2023-01-28 17:24:19', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 565.7 km/h'),
(59, '2023-01-28 17:24:20', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 746.1 km/h'),
(60, '2023-01-28 17:24:21', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 897.5 km/h'),
(61, '2023-01-28 17:24:22', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 812.1 km/h'),
(62, '2023-01-28 17:24:23', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 500.7 km/h'),
(63, '2023-01-28 17:24:37', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 425.8 km/h'),
(64, '2023-01-28 17:24:38', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 426.0 km/h'),
(65, '2023-01-28 17:24:39', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 426.0 km/h'),
(66, '2023-01-28 17:24:40', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 426.0 km/h'),
(67, '2023-01-28 17:24:41', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 426.0 km/h'),
(68, '2023-01-28 17:24:42', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 426.0 km/h'),
(69, '2023-01-28 17:24:43', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 426.0 km/h'),
(70, '2023-01-28 17:24:44', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 470.9 km/h'),
(71, '2023-01-28 17:24:45', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 648.6 km/h'),
(72, '2023-01-28 17:24:46', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 838.1 km/h'),
(73, '2023-01-28 17:24:47', 'Daniel_Alexander (uid: 21) possibly speedhacked, speed: 528.5 km/h'),
(74, '2023-01-29 04:44:30', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 888.9)'),
(75, '2023-01-29 08:27:10', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 734.0)'),
(76, '2023-01-29 09:06:22', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 585.3)'),
(77, '2023-01-30 09:22:48', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 148.3)'),
(78, '2023-01-30 09:24:59', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 2563.9)'),
(79, '2023-01-30 09:25:55', 'Daniel_Alexander (uid: 21) possibly used airbreak.'),
(80, '2023-01-30 13:28:05', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 755.3)'),
(81, '2023-01-30 13:31:44', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 1021.5)'),
(82, '2023-01-31 10:51:37', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 932.5)'),
(83, '2023-01-31 13:39:54', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 113.0)'),
(84, '2023-02-01 08:57:41', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 518.0)'),
(85, '2023-02-01 12:42:08', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 1624.0)'),
(86, '2023-02-01 13:27:00', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 1670.0)'),
(87, '2023-04-06 03:32:38', 'Mr_Dinkan (uid: 5) possibly teleport hacked (distance: 118.8)'),
(88, '2023-04-06 03:37:52', 'Babz_Abraham (uid: 25) possibly teleport hacked (distance: 114.5)'),
(89, '2023-04-06 03:48:50', 'Malak_Steve (uid: 42) possibly teleport hacked (distance: 117.0)'),
(90, '2023-04-06 04:28:43', 'Ml_Mathen (uid: 18) possibly teleport hacked (distance: 243.5)'),
(91, '2023-04-06 05:34:30', 'Jerry_Op (uid: 39) possibly teleport hacked (distance: 117.4)'),
(92, '2023-04-06 10:42:46', 'Jerry_Op (uid: 39) possibly teleport hacked (distance: 113.1)'),
(93, '2023-04-06 10:45:15', 'Maari_Ins (uid: 43) possibly teleport hacked (distance: 467.0)'),
(94, '2023-04-06 10:54:27', 'Jerry_Op (uid: 39) possibly teleport hacked (distance: 116.2)'),
(95, '2023-04-06 11:33:03', 'Pothan_Vaava (uid: 46) possibly teleport hacked (distance: 119.3)'),
(96, '2023-04-06 18:40:14', 'Antony_Op (uid: 15) possibly used airbreak.'),
(97, '2023-04-06 18:40:17', 'Antony_Op (uid: 15) possibly used airbreak.'),
(98, '2023-04-07 00:45:36', 'Chekuthan_Lazar (uid: 48) possibly teleport hacked (distance: 117.4)'),
(99, '2023-04-07 08:43:44', 'Antony_Op (uid: 15) possibly used airbreak.'),
(100, '2023-04-07 16:40:04', 'John_Christopher (uid: 45) possibly teleport hacked (distance: 113.5)'),
(101, '2023-04-26 17:39:36', 'Keerikkadan_Jose (uid: 51) possibly teleport hacked (distance: 114.2)'),
(102, '2023-04-27 18:13:22', 'keerikkadan_Jose (uid: 0) possibly teleport hacked (distance: 481.3)'),
(103, '2023-04-27 18:17:59', 'keerikkadan_Jose (uid: 0) possibly teleport hacked (distance: 809.4)'),
(104, '2023-04-28 10:20:28', 'keerikkadan_Jose (uid: 0) possibly teleport hacked (distance: 2979.4)'),
(105, '2023-05-02 16:56:21', 'Mishal_Rahman (uid: 53) possibly teleport hacked (distance: 115.7)'),
(106, '2023-05-04 22:41:50', 'Jerry_Op (uid: 0) possibly teleport hacked (distance: 1092.8)'),
(107, '2023-05-04 22:48:15', 'Jerry_Op (uid: 0) possibly teleport hacked (distance: 3505.3)'),
(108, '2023-05-07 18:41:54', 'Sarak_Annan (uid: 60) possibly teleport hacked (distance: 124.6)'),
(109, '2023-05-11 16:34:26', 'Daniel_Alexander (uid: 21) possibly teleport hacked (distance: 114.7)'),
(110, '2023-05-12 14:23:43', 'Vicky_Kgm (uid: 62) possibly teleport hacked (distance: 112.0)'),
(111, '2023-05-12 23:07:53', 'Theja_Bhai (uid: 64) possibly teleport hacked (distance: 117.0)'),
(112, '2023-05-14 23:32:10', 'Black_Venom (uid: 65) possibly teleport hacked (distance: 118.2)'),
(113, '2023-05-16 10:33:35', 'Sm_Toman (uid: 67) possibly teleport hacked (distance: 119.4)'),
(114, '2023-05-17 02:34:50', 'God_Madx (uid: 71) possibly teleport hacked (distance: 114.2)');

-- --------------------------------------------------------

--
-- Table structure for table `log_contracts`
--

CREATE TABLE `log_contracts` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_faction`
--

CREATE TABLE `log_faction` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `log_faction`
--

INSERT INTO `log_faction` (`id`, `date`, `description`) VALUES
(1, '2023-01-22 16:58:01', 'Angoor_Rawther (uid: 10) has set Ragnar_Lothbrok\'s (uid: 7) rank in NCRP POLICE DEPARTMENT (id: 1) to ADGP (4).'),
(2, '2023-01-23 14:53:57', 'Starlord_Ak (uid: 12) has invited Tarson_Antony (uid: 15) to NCRP POLICE DEPARTMENT (id: 1).'),
(3, '2023-01-24 13:34:33', 'MAZHAVIL_BOT (uid: 10) has taken Devil_Dude\'s (uid: 8) weapons.'),
(4, '2023-01-24 13:35:51', 'MAZHAVIL_BOT (uid: 10) has taken Devil_Dude\'s (uid: 8) weapons.'),
(5, '2023-01-24 13:36:12', 'MAZHAVIL_BOT (uid: 10) has taken MAZHAVIL_BOT\'s (uid: 10) weapons.'),
(6, '2023-01-24 16:55:38', 'Angoor_Rawther (uid: 10) has set Tarson_Antony\'s (uid: 15) rank in NCRP POLICE DEPARTMENT (id: 1) to CONSTABLE (2).'),
(7, '2023-01-26 13:48:35', 'Starlord_Ak (uid: 12) has invited Daniel_Alexander (uid: 21) to NCRP POLICE DEPARTMENT (id: 1).'),
(8, '2023-01-26 13:54:42', 'Professor_Dinkan (uid: 6) has set Professor_Dinkan\'s (uid: 6) rank in NCRP NEWS (id: 3) to Unspecified (5).'),
(9, '2023-01-26 14:00:58', 'Starlord_Ak (uid: 12) has set Daniel_Alexander\'s (uid: 21) rank in NCRP POLICE DEPARTMENT (id: 1) to CONSTABLE (1).'),
(10, '2023-01-26 15:01:41', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from NCRP MECHANIC SERVICE (id: 4) as rank Chief Mechanic (5).'),
(11, '2023-01-26 15:04:03', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP MEDICAL DEPARTMENT (id: 2) as rank Unspecified (5).'),
(12, '2023-01-26 15:56:18', 'Professor_Dinkan (uid: 6) has started a live interview with Devil_Dude (uid: 8)'),
(13, '2023-01-31 07:44:22', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP MECHANIC SERVICE (id: 4) as rank Chief Mechanic (5).'),
(14, '2023-01-31 10:22:19', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(15, '2023-01-31 14:24:10', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP MECHANIC SERVICE (id: 4) as rank Chief Mechanic (5).'),
(16, '2023-04-06 04:15:31', 'Maari_Ins (uid: 43) kicked Simon_Josh (uid: 1) from NCRP MECHANIC SERVICE (id: 4) as rank Chief Mechanic (5).'),
(17, '2023-04-07 05:24:17', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP MECHANIC SERVICE (id: 4) as rank Chief Mechanic (5).'),
(18, '2023-04-08 10:22:40', 'Henry_Fok (uid: 7) has charged Ml_Mathen (uid: 18) with helmet and rushdriving'),
(19, '2023-04-08 10:32:07', 'Henry_Fok (uid: 7) has given Ml_Mathen (uid: 18) a ticket for $500.'),
(20, '2023-04-08 10:44:43', 'Henry_Fok (uid: 7) has charged Ml_Mathen (uid: 18) with provoiking'),
(21, '2023-04-08 10:44:45', 'Henry_Fok (uid: 7) has charged Ml_Mathen (uid: 18) with provoiking');

-- --------------------------------------------------------

--
-- Table structure for table `log_gang`
--

CREATE TABLE `log_gang` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `log_gang`
--

INSERT INTO `log_gang` (`id`, `date`, `description`) VALUES
(1, '2023-01-17 17:55:54', 'Ragnar_Lothbrok (uid: 7) kicked Ragnar_Lothbrok (uid: 7) from mallu2 (id: 2) as rank Unspecified (6).'),
(2, '2023-01-22 16:53:08', 'Angoor_Rawther (uid: 10) kicked Angoor_Rawther (uid: 10) from mallu1 (id: 1) as rank Unspecified (6).'),
(3, '2023-01-23 15:07:59', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from mallu2 (id: 2) as rank Unspecified (6).'),
(4, '2023-01-24 05:44:39', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from mallu1 (id: 1) as rank Unspecified (6).'),
(5, '2023-01-24 10:19:36', 'Angoor_Rawther (uid: 10) kicked Angoor_Rawther (uid: 10) from LATIN EAGLES (id: 1) as rank Unspecified (6).'),
(6, '2023-01-24 12:49:11', 'MAZHAVIL_BOT (uid: 10) kicked MAZHAVIL_BOT (uid: 10) from LATIN EAGLES (id: 1) as rank Raajav (6).'),
(7, '2023-01-26 06:36:01', 'Devil_Dude (uid: 8) kicked Devil_Dude (uid: 8) from LATIN EAGLES (id: 1) as rank Raajav (6).'),
(8, '2023-01-31 10:21:51', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from LATIN EAGLES (id: 1) as rank Raajav (6).');

-- --------------------------------------------------------

--
-- Table structure for table `log_give`
--

CREATE TABLE `log_give` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `log_give`
--

INSERT INTO `log_give` (`id`, `date`, `description`) VALUES
(1, '2023-01-27 10:12:41', 'Cruz_Annan (uid: 2) (IP: 27.59.228.65) gives $1000 to Daniel_Alexander (uid: 21) (IP: 42.111.224.152)'),
(2, '2023-04-20 17:34:41', 'Cruz_Annan (uid: 2) (IP: 27.62.37.191) gives $1000 to Jerry_Op (uid: 39) (IP: 152.58.202.188)'),
(3, '2023-04-20 17:34:47', 'Cruz_Annan (uid: 2) (IP: 27.62.37.191) gives $1000 to Jerry_Op (uid: 39) (IP: 152.58.202.188)'),
(4, '2023-04-20 17:35:08', 'Cruz_Annan (uid: 2) (IP: 27.62.37.191) gives $499 to Jerry_Op (uid: 39) (IP: 152.58.202.188)');

-- --------------------------------------------------------

--
-- Table structure for table `log_namechanges`
--

CREATE TABLE `log_namechanges` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `log_namechanges`
--

INSERT INTO `log_namechanges` (`id`, `date`, `description`) VALUES
(1, '2023-01-26 06:08:50', 'A_Gfx (uid: 6) changed A_Gfx\'s (uid: 6) name to Professor_Dinkan.'),
(2, '2023-04-06 05:03:16', 'Ragnar_Lothbrok (uid: 7) accepted Ragnar_Lothbrok\'s (uid: 7) free namechange to Henry_Fok.'),
(3, '2023-04-06 14:30:38', 'Cruz_Annan (uid: 2) accepted Tarson_Antony\'s (uid: 15) free namechange to Antony_Op.'),
(4, '2023-04-08 09:09:30', 'Henry_Fok (uid: 7) accepted Mr_Pyari\'s (uid: 30) free namechange to Zayden_Marcus.');

-- --------------------------------------------------------

--
-- Table structure for table `log_namehistory`
--

CREATE TABLE `log_namehistory` (
  `id` int(10) NOT NULL,
  `uid` int(10) DEFAULT NULL,
  `oldname` varchar(24) DEFAULT NULL,
  `newname` varchar(24) DEFAULT NULL,
  `changedby` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_property`
--

CREATE TABLE `log_property` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `log_property`
--

INSERT INTO `log_property` (`id`, `date`, `description`) VALUES
(1, '2023-01-17 16:01:36', 'Ragnar_Lothbrok (uid: 7) purchased a Mountain Bike for $1800.'),
(2, '2023-01-17 16:13:23', 'Devil_Dude (uid: 8) purchased a Sanchez for $150000.'),
(3, '2023-01-24 07:43:58', 'Angoor_Rawther (uid: 10) claimed a Huntley for FREE.'),
(4, '2023-01-24 09:07:11', 'Daniel_Alexander (uid: 21) claimed a Elegy for FREE.'),
(5, '2023-01-24 11:41:23', 'Moro_Exe (uid: 16) claimed a Elegy for FREE.'),
(6, '2023-01-24 14:47:16', 'Tarson_Antony (uid: 15) claimed a Elegy for FREE.'),
(7, '2023-01-24 17:03:17', 'Ins_Marri (uid: 9) claimed a Elegy for FREE.'),
(8, '2023-01-25 05:07:57', 'Ins_Marri (uid: 9) upgraded the stash of their Elegy (id: 92) to level 1/3.'),
(9, '2023-01-25 05:07:58', 'Ins_Marri (uid: 9) upgraded the stash of their Elegy (id: 92) to level 2/3.'),
(10, '2023-01-25 05:07:59', 'Ins_Marri (uid: 9) upgraded the stash of their Elegy (id: 92) to level 3/3.'),
(11, '2023-01-25 05:08:17', 'Ins_Marri (uid: 9) purchased green neon for their Elegy (id: 92)'),
(12, '2023-01-25 05:17:55', 'Ins_Marri (uid: 9) paid $2000 to set the license plate of their Elegy (id: 92) to INS .'),
(13, '2023-01-25 15:14:20', 'Ragnar_Lothbrok (uid: 7) claimed a Elegy for FREE.'),
(14, '2023-01-25 15:16:13', 'Tarson_Antony (uid: 15) purchased green neon for their Elegy (id: 52)'),
(15, '2023-01-26 08:33:16', 'Eren_Yeager (uid: 33) purchased a Faggio for $120000.'),
(16, '2023-01-26 08:44:00', 'Lsd_Saleo (uid: 35) purchased a Mountain Bike for $1800.'),
(17, '2023-01-26 14:38:49', 'Professor_Dinkan (uid: 6) upgraded the stash of their Elegy (id: 25) to level 1/3.'),
(18, '2023-01-26 14:38:50', 'Professor_Dinkan (uid: 6) upgraded the stash of their Elegy (id: 25) to level 2/3.'),
(19, '2023-01-26 14:38:50', 'Professor_Dinkan (uid: 6) upgraded the stash of their Elegy (id: 25) to level 3/3.'),
(20, '2023-01-26 16:46:05', 'Ml_Mathen (uid: 18) purchased a Sanchez for $150000.'),
(21, '2023-01-29 04:54:23', 'Daniel_Alexander (uid: 21) purchased a Mountain Bike for $1800.'),
(22, '2023-01-29 05:06:25', 'Abhi_Annan (uid: 37) paid $20000 to set the license plate of their FCR-900 (id: 117) to 20000.'),
(23, '2023-01-31 05:33:25', 'Simon_Josh (uid: 1) upgraded the lock of their Sunrise (id: 123).'),
(24, '2023-01-31 05:33:44', 'Simon_Josh (uid: 1) upgraded the GPS of their Sunrise (id: 123).'),
(25, '2023-01-31 10:41:52', 'Simon_Josh (uid: 1) upgraded the lock of their Sunrise (id: 124).'),
(26, '2023-01-31 10:51:30', 'Raju_Annan (uid: 4) purchased a Mountain Bike for $1800.'),
(27, '2023-01-31 10:54:51', 'Simon_Josh (uid: 1) sold their FCR-900 (id: 1) to the dealership for $0'),
(28, '2023-01-31 10:55:06', 'Simon_Josh (uid: 1) sold their FCR-900 (id: 120) to the dealership for $0'),
(29, '2023-01-31 10:55:36', 'Simon_Josh (uid: 1) sold their FCR-900 (id: 121) to the dealership for $0'),
(30, '2023-01-31 10:55:52', 'Simon_Josh (uid: 1) sold their Sunrise (id: 123) to the dealership for $0'),
(31, '2023-01-31 10:56:58', 'Simon_Josh (uid: 1) purchased a Euros for $700000.'),
(32, '2023-01-31 11:00:27', 'Simon_Josh (uid: 1) purchased red neon for their Euros (id: 126)'),
(33, '2023-01-31 11:00:36', 'Simon_Josh (uid: 1) purchased white neon for their Euros (id: 126)'),
(34, '2023-01-31 11:02:27', 'Simon_Josh (uid: 1) upgraded the stash of their Euros (id: 126) to level 1/3.'),
(35, '2023-01-31 11:02:28', 'Simon_Josh (uid: 1) upgraded the stash of their Euros (id: 126) to level 2/3.'),
(36, '2023-01-31 11:02:30', 'Simon_Josh (uid: 1) upgraded the stash of their Euros (id: 126) to level 3/3.'),
(37, '2023-01-31 11:02:37', 'Simon_Josh (uid: 1) paid $2000 to set the license plate of their Euros (id: 126) to rjryt.'),
(38, '2023-01-31 11:02:47', 'Simon_Josh (uid: 1) upgraded the GPS of their Euros (id: 126).'),
(39, '2023-01-31 11:03:06', 'Simon_Josh (uid: 1) upgraded the lock of their Euros (id: 126).'),
(40, '2023-01-31 11:08:07', 'Simon_Josh (uid: 1) upgraded the GPS of their Sultan (id: 127).'),
(41, '2023-01-31 11:15:27', 'Cruz_Annan (uid: 2) upgraded the lock of their Sultan (id: 127).'),
(42, '2023-01-31 14:01:21', 'Simon_Josh (uid: 1) upgraded the GPS of their Elegy (id: 25).'),
(43, '2023-01-31 14:01:31', 'Simon_Josh (uid: 1) upgraded the lock of their Elegy (id: 25).'),
(44, '2023-01-31 14:03:27', 'Simon_Josh (uid: 1) purchased white neon for their Elegy (id: 25)'),
(45, '2023-04-06 11:42:01', 'Pothan_Vaava (uid: 46) purchased a Mountain Bike for $1800.'),
(46, '2023-04-07 16:48:04', 'John_Christopher (uid: 45) (IP: 42.106.190.20) sold their FCR-900 (id: 142) for $1 to Daniel_Alexander (uid: 21) (IP: 42.106.190.20)'),
(47, '2023-04-07 18:11:52', 'Black_Venom (uid: 23) purchased House (id: 7) for $1.'),
(48, '2023-04-07 18:36:31', 'Black_Venom (uid: 23) purchased a Buccaneer for $1800000.'),
(49, '2023-04-07 18:42:31', 'Black_Venom (uid: 23) purchased a Elegy for $4500000.');

-- --------------------------------------------------------

--
-- Table structure for table `log_punishments`
--

CREATE TABLE `log_punishments` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `log_punishments`
--

INSERT INTO `log_punishments` (`id`, `date`, `description`) VALUES
(1, '2023-01-17 16:59:57', 'Devil_Dude (uid: 8) kicked Ragnar_Lothbrok (uid: 7), reason: respact players you idiot :)'),
(2, '2023-01-18 17:23:59', 'Raju_Annan (uid: 4) silently jailed Angoor_Rawther (uid: 10) for 1000 minutes, reason: monai'),
(3, '2023-01-18 17:26:01', 'Raju_Annan (uid: 4) silently jailed Angoor_Rawther (uid: 10) for 1000 minutes, reason: monai'),
(4, '2023-01-22 17:18:28', 'Cruz_Annan (uid: 2) prisoned Angoor_Rawther (uid: 10) for 10 minutes, reason: PO'),
(5, '2023-01-22 17:19:05', 'Cruz_Annan (uid: 2) prisoned Ragnar_Lothbrok (uid: 7) for 10 minutes, reason: PO'),
(6, '2023-01-23 04:05:09', 'Cruz_Annan (uid: 2) kicked YOU_SHIT (uid: 0), reason: afk'),
(7, '2023-01-23 04:16:33', 'Cruz_Annan (uid: 2) kicked Security_Guard (uid: 0), reason: 1'),
(8, '2023-01-23 04:16:47', 'Cruz_Annan (uid: 2) kicked Security_Guard (uid: 0), reason: 1'),
(9, '2023-01-23 04:49:18', 'Cruz_Annan (uid: 2) kicked Taxi_Driver (uid: 0), reason: .'),
(10, '2023-01-24 11:30:58', 'MAZHAVIL_BOT (uid: 10) kicked Bob_on (uid: 0), reason: po'),
(11, '2023-01-24 11:31:16', 'MAZHAVIL_BOT (uid: 10) kicked evin_n (uid: 0), reason: po'),
(12, '2023-01-24 11:31:27', 'MAZHAVIL_BOT (uid: 10) kicked ke_Box (uid: 0), reason: po'),
(13, '2023-01-24 11:31:39', 'MAZHAVIL_BOT (uid: 10) kicked Boss_Guard (uid: 0), reason: po'),
(14, '2023-01-24 12:39:04', 'Angoor_Rawther (uid: 10) kicked alph_il (uid: 0), reason: poo'),
(15, '2023-01-24 12:47:41', 'MAZHAVIL_BOT (uid: 10) kicked citizen_1 (uid: 0), reason: po'),
(16, '2023-01-24 12:47:52', 'MAZHAVIL_BOT (uid: 10) kicked citizen_20 (uid: 0), reason: poo'),
(17, '2023-01-24 12:49:47', 'MAZHAVIL_BOT (uid: 10) kicked citizen_19 (uid: 0), reason: po'),
(18, '2023-01-24 12:49:56', 'MAZHAVIL_BOT (uid: 10) kicked citizen_18 (uid: 0), reason: poo'),
(19, '2023-01-24 12:50:06', 'MAZHAVIL_BOT (uid: 10) kicked citizen_17 (uid: 0), reason: poo'),
(20, '2023-01-24 12:50:16', 'MAZHAVIL_BOT (uid: 10) kicked citizen_16 (uid: 0), reason: 0'),
(21, '2023-01-24 12:50:29', 'MAZHAVIL_BOT (uid: 10) kicked citizen_15 (uid: 0), reason: po'),
(22, '2023-01-24 12:50:56', 'MAZHAVIL_BOT (uid: 10) kicked citizen_14 (uid: 0), reason: po'),
(23, '2023-01-24 12:51:04', 'MAZHAVIL_BOT (uid: 10) kicked citizen_13 (uid: 0), reason: 0'),
(24, '2023-01-24 12:51:09', 'MAZHAVIL_BOT (uid: 10) kicked citizen_12 (uid: 0), reason: 0'),
(25, '2023-01-24 12:51:15', 'MAZHAVIL_BOT (uid: 10) kicked citizen_11 (uid: 0), reason: 0'),
(26, '2023-01-24 12:51:21', 'MAZHAVIL_BOT (uid: 10) kicked citizen_10 (uid: 0), reason: 0'),
(27, '2023-01-24 12:51:30', 'MAZHAVIL_BOT (uid: 10) kicked citizen_9 (uid: 0), reason: 0'),
(28, '2023-01-24 12:51:42', 'MAZHAVIL_BOT (uid: 10) kicked citizen_7 (uid: 0), reason: 0'),
(29, '2023-01-24 12:51:48', 'MAZHAVIL_BOT (uid: 10) kicked citizen_6 (uid: 0), reason: po'),
(30, '2023-01-24 12:51:56', 'MAZHAVIL_BOT (uid: 10) kicked citizen_5 (uid: 0), reason: 0'),
(31, '2023-01-24 12:52:03', 'MAZHAVIL_BOT (uid: 10) kicked citizen_4 (uid: 0), reason: 0'),
(32, '2023-01-24 12:52:08', 'MAZHAVIL_BOT (uid: 10) kicked citizen_3 (uid: 0), reason: 0'),
(33, '2023-01-24 12:52:13', 'MAZHAVIL_BOT (uid: 10) kicked citizen_2 (uid: 0), reason: 0'),
(34, '2023-01-24 12:52:29', 'MAZHAVIL_BOT (uid: 10) kicked citizen_8 (uid: 0), reason: 0'),
(35, '2023-01-26 09:03:35', 'Starlord_Ak (uid: 12) kicked [NCRP]Doctor (uid: 0), reason: po'),
(36, '2023-01-26 09:41:49', 'Starlord_Ak (uid: 12) kicked [NCRP]Doctor (uid: 0), reason: po'),
(37, '2023-01-26 09:53:13', 'Professor_Dinkan (uid: 6) kicked [NCRP]Doctor (uid: 0), reason: po'),
(38, '2023-01-26 15:15:15', 'Cruz_Annan (uid: 2) kicked [NCRP]Doctor (uid: 0), reason: 2'),
(39, '2023-01-26 17:02:21', 'NCRPBOT (uid: 6) kicked [NCRP]Doctor (uid: 0), reason: po'),
(40, '2023-01-27 17:29:05', 'Simon_Josh (uid: 1) kicked Guard_0_0 (uid: 0), reason: 3'),
(41, '2023-01-27 17:29:09', 'Simon_Josh (uid: 1) kicked Guard_1_0 (uid: 0), reason: 2'),
(42, '2023-01-27 17:29:14', 'Simon_Josh (uid: 1) kicked Guard_1_1 (uid: 0), reason: 2'),
(43, '2023-01-27 17:29:18', 'Simon_Josh (uid: 1) kicked Guard_1_2 (uid: 0), reason: 2'),
(44, '2023-01-27 17:29:22', 'Simon_Josh (uid: 1) kicked Guard_1_3 (uid: 0), reason: 2'),
(45, '2023-01-27 17:29:23', 'Starlord_Ak (uid: 12) kicked Guard_1_5 (uid: 0), reason: !'),
(46, '2023-01-27 17:29:25', 'Simon_Josh (uid: 1) kicked Guard_1_4 (uid: 0), reason: 2'),
(47, '2023-01-28 18:38:44', 'Angoor_Rawther (uid: 10) silently jailed Jonathan_Luker (uid: 38) for 1 minutes, reason: bug'),
(48, '2023-01-28 18:40:33', 'Angoor_Rawther (uid: 10) silently jailed Jonathan_Luker (uid: 38) for 1 minutes, reason: poo'),
(49, '2023-01-31 12:52:50', 'Starlord_Ak (uid: 12) prisoned Devil_Dude (uid: 8) for 2 minutes, reason: happy'),
(50, '2023-01-31 12:53:48', 'Starlord_Ak (uid: 12) prisoned Professor_Dinkan (uid: 6) for 2 minutes, reason: chumma'),
(51, '2023-01-31 12:55:20', 'Starlord_Ak (uid: 12) prisoned Devil_Dude (uid: 8) for 2 minutes, reason: chumma');

-- --------------------------------------------------------

--
-- Table structure for table `log_referrals`
--

CREATE TABLE `log_referrals` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_vip`
--

CREATE TABLE `log_vip` (
  `id` int(10) NOT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `log_vip`
--

INSERT INTO `log_vip` (`id`, `date`, `description`) VALUES
(1, '2023-01-17 17:17:33', 'Ragnar_Lothbrok (uid: 7) has given Ins_Marri (uid: 9) a {E5E4E2}Platinum{FFFFFF} Donator package for 100 days.'),
(2, '2023-01-22 16:42:34', 'Simon_Josh (uid: 1) has given Cruz_Annan (uid: 2) a {800080}Bronze{FFFFFF} Donator package for 1 days.'),
(3, '2023-01-27 17:05:42', 'Starlord_Ak (uid: 12) has given Simon_Josh (uid: 1) a {800080}Bronze{FFFFFF} Donator package for 10 days.'),
(4, '2023-01-31 10:40:33', 'Starlord_Ak (uid: 12) has given Starlord_Ak (uid: 12) a {E5E4E2}Platinum{FFFFFF} Donator package for 1 days.'),
(5, '2023-01-31 10:40:51', 'Starlord_Ak (uid: 12) has given Starlord_Ak (uid: 12) a {E5E4E2}Platinum{FFFFFF} Donator package for 100 days.'),
(6, '2023-01-31 10:41:15', 'Starlord_Ak (uid: 12) has removed Starlord_Ak\'s (uid: 12) {E5E4E2}Platinum{FFFFFF} donator package.'),
(7, '2023-04-07 18:27:44', 'Black_Venom (uid: 23) has given Black_Venom (uid: 23) a {E5E4E2}Platinum{FFFFFF} Donator package for 365 days.');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(10) NOT NULL,
  `sender` varchar(24) NOT NULL DEFAULT 'Unknown',
  `date` date NOT NULL DEFAULT current_timestamp(),
  `message` varchar(500) NOT NULL DEFAULT 'No content',
  `user` int(10) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender`, `date`, `message`, `user`) VALUES
(19, 'XA-ARTEL', '2023-05-15', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 2),
(25, 'AX-GPAY', '2023-06-09', 'GPay Pin Recovery system. Your 4 digit reset pin: 2279. Dont share this pin with anyone.', 1);

-- --------------------------------------------------------

--
-- Table structure for table `muthuklocker`
--

CREATE TABLE `muthuklocker` (
  `id` int(10) NOT NULL,
  `ownerid` int(10) NOT NULL DEFAULT 0,
  `ownername` varchar(24) NOT NULL DEFAULT 'none',
  `password` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `object`
--

CREATE TABLE `object` (
  `mobjID` int(11) NOT NULL,
  `mobjModel` int(11) NOT NULL DEFAULT 980,
  `mobjInterior` int(11) NOT NULL DEFAULT 0,
  `mobjWorld` int(11) NOT NULL DEFAULT 0,
  `mobjX` float NOT NULL DEFAULT 0,
  `mobjY` float NOT NULL DEFAULT 0,
  `mobjZ` float NOT NULL DEFAULT 0,
  `mobjRX` float NOT NULL DEFAULT 0,
  `mobjRY` float NOT NULL DEFAULT 0,
  `mobjRZ` float NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `object`
--

INSERT INTO `object` (`mobjID`, `mobjModel`, `mobjInterior`, `mobjWorld`, `mobjX`, `mobjY`, `mobjZ`, `mobjRX`, `mobjRY`, `mobjRZ`) VALUES
(21, 2616, 9, 0, 74.7589, 1340.51, 1089.8, -1.6999, -0.2, 89.2208);

-- --------------------------------------------------------

--
-- Table structure for table `olx_ad`
--

CREATE TABLE `olx_ad` (
  `id` int(10) NOT NULL,
  `user` int(10) DEFAULT 0,
  `username` varchar(24) DEFAULT NULL,
  `title` varchar(50) DEFAULT NULL,
  `description` varchar(300) DEFAULT NULL,
  `price` int(11) DEFAULT 100,
  `sold` int(10) DEFAULT 0,
  `date` date DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `olx_ad`
--

INSERT INTO `olx_ad` (`id`, `user`, `username`, `title`, `description`, `price`, `sold`, `date`) VALUES
(11, 2, 'Cruz Annan', 'hey', 'porr', 300, 0, '2023-05-02'),
(13, 6, 'NCRPBOT', 'rjr for sale', '.........', 10000000, 0, '2023-05-13');

-- --------------------------------------------------------

--
-- Table structure for table `Phone`
--

CREATE TABLE `Phone` (
  `pID` int(10) NOT NULL,
  `pUser` int(10) DEFAULT 0,
  `ncolor` int(11) DEFAULT -1,
  `nbgcolor` int(11) DEFAULT -1,
  `ntime` tinyint(10) DEFAULT -1,
  `pcolor` int(11) DEFAULT -1,
  `pbgcolor` int(11) DEFAULT -1,
  `tcolor` int(11) DEFAULT -1,
  `hcolor` int(11) DEFAULT -1,
  `tformat` tinyint(5) DEFAULT -1,
  `dformat` tinyint(5) DEFAULT -1,
  `network` tinyint(5) DEFAULT 0,
  `location` tinyint(5) DEFAULT 0,
  `provider` tinyint(5) DEFAULT 0,
  `nearbyshare` tinyint(5) DEFAULT 0,
  `sim` tinyint(5) DEFAULT 0,
  `GPay_Registred` int(10) DEFAULT 0,
  `GPay_Pin` int(11) DEFAULT 0,
  `Wallet_Register` tinyint(5) DEFAULT 0,
  `Wallet_Balance` int(11) DEFAULT 0,
  `Recharge_PlanID` int(10) DEFAULT -1,
  `Plan_Price` int(10) DEFAULT 0,
  `Plan_Data` int(10) DEFAULT 0,
  `Plan_Voice` int(10) DEFAULT 0,
  `Plan_Sms` int(10) DEFAULT 0,
  `Plan_Validity` int(10) DEFAULT 0,
  `app1` int(10) DEFAULT 0,
  `app2` int(10) DEFAULT 0,
  `app3` int(10) DEFAULT 0,
  `app4` int(10) DEFAULT 0,
  `app5` int(10) DEFAULT 0,
  `app6` int(10) DEFAULT 0,
  `app7` int(10) DEFAULT 0,
  `app8` int(10) DEFAULT 0,
  `app9` int(10) DEFAULT 0,
  `app10` int(10) DEFAULT 0,
  `app11` int(10) DEFAULT 0,
  `app12` int(10) DEFAULT 0,
  `app13` int(10) DEFAULT 0,
  `app14` int(10) DEFAULT 0,
  `app15` int(10) DEFAULT 0,
  `app16` int(10) DEFAULT 0,
  `app17` int(10) DEFAULT 0,
  `app18` int(10) DEFAULT 0,
  `app19` int(10) DEFAULT 0,
  `app20` int(10) DEFAULT 0,
  `app21` int(10) DEFAULT 0,
  `app22` int(10) DEFAULT 0,
  `app23` int(10) DEFAULT 0,
  `app24` int(10) DEFAULT 0,
  `app25` int(10) DEFAULT 0,
  `app26` int(10) DEFAULT 0,
  `app27` int(10) DEFAULT 0,
  `app28` int(10) DEFAULT 0,
  `app29` int(10) DEFAULT 0,
  `app30` int(10) DEFAULT 0,
  `app31` int(10) DEFAULT 0,
  `app32` int(10) DEFAULT 0,
  `app33` int(10) DEFAULT 0,
  `app34` int(10) DEFAULT 0,
  `app35` int(10) DEFAULT 0,
  `app36` int(10) DEFAULT 0,
  `app37` int(10) DEFAULT 0,
  `app38` int(10) DEFAULT 0,
  `app39` int(10) DEFAULT 0,
  `app40` int(10) DEFAULT 0,
  `app41` int(10) DEFAULT 0,
  `app42` int(10) DEFAULT 0,
  `app43` int(10) DEFAULT 0,
  `app44` int(10) DEFAULT 0,
  `app45` int(10) DEFAULT 0,
  `app46` int(10) DEFAULT 0,
  `app47` int(10) DEFAULT 0,
  `app48` int(10) DEFAULT 0,
  `app49` int(10) DEFAULT 0,
  `app50` int(10) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Phone`
--

INSERT INTO `Phone` (`pID`, `pUser`, `ncolor`, `nbgcolor`, `ntime`, `pcolor`, `pbgcolor`, `tcolor`, `hcolor`, `tformat`, `dformat`, `network`, `location`, `provider`, `nearbyshare`, `sim`, `GPay_Registred`, `GPay_Pin`, `Wallet_Register`, `Wallet_Balance`, `Recharge_PlanID`, `Plan_Price`, `Plan_Data`, `Plan_Voice`, `Plan_Sms`, `Plan_Validity`, `app1`, `app2`, `app3`, `app4`, `app5`, `app6`, `app7`, `app8`, `app9`, `app10`, `app11`, `app12`, `app13`, `app14`, `app15`, `app16`, `app17`, `app18`, `app19`, `app20`, `app21`, `app22`, `app23`, `app24`, `app25`, `app26`, `app27`, `app28`, `app29`, `app30`, `app31`, `app32`, `app33`, `app34`, `app35`, `app36`, `app37`, `app38`, `app39`, `app40`, `app41`, `app42`, `app43`, `app44`, `app45`, `app46`, `app47`, `app48`, `app49`, `app50`) VALUES
(2, 1, 2147472639, -1523963137, 3, -1439484929, -140024833, 591330047, -1077886209, 2, 4, 1, 1, 1, 1, 1, 1, 123456, 1, 2000, -1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 51, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 2, -1439484929, -140024833, 1, 591330047, -140024833, 591330047, -1, 1, 1, 0, 0, 0, 0, 3, 1, 123456, 0, 0, -1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 6, 591330047, -140024833, 1, 591330047, -1523963137, 8421631, -65281, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6, 46, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 45, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 21, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(9, 39, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, 48, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(11, 53, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, 59, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(13, 60, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 8, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, 18, -1, 119, 1, 2147472639, 16711935, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(16, 7, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(17, 62, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(18, 31, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(19, 64, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(20, 65, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(21, 66, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(22, 67, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(23, 71, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `phonebook`
--

CREATE TABLE `phonebook` (
  `name` varchar(24) DEFAULT NULL,
  `number` int(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `phone_contacts`
--

CREATE TABLE `phone_contacts` (
  `contact_id` int(11) NOT NULL,
  `phone_number` int(11) NOT NULL,
  `contact_name` varchar(24) NOT NULL,
  `contact_number` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `phone_contacts`
--

INSERT INTO `phone_contacts` (`contact_id`, `phone_number`, `contact_name`, `contact_number`) VALUES
(26, 5050, 'me', 5050),
(27, 517970, 'rjr', 5050),
(28, 5050, 'test', 433222),
(32, 5050, 'BOSS', 2255);

-- --------------------------------------------------------

--
-- Table structure for table `points`
--

CREATE TABLE `points` (
  `id` tinyint(2) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `capturedby` varchar(24) DEFAULT 'No-one',
  `capturedgang` tinyint(2) DEFAULT -1,
  `type` tinyint(2) DEFAULT 0,
  `profits` int(10) DEFAULT 0,
  `time` tinyint(2) DEFAULT 24,
  `point_x` float DEFAULT 0,
  `point_y` float DEFAULT 0,
  `point_z` float DEFAULT 0,
  `pointinterior` tinyint(2) DEFAULT 0,
  `pointworld` int(10) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `publicgarage`
--

CREATE TABLE `publicgarage` (
  `id` int(4) NOT NULL,
  `pos_x` float DEFAULT NULL,
  `pos_y` float DEFAULT NULL,
  `pos_z` float DEFAULT NULL,
  `pos_r` float DEFAULT NULL,
  `pos_a` float DEFAULT NULL,
  `pos_b` float DEFAULT NULL,
  `pos_c` float DEFAULT NULL,
  `pos_d` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `publicgarage`
--

INSERT INTO `publicgarage` (`id`, `pos_x`, `pos_y`, `pos_z`, `pos_r`, `pos_a`, `pos_b`, `pos_c`, `pos_d`) VALUES
(12, 534.896, -1282.98, 17.242, 18.111, 549.197, -1282.06, 17.248, 284.771),
(14, 326.67, -1798, 4.714, 93.317, 345.682, -1798.79, 4.786, 273.432),
(15, 1457.64, -1718.64, 13.355, 93.781, 1458.06, -1698.63, 13.355, 353.798),
(16, 1501.76, -1718.39, 13.355, 153.164, 1501.89, -1696.79, 13.355, 183.121),
(17, 2060.34, -1919.59, 13.547, 187.377, 2059.94, -1913.42, 13.547, 359.633),
(18, -22.501, 1533.86, 12.75, 72.761, -14.702, 1534.17, 12.75, 269.141),
(19, 1235.32, -1376.68, 12.987, 93.184, 1223.41, -1377.41, 12.987, 95.847),
(20, 1223.23, -1299.49, 12.987, 263.726, 1234.93, -1299.23, 12.987, 274.162);

-- --------------------------------------------------------

--
-- Table structure for table `server_info`
--

CREATE TABLE `server_info` (
  `id` int(6) NOT NULL,
  `connections` int(11) NOT NULL DEFAULT 0,
  `tax` int(11) NOT NULL DEFAULT 8,
  `govvault` int(11) NOT NULL DEFAULT 10,
  `players` int(10) NOT NULL DEFAULT 0,
  `date` date DEFAULT NULL,
  `server_motd` varchar(128) DEFAULT NULL,
  `registered` int(10) NOT NULL DEFAULT 0,
  `kills` int(10) NOT NULL DEFAULT 0,
  `deaths` int(10) NOT NULL DEFAULT 0,
  `hours` int(10) NOT NULL DEFAULT 0,
  `bans` int(10) NOT NULL DEFAULT 0,
  `admin_motd` varchar(128) DEFAULT NULL,
  `helper_motd` varchar(128) DEFAULT NULL,
  `maxcapcount1` smallint(10) NOT NULL DEFAULT 0,
  `maxcapcount2` smallint(10) NOT NULL DEFAULT 0,
  `blackcode` int(11) NOT NULL DEFAULT 0,
  `minerate` int(10) NOT NULL DEFAULT 0,
  `fuelrate` int(10) NOT NULL DEFAULT 0,
  `truckrate` int(10) NOT NULL DEFAULT 0,
  `garbagerate` int(10) NOT NULL DEFAULT 0,
  `fishrate` int(10) NOT NULL DEFAULT 0,
  `choprate` int(10) NOT NULL DEFAULT 0,
  `pizzarate` int(10) NOT NULL DEFAULT 0,
  `farmerrate` int(10) NOT NULL DEFAULT 0,
  `constructionrate` int(10) NOT NULL DEFAULT 0,
  `diamondrate` int(10) NOT NULL DEFAULT 10,
  `goldrate` int(10) NOT NULL DEFAULT 10,
  `DccAnnounce` varchar(24) DEFAULT NULL,
  `DccLogs` varchar(24) DEFAULT NULL,
  `DccSqlError` varchar(24) DEFAULT NULL,
  `DccGChat` varchar(24) DEFAULT NULL,
  `DccCmdLog` varchar(24) DEFAULT NULL,
  `DccModLog` varchar(24) DEFAULT NULL,
  `DccWhitelist` varchar(24) DEFAULT NULL,
  `DccKillLog` varchar(24) DEFAULT NULL,
  `DccGangChat` varchar(24) DEFAULT NULL,
  `DccFactionLog` varchar(24) DEFAULT NULL,
  `DccAdminLog` varchar(24) DEFAULT NULL,
  `DccCashLog` varchar(24) DEFAULT NULL,
  `DccReport` varchar(24) DEFAULT NULL,
  `DccCheatLog` varchar(24) DEFAULT NULL,
  `DccWhRole` varchar(24) DEFAULT NULL,
  `DccGuild` varchar(24) DEFAULT NULL,
  `DccTabChannel` varchar(24) DEFAULT NULL,
  `DccStaffRole` varchar(24) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

--
-- Dumping data for table `server_info`
--

INSERT INTO `server_info` (`id`, `connections`, `tax`, `govvault`, `players`, `date`, `server_motd`, `registered`, `kills`, `deaths`, `hours`, `bans`, `admin_motd`, `helper_motd`, `maxcapcount1`, `maxcapcount2`, `blackcode`, `minerate`, `fuelrate`, `truckrate`, `garbagerate`, `fishrate`, `choprate`, `pizzarate`, `farmerrate`, `constructionrate`, `diamondrate`, `goldrate`, `DccAnnounce`, `DccLogs`, `DccSqlError`, `DccGChat`, `DccCmdLog`, `DccModLog`, `DccWhitelist`, `DccKillLog`, `DccGangChat`, `DccFactionLog`, `DccAdminLog`, `DccCashLog`, `DccReport`, `DccCheatLog`, `DccWhRole`, `DccGuild`, `DccTabChannel`, `DccStaffRole`) VALUES
(1, 1746, 5, 104575, 5, '2023-06-09', '', 38, 132, 202, 92, 0, '', '', 2, 1, 0, 300, 5000, 200, 1000, 120, 120, 110, 100, 100, 1000, 600, '871396764505235476', '885535720054337556', '871395786032816128', '871395748703522846', '878823713309589504', '871395149815611412', '1093037567999492106', '908350210969829376', '908409050012713001', '910615390944624680', '912008027807301633', '912010114679054407', '1093037677747650622', '974224468538949683', '1093037288784670720', '772386831433859112', '1012390260455522385', '1093037285911576587');

-- --------------------------------------------------------

--
-- Table structure for table `shots`
--

CREATE TABLE `shots` (
  `id` int(10) NOT NULL,
  `playerid` smallint(3) DEFAULT NULL,
  `weaponid` tinyint(2) DEFAULT NULL,
  `hittype` tinyint(2) DEFAULT NULL,
  `hitid` int(10) DEFAULT NULL,
  `hitplayer` varchar(24) DEFAULT NULL,
  `pos_x` float DEFAULT NULL,
  `pos_y` float DEFAULT NULL,
  `pos_z` float DEFAULT NULL,
  `timestamp` int(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `speedcameras`
--

CREATE TABLE `speedcameras` (
  `speedID` int(11) NOT NULL,
  `speedRange` float DEFAULT 0,
  `speedLimit` float DEFAULT 0,
  `speedX` float DEFAULT 0,
  `speedY` float DEFAULT 0,
  `speedZ` float DEFAULT 0,
  `speedAngle` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `speedcameras`
--

INSERT INTO `speedcameras` (`speedID`, `speedRange`, `speedLimit`, `speedX`, `speedY`, `speedZ`, `speedAngle`) VALUES
(12, 20, 60, 1718.69, 1429.18, 9.4406, 187.904);

-- --------------------------------------------------------

--
-- Table structure for table `texts`
--

CREATE TABLE `texts` (
  `id` int(10) NOT NULL,
  `sender_number` int(10) DEFAULT NULL,
  `recipient_number` int(10) DEFAULT NULL,
  `sender` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `texts`
--

INSERT INTO `texts` (`id`, `sender_number`, `recipient_number`, `sender`, `date`, `message`) VALUES
(1, 5050, 2255, 'Simon_Josh', '2023-04-28 21:37:46', '106'),
(2, 5050, 2255, 'Simon_Josh', '2023-04-29 18:32:34', '104');

-- --------------------------------------------------------

--
-- Table structure for table `turfs`
--

CREATE TABLE `turfs` (
  `id` tinyint(2) DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `capturedby` varchar(24) DEFAULT 'No-one',
  `capturedgang` tinyint(2) DEFAULT -1,
  `type` tinyint(2) DEFAULT 0,
  `time` tinyint(2) DEFAULT 12,
  `min_x` float DEFAULT 0,
  `min_y` float DEFAULT 0,
  `max_x` float DEFAULT 0,
  `max_y` float DEFAULT 0,
  `height` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `turfs`
--

INSERT INTO `turfs` (`id`, `name`, `capturedby`, `capturedgang`, `type`, `time`, `min_x`, `min_y`, `max_x`, `max_y`, `height`) VALUES
(3, 'NARACHI', 'No-one', -1, 10, 0, 2775.96, 832.392, 2896.09, 1023.92, 10.899);

-- --------------------------------------------------------

--
-- Table structure for table `UsedVoucher`
--

CREATE TABLE `UsedVoucher` (
  `id` int(11) NOT NULL,
  `Voucher` int(11) NOT NULL DEFAULT 0,
  `Uid` int(11) NOT NULL DEFAULT -1,
  `Coupon` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `UsedVoucher`
--

INSERT INTO `UsedVoucher` (`id`, `Voucher`, `Uid`, `Coupon`) VALUES
(10, 0, 46, 'ncrp2023');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `uid` int(10) NOT NULL,
  `username` varchar(24) DEFAULT NULL,
  `password` varchar(129) DEFAULT NULL,
  `regdate` datetime DEFAULT NULL,
  `lastlogin` datetime DEFAULT NULL,
  `ip` varchar(16) DEFAULT NULL,
  `setup` tinyint(1) DEFAULT 1,
  `gender` tinyint(1) DEFAULT 1,
  `age` tinyint(3) DEFAULT 18,
  `skin` smallint(3) DEFAULT 299,
  `BirthYear` int(10) DEFAULT 0,
  `BirthMonth` tinyint(5) DEFAULT 0,
  `BirthDay` tinyint(5) DEFAULT 0,
  `camera_x` float DEFAULT 0,
  `camera_y` float DEFAULT 0,
  `camera_z` float DEFAULT 0,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_a` float DEFAULT 0,
  `interior` tinyint(2) DEFAULT 0,
  `world` int(10) DEFAULT 0,
  `cash` int(10) DEFAULT 13000,
  `bank` int(10) DEFAULT 2000,
  `paycheck` int(10) DEFAULT 0,
  `level` int(10) DEFAULT 1,
  `exp` int(10) DEFAULT 0,
  `minutes` smallint(3) DEFAULT 0,
  `hours` int(10) DEFAULT 0,
  `adminlevel` int(10) DEFAULT 0,
  `adminname` varchar(24) DEFAULT 'None',
  `helperlevel` tinyint(2) DEFAULT 0,
  `health` float DEFAULT 100,
  `armor` float DEFAULT 0,
  `upgradepoints` int(10) DEFAULT 0,
  `warnings` tinyint(3) DEFAULT 0,
  `injured` tinyint(1) DEFAULT 0,
  `hospital` tinyint(1) DEFAULT 0,
  `spawnhealth` float DEFAULT 50,
  `spawnarmor` float DEFAULT 0,
  `jailtype` tinyint(1) DEFAULT 0,
  `jailtime` int(10) DEFAULT 0,
  `newbiemuted` tinyint(1) DEFAULT 0,
  `helpmuted` tinyint(1) DEFAULT 0,
  `admuted` tinyint(1) DEFAULT 0,
  `livemuted` tinyint(1) DEFAULT 0,
  `globalmuted` tinyint(1) DEFAULT 0,
  `reportmuted` tinyint(2) DEFAULT 0,
  `reportwarns` tinyint(2) DEFAULT 0,
  `fightstyle` tinyint(2) DEFAULT 4,
  `locked` tinyint(1) DEFAULT 0,
  `accent` varchar(16) DEFAULT 'None',
  `cookies` int(10) DEFAULT 0,
  `phone` varchar(24) DEFAULT '0',
  `atm` varchar(24) DEFAULT '0',
  `job` int(10) DEFAULT -1,
  `secondjob` tinyint(2) DEFAULT -1,
  `crimes` int(10) DEFAULT 0,
  `arrested` int(10) DEFAULT 0,
  `wantedlevel` tinyint(2) DEFAULT 0,
  `materials` int(10) DEFAULT 0,
  `pot` int(10) DEFAULT 0,
  `crack` int(10) DEFAULT 0,
  `meth` int(10) DEFAULT 0,
  `painkillers` int(10) DEFAULT 0,
  `seeds` int(10) DEFAULT 0,
  `ephedrine` int(10) DEFAULT 0,
  `muriaticacid` int(10) DEFAULT 0,
  `bakingsoda` int(10) DEFAULT 0,
  `cigars` int(10) DEFAULT 0,
  `burger` int(10) DEFAULT 0,
  `pizza` int(10) DEFAULT 0,
  `milk` int(10) DEFAULT 0,
  `freshwater` int(10) DEFAULT 0,
  `water` int(10) DEFAULT 0,
  `walkietalkie` tinyint(1) DEFAULT 0,
  `channel` int(10) DEFAULT 0,
  `rentinghouse` int(10) DEFAULT 0,
  `spraycans` int(10) DEFAULT 0,
  `boombox` tinyint(1) DEFAULT 0,
  `mp3player` tinyint(1) DEFAULT 0,
  `phonebook` tinyint(1) DEFAULT 0,
  `fishingrod` tinyint(1) DEFAULT 0,
  `fishingbait` int(10) DEFAULT 0,
  `fishweight` int(10) DEFAULT 0,
  `components` int(10) DEFAULT 0,
  `courierskill` int(10) DEFAULT 0,
  `fishingskill` int(10) DEFAULT 0,
  `guardskill` int(10) DEFAULT 0,
  `weaponskill` int(10) DEFAULT 0,
  `mechanicskill` int(10) DEFAULT 0,
  `lawyerskill` int(10) DEFAULT 0,
  `smugglerskill` int(10) DEFAULT 0,
  `toggletextdraws` tinyint(1) DEFAULT 0,
  `toggleooc` tinyint(1) DEFAULT 0,
  `togglephone` tinyint(1) DEFAULT 0,
  `toggleadmin` tinyint(1) DEFAULT 0,
  `togglehelper` tinyint(1) DEFAULT 0,
  `togglenewbie` tinyint(1) DEFAULT 0,
  `togglewt` tinyint(1) DEFAULT 0,
  `toggleradio` tinyint(1) DEFAULT 0,
  `togglevip` tinyint(1) DEFAULT 0,
  `togglemusic` tinyint(1) DEFAULT 0,
  `togglefaction` tinyint(1) DEFAULT 0,
  `togglegang` tinyint(1) DEFAULT 0,
  `togglenews` tinyint(1) DEFAULT 0,
  `toggleglobal` tinyint(1) DEFAULT 0,
  `togglecam` tinyint(1) DEFAULT 0,
  `carlicense` tinyint(1) DEFAULT 0,
  `vippackage` tinyint(2) NOT NULL DEFAULT 0,
  `viptime` int(10) DEFAULT 0,
  `vipcooldown` int(10) DEFAULT 0,
  `weapon_0` tinyint(2) DEFAULT 0,
  `weapon_1` tinyint(2) DEFAULT 0,
  `weapon_2` tinyint(2) DEFAULT 0,
  `weapon_3` tinyint(2) DEFAULT 0,
  `weapon_4` tinyint(2) DEFAULT 0,
  `weapon_5` tinyint(2) DEFAULT 0,
  `weapon_6` tinyint(2) DEFAULT 0,
  `weapon_7` tinyint(2) DEFAULT 0,
  `weapon_8` tinyint(2) DEFAULT 0,
  `weapon_9` tinyint(2) DEFAULT 0,
  `weapon_10` tinyint(2) DEFAULT 0,
  `weapon_11` tinyint(2) DEFAULT 0,
  `weapon_12` tinyint(2) DEFAULT 0,
  `ammo_0` smallint(5) DEFAULT 0,
  `ammo_1` smallint(5) DEFAULT 0,
  `ammo_2` smallint(5) DEFAULT 0,
  `ammo_3` smallint(5) DEFAULT 0,
  `ammo_4` smallint(5) DEFAULT 0,
  `ammo_5` smallint(5) DEFAULT 0,
  `ammo_6` smallint(5) DEFAULT 0,
  `ammo_7` smallint(5) DEFAULT 0,
  `ammo_8` smallint(5) DEFAULT 0,
  `ammo_9` smallint(5) DEFAULT 0,
  `ammo_10` smallint(5) DEFAULT 0,
  `ammo_11` smallint(5) DEFAULT 0,
  `ammo_12` smallint(5) DEFAULT 0,
  `faction` tinyint(2) DEFAULT -1,
  `gang` tinyint(2) DEFAULT -1,
  `factionrank` tinyint(2) DEFAULT 0,
  `gangrank` tinyint(2) DEFAULT 0,
  `division` tinyint(2) DEFAULT -1,
  `contracted` int(10) DEFAULT 0,
  `contractby` varchar(24) DEFAULT 'Nobody',
  `bombs` int(10) DEFAULT 0,
  `completedhits` int(10) DEFAULT 0,
  `failedhits` int(10) DEFAULT 0,
  `reports` int(10) DEFAULT 0,
  `helprequests` int(10) DEFAULT 0,
  `speedometer` tinyint(1) DEFAULT 1,
  `factionmod` tinyint(1) DEFAULT 0,
  `gangmod` tinyint(1) DEFAULT 0,
  `banappealer` tinyint(1) DEFAULT 0,
  `potplanted` tinyint(1) DEFAULT 0,
  `pottime` int(10) DEFAULT 0,
  `potgrams` int(10) DEFAULT 0,
  `pot_x` float DEFAULT 0,
  `pot_y` float DEFAULT 0,
  `pot_z` float DEFAULT 0,
  `pot_a` float DEFAULT 0,
  `inventoryupgrade` int(10) DEFAULT 0,
  `addictupgrade` int(10) DEFAULT 0,
  `traderupgrade` int(10) DEFAULT 0,
  `assetupgrade` int(10) DEFAULT 0,
  `pistolammo` smallint(5) DEFAULT 0,
  `shotgunammo` smallint(5) DEFAULT 0,
  `smgammo` smallint(5) DEFAULT 0,
  `arammo` smallint(5) DEFAULT 0,
  `rifleammo` smallint(5) DEFAULT 0,
  `hpammo` smallint(5) DEFAULT 0,
  `poisonammo` smallint(5) DEFAULT 0,
  `fmjammo` smallint(5) DEFAULT 0,
  `ammotype` tinyint(2) DEFAULT 0,
  `ammoweapon` tinyint(2) DEFAULT 0,
  `dmwarnings` tinyint(2) DEFAULT 0,
  `weaponrestricted` int(10) DEFAULT 0,
  `referral_uid` int(10) DEFAULT 0,
  `refercount` int(10) DEFAULT 0,
  `watch` tinyint(1) DEFAULT 0,
  `gps` tinyint(1) DEFAULT 0,
  `prisonedby` varchar(24) DEFAULT 'No-one',
  `prisonreason` varchar(128) DEFAULT 'None',
  `togglehud` tinyint(1) DEFAULT 1,
  `clothes` smallint(3) DEFAULT -1,
  `showturfs` tinyint(1) DEFAULT 0,
  `showlands` tinyint(1) DEFAULT 0,
  `watchon` tinyint(1) DEFAULT 0,
  `gpson` tinyint(1) DEFAULT 0,
  `doublexp` int(10) DEFAULT 0,
  `couriercooldown` int(10) DEFAULT 0,
  `pizzacooldown` int(10) DEFAULT 0,
  `detectivecooldown` int(10) DEFAULT 0,
  `duty` int(10) DEFAULT 0,
  `bandana` int(10) NOT NULL DEFAULT 0,
  `detectiveskill` int(11) DEFAULT 0,
  `gascan` int(11) DEFAULT 0,
  `refunded` int(11) DEFAULT 0,
  `backpack` int(11) DEFAULT 0,
  `bpcash` int(11) DEFAULT 0,
  `bpmaterials` int(11) DEFAULT 0,
  `bppot` int(11) DEFAULT 0,
  `bpcrack` int(11) DEFAULT 0,
  `bpmeth` int(11) DEFAULT 0,
  `bppainkillers` int(11) DEFAULT 0,
  `bpweapon_0` int(11) DEFAULT 0,
  `bpweapon_1` int(11) DEFAULT 0,
  `bpweapon_2` int(11) DEFAULT 0,
  `bpweapon_3` int(11) DEFAULT 0,
  `bpweapon_4` int(11) DEFAULT 0,
  `bpweapon_5` int(11) DEFAULT 0,
  `bpweapon_6` int(11) DEFAULT 0,
  `bpweapon_7` int(11) DEFAULT 0,
  `bpweapon_8` int(11) DEFAULT 0,
  `bpweapon_9` int(11) DEFAULT 0,
  `bpweapon_10` int(11) DEFAULT 0,
  `bpweapon_11` int(11) DEFAULT 0,
  `bpweapon_12` int(11) DEFAULT 0,
  `bpweapon_13` int(11) DEFAULT 0,
  `bpweapon_14` int(11) DEFAULT 0,
  `bphpammo` int(11) DEFAULT 0,
  `bppoisonammo` int(11) DEFAULT 0,
  `bpfmjammo` int(11) DEFAULT 0,
  `formeradmin` int(2) NOT NULL DEFAULT 0,
  `deathcooldown` int(10) NOT NULL DEFAULT 0,
  `hunger` int(10) NOT NULL DEFAULT 100,
  `hungertimer` int(10) NOT NULL DEFAULT 0,
  `thirst` int(11) NOT NULL DEFAULT 100,
  `thirsttimer` int(11) NOT NULL DEFAULT 0,
  `covid` int(11) NOT NULL DEFAULT 0,
  `covidtimer` int(11) NOT NULL DEFAULT 0,
  `totalpatients` int(10) NOT NULL DEFAULT 0,
  `totalfires` int(10) NOT NULL DEFAULT 0,
  `rarecooldown` int(10) NOT NULL DEFAULT 0,
  `customtitle` varchar(64) NOT NULL DEFAULT '0',
  `customcolor` varchar(16) NOT NULL DEFAULT '0',
  `callsign` varchar(64) NOT NULL DEFAULT '0',
  `mask` int(10) NOT NULL DEFAULT 0,
  `diamonds` int(11) NOT NULL DEFAULT 0,
  `blindfold` int(10) NOT NULL DEFAULT 0,
  `rope` int(10) NOT NULL DEFAULT 0,
  `insurance` int(10) NOT NULL DEFAULT 0,
  `passport` int(10) NOT NULL DEFAULT 0,
  `passportname` varchar(64) DEFAULT NULL,
  `passportlevel` int(10) NOT NULL DEFAULT 0,
  `passportskin` int(10) NOT NULL DEFAULT 0,
  `passportphone` int(10) NOT NULL DEFAULT 0,
  `marriedto` int(10) NOT NULL DEFAULT -1,
  `newbies` int(10) NOT NULL DEFAULT 0,
  `chatanim` tinyint(2) NOT NULL DEFAULT 0,
  `Lottery` int(11) NOT NULL DEFAULT 0,
  `LotteryB` int(11) NOT NULL DEFAULT 0,
  `flashlight` tinyint(2) NOT NULL DEFAULT 0,
  `candy` int(11) NOT NULL DEFAULT 0,
  `investor` int(11) NOT NULL DEFAULT 0,
  `bitcoins` int(11) NOT NULL DEFAULT 0,
  `thiefskill` int(11) DEFAULT 0,
  `thiefcooldown` int(11) DEFAULT 0,
  `cocainecooldown` int(11) DEFAULT 0,
  `gunlicense` tinyint(2) NOT NULL DEFAULT 0,
  `dirtycash` int(11) NOT NULL DEFAULT 0,
  `comserv` int(11) NOT NULL DEFAULT 0,
  `groupleader` tinyint(11) NOT NULL DEFAULT 0,
  `crew` tinyint(11) NOT NULL DEFAULT -1,
  `pgroup` tinyint(11) NOT NULL DEFAULT 0,
  `drugwater` int(10) DEFAULT 0,
  `drugpot` int(10) DEFAULT 0,
  `drugcrack` int(10) DEFAULT 0,
  `drugmuriatic` int(10) DEFAULT 0,
  `drughydrogen` int(10) DEFAULT 0,
  `drugbattery` int(10) DEFAULT 0,
  `drugacetone` int(10) DEFAULT 0,
  `drugethyl` int(10) DEFAULT 0,
  `drugsulfuric` int(10) DEFAULT 0,
  `druglithium` int(10) DEFAULT 0,
  `drugiodine` int(10) DEFAULT 0,
  `drugopium` int(10) DEFAULT 0,
  `drugamphetamine` int(10) DEFAULT 0,
  `drugbenzodioxol` int(10) DEFAULT 0,
  `gunlicensedate` int(10) DEFAULT 0,
  `nationalid` int(10) NOT NULL DEFAULT 0,
  `firstaid` int(10) NOT NULL DEFAULT 0,
  `discordname` varchar(60) NOT NULL DEFAULT 'none',
  `discordtag` int(11) NOT NULL DEFAULT -1,
  `discordid` bigint(34) NOT NULL DEFAULT 0,
  `dcsetup` int(10) NOT NULL DEFAULT 0,
  `task1` int(10) NOT NULL DEFAULT 0,
  `task2` int(10) NOT NULL DEFAULT 0,
  `task3` int(10) NOT NULL DEFAULT 0,
  `task4` int(10) NOT NULL DEFAULT 0,
  `task5` int(10) NOT NULL DEFAULT 0,
  `claimed1` int(10) NOT NULL DEFAULT 0,
  `claimed2` int(10) NOT NULL DEFAULT 0,
  `claimed3` int(10) NOT NULL DEFAULT 0,
  `claimed4` int(10) NOT NULL DEFAULT 0,
  `claimed5` int(10) NOT NULL DEFAULT 0,
  `facemask` int(10) DEFAULT 0,
  `fmtime` int(10) DEFAULT 0,
  `srfine` int(10) DEFAULT 0,
  `brfine` int(10) DEFAULT 0,
  `idfine` int(10) DEFAULT 0,
  `ipfine` int(10) DEFAULT 0,
  `pifine` int(10) DEFAULT 0,
  `ring1` int(10) DEFAULT 0,
  `ring2` int(10) DEFAULT 0,
  `ring3` int(10) DEFAULT 0,
  `pendrive` int(10) DEFAULT 0,
  `laptop` int(10) DEFAULT 0,
  `c4bomb` int(10) DEFAULT 0,
  `robcard` int(10) DEFAULT 0,
  `robocard` int(10) DEFAULT 0,
  `medkit` int(10) DEFAULT 0,
  `repairkit` int(10) DEFAULT 0,
  `bandage` int(10) DEFAULT 0,
  `gold` int(11) DEFAULT 11,
  `suicase` int(10) DEFAULT 0,
  `refund` int(10) DEFAULT 0,
  `bizcard` int(10) DEFAULT 0,
  `housecard` int(10) DEFAULT 0,
  `normalcarcard` int(10) DEFAULT 0,
  `normalbikecard` int(10) DEFAULT 0,
  `sportvehcard` int(10) DEFAULT 0,
  `rarevehcard` int(10) DEFAULT 0,
  `Ammo1` int(12) DEFAULT 0,
  `Ammo2` int(12) DEFAULT 0,
  `Ammo3` int(12) DEFAULT 0,
  `Ammo4` int(12) DEFAULT 0,
  `Ammo5` int(12) DEFAULT 0,
  `Ammo6` int(12) DEFAULT 0,
  `Ammo7` int(12) DEFAULT 0,
  `Ammo8` int(12) DEFAULT 0,
  `Ammo9` int(12) DEFAULT 0,
  `Ammo10` int(12) DEFAULT 0,
  `Ammo11` int(12) DEFAULT 0,
  `Ammo12` int(12) DEFAULT 0,
  `Ammo13` int(12) DEFAULT 0,
  `Gun1` int(12) DEFAULT 0,
  `Gun2` int(12) DEFAULT 0,
  `Gun3` int(12) DEFAULT 0,
  `Gun4` int(12) DEFAULT 0,
  `Gun5` int(13) DEFAULT 0,
  `Gun6` int(10) DEFAULT 0,
  `Gun7` int(12) DEFAULT 0,
  `Gun8` int(12) DEFAULT 0,
  `Gun9` int(12) DEFAULT 0,
  `Gun10` int(12) DEFAULT 0,
  `Gun11` int(12) DEFAULT 0,
  `Gun12` int(12) DEFAULT 0,
  `Gun13` int(13) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`) VALUES
(1, 'Simon_Josh', '8A8BE425D6C12BBEE490B5FF401BAE3AC3C67770B846A8E2600DDD83ED27FCD8167EF820621BC80B3663A4D7828EDB90783BBAF45688161F644F18539C019354', '2023-01-11 22:44:03', '2023-06-09 07:28:14', '127.0.0.1', 0, 1, 21, 23, 0, 0, 0, 1126.13, -1378.08, 15.866, 1129.13, -1379.59, 14.281, 348.153, 0, 0, 12250, 325378, 0, 3, 43, 45, 55, 9, 'None', 0, 231, 0, 0, 0, 0, 0, 53.5, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '5050', '5050', 14, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 15, 0, 0, 1, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 55, 116, 41, 96, 0, 0, 0, 24, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'RJRYT', 7873, 770988400047947796, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(2, 'Cruz_Annan', 'E8CFC3AF8ED78E1EC838B1ACE0CD6682D0B4347C349088D306EC8B2390514E59860730EA9F75B9C796C1366B0D4351BC6CF151617D460FAC77E5D5E607298199', '2023-01-12 01:15:44', '2023-05-17 22:32:49', '127.0.0.1', 0, 1, 13, 33, 0, 0, 0, 835.979, -18.689, 64.211, 832.951, -15.153, 63.514, 38.282, 0, 0, 13000, 856589, 0, 1, 22, 3, 16, 9, 'None', 0, 248, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '2255', '2255', 12, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 6, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 82, 103, 76, 43, 0, 0, 0, 18, 0, 'broker', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, '!         BO$$', 2548, 610513919601279005, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 'Dark_Devil', '613747FC633A08C3EB3491A2872E6BAA6B68C4CD84BE4540B59695C4E2CA2FC5E7248E02541C744EE8D6023728E460C3EE35C35E6E53AFC3DD402E4203E01B8A', '2023-01-12 01:40:52', '2023-01-26 07:51:00', '42.106.180.243', 0, 1, 21, 299, 0, 0, 0, 1478.73, -1673.41, 14.511, 1476.77, -1670.57, 13.323, 5.316, 0, 0, 13000, 2000, 0, 1, 0, 29, 0, 9, 'None', 0, 90, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 153, 93, 93, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 'Raju_Annan', 'CC98B44A86905525C672B8542233BFFF673410FB6CC05CB739590FBC0C6674B9F9182D0DF0C1D2F2F9C1C9782337A17CD177285ECA9487EDB24C1B01024044B3', '2023-01-14 06:01:16', '2023-02-01 10:27:01', '59.88.236.117', 0, 1, 22, 0, 0, 0, 0, 1160.46, -1408.68, 13.564, 1163.68, -1409.91, 13.418, 128.911, 0, 0, 13000, 298477, 0, 1, 5, 28, 5, 7, 'JOKER', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '633240', '0', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 28, 147, 27, 97, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'ðŸ…¹ðŸ…¾ðŸ…ºðŸ…´ðŸ†', 1110, 876415222523523072, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 'Mr_Dinkan', '2F9959B230A44678DD2DC29F037BA1159F233AA9AB183CE3A0678EAAE002E5AA6F27F47144A1A4365116D3DB1B58EC47896623B92D85CB2F191705DAF11858B8', '2023-01-14 16:47:20', '2023-04-06 10:50:31', '103.175.136.44', 0, 1, 15, 299, 0, 0, 0, 1246.78, -1388.29, 14.884, 1243.86, -1386.58, 13.372, 59.335, 0, 0, 13000, 2000, 0, 1, 0, 12, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '968185', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1681356847, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 96, 111, 94, 11, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A.GFX', 1376, 706362611113000982, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6, 'Professor_Dinkan', '2F9959B230A44678DD2DC29F037BA1159F233AA9AB183CE3A0678EAAE002E5AA6F27F47144A1A4365116D3DB1B58EC47896623B92D85CB2F191705DAF11858B8', '2023-01-16 16:07:52', '2023-05-16 15:37:59', '103.175.137.6', 0, 1, 18, 2, 0, 0, 0, 81.045, -1630.85, 12.75, 81.131, -1627.44, 11.39, 79.666, 0, 0, 13000, 5465, 27782, 1, 7, 78, 7, 6, 'NCRPBOT', 0, 92, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '517970', '0', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Starlord_Ak', 'chumma', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 82, 17, 42, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 'Henry_Fok', '0D1854DA8492764B8FD54CAA6DDF05B27B4C9369E4D9A831CE26FA559010E6CEEDE75A193D9E929AA585E545BB4CE8D7C9486693768AE8F93E1913AD10FC2061', '2023-01-17 15:57:37', '2023-05-17 01:18:30', '103.154.37.72', 0, 1, 30, 299, 0, 0, 0, 1131.88, -1672.32, 14.83, 1134.44, -1674.77, 13.754, 228.134, 0, 0, 12700, 532704, 0, 2, 9, 34, 13, 7, 'HENRY', 0, 90, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '520436', '9076', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 6, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Cruz_Annan', 'PO', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 9, 93, 99, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1760785750, 1, 0, '!       Ragnar â˜®', 5021, 750937913646121074, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 'Devil_Dude', '9DDC04D8E26925584AA005ED40A73728F9B78CB4D3A834025056796058D8E450A2591F46789C2E52125DBD965A470A48BFF5A8D514355E5881C8100B2C0EDC64', '2023-01-17 15:58:36', '2023-05-08 09:44:33', '42.106.190.113', 0, 1, 38, 43, 0, 0, 0, 1269.62, -1381.63, 14.012, 1269.32, -1380.95, 13.365, 87.482, 0, 0, 13000, 237652, 0, 2, 15, 62, 15, 9, 'Shakeela_Rani', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '773212', '3913', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Starlord_Ak', 'chumma', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 7, 100, 7, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'SJN', 7455, 942432210500345906, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(9, 'Ins_Marri', 'F78744319A84E04BFF7229FE09FD6B79707CDE9282DA4E2026E089699489849D0811EEDB25CD0BE8411C911B937E3D9BDB11FC0912676F8CAD3A645CB911D8EB', '2023-01-17 16:00:30', '2023-01-28 06:22:38', '103.99.216.248', 0, 1, 32, 50, 0, 0, 0, 1549.9, -1623.02, 14.354, 1549.09, -1623.85, 13.383, 198.112, 0, 0, 13000, 2009, 0, 1, 5, 45, 5, 1, 'VAZHA', 0, 35, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '434013', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1682615853, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 34, 45, 110, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, 'Angoor_Rawther', '0CE179FDAC8AF580A34C082C1B3090CA4E5E79910CCD8007834F2082D41D3C40821538A6EA5FFDF325F127DE22F679B627132EC6BAAA5BA5FBF7A70230CE0166', '2023-01-17 17:21:55', '2023-04-06 07:15:13', '1.39.76.213', 0, 1, 21, 137, 0, 0, 0, 1269.51, -1415.19, 14.971, 1272.54, -1416.81, 15.013, 180, 0, 0, 13000, 891590, 0, 1, 14, 16, 14, 7, 'MAZHAVIL_BOT', 0, 93, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '311949', '0', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 6, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Cruz_Annan', 'PO', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 126, 97, 76, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'sivajith', 2064, 688061927905296407, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(11, 'Rex_Annan', 'D54C20FAE6955C4D68268DD1DE4188CEB00F01FF20D3D45B043DC9375D3C732A7AE2A786CBC7995A8B2D0850A53ACC8FC6DB9DBBD89864BA55A04D805EA9DACA', '2023-01-17 18:04:12', '2023-01-22 18:08:17', '137.97.75.145', 0, 1, 24, 299, 0, 0, 0, 1209.39, -1408.09, 14.099, 1230.97, -1396.83, 13.118, 306.326, 0, 0, 13000, 2000, 0, 1, 0, 19, 0, 0, 'None', 0, 100, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1674583793, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 104, 77, 91, 64, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ð™‡ð™žð™£ð™žð™­ð™­_ð™­!!ð', 8366, 834666546671386625, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, 'Starlord_Ak', '85498433CB1E61E9DD9BA9E06F60DF1E345C89A3ED89C7AADE8E547CA4003DCBEAF0582A90471FC19748C6622DF94923E91E53D9C211B58CCBD81270D4B8BAAF', '2023-01-20 11:05:06', '2023-04-07 11:09:10', '103.70.197.166', 0, 1, 21, 107, 0, 0, 0, 1528.97, -1677.66, 14.513, 1525.79, -1679.14, 13.383, 115.382, 0, 0, 12700, 1470873, 0, 2, 12, 33, 16, 0, 'None', 3, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '559626', '2349', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 6, 0, -1, 0, 'Nobody', 0, 0, 0, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 97, 100, 97, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1676996204, 1, 0, 'STARLORD_AK', 4148, 706939243850629140, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(13, 'Robin_Tyson', 'FFFE8C2A05038E3745DACBCF86CD97B79D2DDD85D454A14CDC3E84A9DC4BCBC317AB170424290B4B5BBFA289A13EDC0C6A53C9DC7B7CF32EAE4B8D6F46BC4C8A', '2023-01-21 09:06:20', '2023-01-21 09:06:20', '49.37.234.247', 0, 1, 16, 299, 0, 0, 0, 308.142, -1792.95, 6.811, 307.71, -1788.82, 4.923, 2.251, 0, 0, 13000, 2000, 0, 1, 0, 4, 0, 7, 'None', 0, 92, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '486910', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 99, 104, 98, 14, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 'Mr_Abhi', '86D8E18583274512460CAD7E8839D15B2F3783154808DF1D9D97343EA1BFAC832E7931388235AC79C7B105BF5F6A7657C2F136347CAEBB6B644A922E0CCD670B', '2023-01-22 14:38:05', '2023-01-22 14:38:05', '27.63.194.135', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, 'Antony_Op', 'ACEA89E87D32CD36D4E924CA5A328EA44EC0E84B4F8BD7463BC4D36B2912CF3694A2213143085483A15F3BB0C751135E17D3439A369C06B8175387A41CAAAB49', '2023-01-22 14:40:28', '2023-04-11 05:01:07', '106.216.134.124', 0, 1, 21, 128, 0, 0, 0, 1458.74, -1699.84, 13.253, 1462.15, -1699.53, 13.355, 267.786, 0, 0, 12700, 294166, 0, 2, 9, 8, 13, 0, 'None', 0, 125, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '495752', '7043', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 2, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 91, 56, 86, 93, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1683211715, 1, 0, 'WIZAop', 3357, 751689043833782373, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(16, 'Moro_Exe', '294860D6F86A2D45C7EF98EC9836F70F29F4930A1B0C155E73C6C70320622C89B8FE97FA1A260CEF24EF94B85B5357A6E6ED90BCF0782DF9615F74D80E865878', '2023-01-22 14:47:30', '2023-01-24 11:32:58', '157.44.202.21', 0, 1, 24, 132, 0, 0, 0, 2512.2, -1250.86, 39.196, 2509.18, -1249.84, 35.063, 314.802, 0, 0, 13000, 134083, 0, 1, 2, 8, 2, 0, 'None', 0, 75, 98, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '268671', '4370', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1675045365, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 6, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 73, 25, 65, 65, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1675338147, 1, 0, '!        á´á´Ê€á´   </>', 5555, 969082691477729330, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(17, 'Pangaya_Suran', 'AC9C7DD318E9D14BFF35CC4274570907CC8E0B2D85940F2C783F15A29D2B1C9488DA450FBF70C52D42943137F75C683F82DD97C193668CC73CD0CAB800F777C1', '2023-01-22 14:48:37', '2023-01-22 14:48:37', '103.94.138.142', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '!                      TRYZON', 5080, 790152845173194752, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(18, 'Ml_Mathen', '7FA5F7D2237671FC46AB979F5559C3CDD5527A539902C5DF464EAF6FD4CAA3602F8E0029CC37347DDD4AE42CBF74F075FE94A1ABAF9ECD44C348C3F15ADC6D3D', '2023-01-22 14:51:51', '2023-05-16 13:04:42', '106.197.25.248', 0, 1, 21, 97, 0, 0, 0, 2256.79, -1726.95, 14.863, 2260.08, -1727.12, 13.547, 46.747, 0, 0, 12700, 127707, 0, 2, 4, 59, 8, 0, 'None', 0, 19, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '284218', '9443', 11, -1, 3, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 163, 86, 43, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'MATHEN', 1272, 927115580278964226, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(19, 'Thu_Nder', '134B02BD6D2215DC7F0FA6A1B9B395B7C743FFF22BE9AE4B1F324BA97BF857AA389CF0DCE3C7C13B1D15DBA4400A21E1EE49A22F9988515376B8AA3A9E126A6D', '2023-01-22 15:05:21', '2023-01-26 15:08:26', '103.169.215.73', 0, 1, 16, 299, 0, 0, 0, 1156.53, -1387.16, 14.525, 1159.98, -1387.22, 13.715, 265.563, 0, 0, 13000, 2000, 0, 1, 0, 18, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '226533', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1675010789, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 51, 92, 31, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ðšƒð™·ðš„ð™½ð™³ð™´ðš', 979, 734062333168713729, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(20, 'Memo_Exe', '72099A28E2A267478D8445BFDC021031FD132713E331321F213D8C645BEA1971B5D8B3B504752C1C6ACE042FD3AAA7FAF02F54745E6067E43C634E628E046BF6', '2023-01-22 15:34:16', '2023-01-24 12:52:20', '42.104.145.122', 0, 1, 16, 137, 0, 0, 0, 1230.92, -1371.37, 13.905, 1227.33, -1374.97, 12.987, 139.708, 0, 0, 13000, 2000, 0, 1, 0, 25, 0, 0, 'None', 0, 90, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '598182', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1675006637, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 6, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 151, 89, 81, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'PROFESSOR', 9033, 1021402824459952169, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(21, 'Daniel_Alexander', '38BFD68E6539896217014A8DA166EC0D387B4DB8A8B91DFA121ABD5318AA56769C6F704F2F8DDBC8B60444D724F3B791FD78E1A4F99DCD3E555FC9EB0D989E02', '2023-01-22 16:52:06', '2023-05-12 23:05:35', '42.106.181.14', 0, 1, 22, 287, 0, 0, 0, 1493.35, -1702.61, 14.152, 1496.8, -1702.72, 13.355, 247.931, 0, 0, 12250, 628075, 0, 3, 3, 19, 15, 0, 'None', 0, 93, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '461038', '9681', 15, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 1, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 59, 14, 67, 71, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1706277821, 1, 0, 'DRAGON GAMING', 1072, 732916886668312578, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(22, 'Bellari_Raja', '30AA7167E109A911615F84582C34915CE5EE47EA386DF076D5D5AA58847D3A153EB4E940FBFB19E63E2060E00488C5C19E7FCBFBC1C325D8F46BD3F876D5C362', '2023-01-23 01:39:06', '2023-01-23 01:39:06', '45.115.91.80', 0, 1, 88, 299, 0, 0, 0, 1133.42, -1369.75, 14.573, 1133.46, -1370.1, 13.984, 171.274, 0, 0, 13000, 2000, 0, 1, 0, 3, 0, 0, 'None', 0, 83, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '230953', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1675129315, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 99, 12, 99, 52, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dude</>', 8133, 872785981126881281, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(24, 'Khalil_Ibrahim', 'E4721EBC76706C40B6264E0A92CE6464CFA0151D74263334B963938A3281641D4CAA4F19BB9C3A538157511C6FD258AE82837302E3BAF7F1FAFA7DC0FB9AC949', '2023-01-23 11:54:13', '2023-01-23 11:54:13', '1.39.75.84', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '!               Ê™á´œÊŸÊŸá´‡á´›.', 8888, 984286900384833626, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(25, 'Babz_Abraham', 'E10C0FADA08BA73AEEBFD9DCB84A4DFC24749B8C99C9086AD5BEC35721E45485C6F636F03DC0556E66F4865D39F9E3DEC7CB74C0877A42EE99A3E1ED1958A085', '2023-01-23 13:49:19', '2023-01-23 13:49:19', '49.15.195.47', 0, 1, 29, 299, 0, 0, 0, 1222.16, -1400.78, 14.523, 1225.46, -1401.91, 13.137, 207.301, 0, 0, 13000, 4999, 0, 1, 0, 11, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '768098', '11494', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1681357090, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 156, 95, 16, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'Abin', 6273, 849686036627456110, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(26, 'Sound_Toma', 'FB3EB786597E9BF475A119ACE5D1BFE7DF364AD8F2E47D339F2658A35C509F0192499F689FDAB1886D8111B101C5E0670241B7ADC893468BBFC236C03912F97F', '2023-01-23 16:16:23', '2023-01-26 16:52:46', '103.183.82.131', 0, 1, 19, 299, 0, 0, 0, 2231.53, 985.588, 89.24, 2230.99, 987.734, 85.938, 91.662, 0, 0, 13000, 2001, 0, 1, 1, 33, 1, 0, 'None', 0, 62, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '445840', '0', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1675096563, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 48, 6, 2146.39, -1688.76, 15.086, 140.671, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 78, 65, 71, 35, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'Sound Toma ðŸ™‚', 9412, 795180079385804810, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(27, 'Ag_Binshad', 'CCE08BBA3F2E3C029CD257104B06D4B075772D5F514CF1B7789506F9A69D53C51464881D2C18445AB290553B302F67A24B1C69E3E737A46215DEAF43517E4960', '2023-01-23 17:14:36', '2023-01-23 17:14:36', '152.58.203.240', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ð™±ð™·ðšŠð™¶ðšŠðšƒðš‘_ðš', 590, 821036939515396176, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(28, 'Draken_Scythe', '6F5ED6F3DC4533E18263478F7D34A9D4CE6B8DA296E183FA4A9173D608765AB90CFFE88B408DD1E9D3576E41F0ECC86628FE8B3BD644501D13CC831641310D7E', '2023-01-23 17:55:29', '2023-01-31 19:04:36', '137.97.89.66', 0, 1, 29, 299, 0, 0, 0, 1221.79, -1376.06, 15.215, 1224.85, -1376.31, 12.987, 100.429, 0, 0, 13000, 2000, 0, 1, 0, 41, 0, 0, 'None', 0, 49, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '953882', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 86, 41, 82, 81, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '!  RaZzâ„¢', 9607, 808354521801031793, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(29, 'Britto_God', 'B95FE7DB015809FEE6F8B958286EBE53F48DC39ED2B45577E5937DA80BC81510AB9CC5862135B25D0F80F945262BA167A31CA736D14895DFDA562D889F55DBDB', '2023-01-24 14:35:29', '2023-04-06 04:08:48', '27.63.233.65', 0, 1, 18, 299, 0, 0, 0, 1220.65, -1376.04, 13.106, 1223.95, -1377.05, 12.987, 280.631, 0, 0, 13000, 2000, 0, 1, 0, 26, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '468796', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 29, 56, 29, 96, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '!     Britto </>', 3975, 910188379625390090, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(30, 'Zayden_Marcus', '0A404EE4BA535600C4F50539F672FC3BAC1A54005E2710F8D6FF5786CA0133A09692ABAB3C0BF197FC5F22DA0876FB5B42BC74F3BF0F5EA6CA1E0B6B649B17A7', '2023-01-24 17:07:47', '2023-04-08 09:13:31', '223.227.114.150', 0, 1, 21, 50, 0, 0, 0, 1234.08, -1374.55, 13.116, 1231.07, -1376.08, 12.987, 136.4, 0, 0, 13000, 2000, 0, 1, 0, 29, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 48, 73, 97, 23, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Adreneâš•', 1, 993485687917658132, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(31, 'Highrange_Vasco', '4AC92BAF8FAE26447D8A17EC8A5FEA25F9D1696F2794C16300002DA0914A26BCFE930860B93B17F9AC1D20EDB4A3E00768FD4797E1496B74278A1447D4808399', '2023-01-25 07:02:30', '2023-05-12 22:56:32', '1.39.107.241', 0, 1, 18, 299, 0, 0, 0, 1207.2, -1315.07, 14.738, 1212.1, -1311.73, 13.562, 316.513, 0, 0, 13000, 2000, 0, 1, 0, 7, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 47, 30, 47, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ð•ð€ð’ð‚ðŽ', 3090, 857197447284260874, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(32, 'Arakkal_Antony', '9A15FE38044477029D4F5EBAE6C0E81BBEF049A4669B41EAA656923D318A752684372547A17B09517D334EBCF1E92A1E1A260697399C366EA560586EB6C00C88', '2023-01-25 14:03:35', '2023-01-25 14:03:35', '61.3.162.10', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Antony_4444', 8695, 819069058183987240, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(33, 'Eren_Yeager', '42C027F788EA93A0C51F994793DFA5D8DEBB7707214D295754EBED32A9C284F34477791585A698A2FD3E4C554302125FAEA7B695D12C5E9A6843534CD304FE4A', '2023-01-26 05:24:30', '2023-01-27 12:49:25', '27.63.192.145', 0, 1, 24, 299, 0, 0, 0, 2221.25, 988.525, 12.144, 2221.59, 988.188, 10.82, 173.768, 0, 0, 13000, 2001, 0, 1, 1, 47, 1, 0, 'None', 0, 80, 0, 0, 0, 1, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '950853', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1675318151, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 121, 30, 121, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'hydra', 8374, 941230479615606844, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`) VALUES
(34, 'Ikru_Wyne', '4677A3F08464FD31E23BF3354E95125C600B694044074215DA3B0B005244938794BD160D9E7DEFF34F06185BF9A6B316EBC2D9B31B5AD0CB3DC941092BC174CC', '2023-01-26 06:00:14', '2023-01-26 06:00:14', '103.179.197.150', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '!           Ikru Wyne', 844, 876334888045936650, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(35, 'Lsd_Saleo', '3FF7FC960E19130350DE76D9675C27FBB65BB013525767C2642E8D271E50A63FB98FE7DD06AA57AFCBEC16D1BA0FD8AF09B0915796AF0108F5CDB3FE17579B3B', '2023-01-26 08:12:45', '2023-01-26 08:43:26', '150.129.101.244', 0, 1, 18, 299, 0, 0, 0, 1358.56, -1282.47, 14.792, 1363.55, -1279.89, 13.114, 207.104, 0, 0, 13000, 2000, 0, 1, 0, 9, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '632839', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1675327175, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 161, 97, 111, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kannanmon', 6805, 795321868092964874, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(36, 'Blacks_Mon', '95CB451E379749041C63A36E4990E31F78A54B4EFE3FCD043EF1F3A012F13FA0F660BB1F8724DCCCCEAEA98658AC1B3CFA23F501E3F94C3AB8BB6FC435351092', '2023-01-27 06:04:22', '2023-01-27 06:04:22', '117.204.112.195', 0, 1, 17, 23, 0, 0, 0, 1244.69, -1301.26, 18.999, 1243, -1299.04, 16.284, 344.617, 0, 0, 13000, 2000, 0, 1, 0, 7, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '336641', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1675405197, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 73, 97, 23, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blacks', 7060, 779548612358963280, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(37, 'Abhi_Annan', '21D5CB651222C347EA1284C0ACF162000B4D3E34766F0D00312E3480F633088822809B6A54BA7EDFA17E8FCB5713F8912EE3A218DD98D88C38BBF611B1B1ED2B', '2023-01-28 01:59:22', '2023-01-30 12:48:51', '42.106.189.241', 0, 1, 20, 23, 0, 0, 0, 1147.08, -1386.45, 14.732, 1148.67, -1387.6, 13.838, 243.085, 0, 0, 13000, 2004, 0, 1, 4, 31, 4, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '846472', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1675478077, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 32, 161, 10, 21, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'abhiraj', 6754, 1033259924056178688, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(38, 'Jonathan_Luker', '899B76161701A4111B36CBADD0D168E896F1E97D22B4F470331293B9D9BCE5FD6A338B64BFD640B8D78EF3A465047886527E1C250D587CA7693F46D27AE8721A', '2023-01-28 18:10:56', '2023-01-29 05:51:21', '27.59.215.21', 0, 1, 20, 299, 0, 0, 0, 1365.07, -1281.39, 14.561, 1363.65, -1279.4, 13.547, 63.749, 0, 3000078, 13000, 2001, 0, 1, 1, 1, 1, 0, 'None', 0, 97, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '897122', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1675535542, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 26, 96, 16, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'Jonathan_luker', 8299, 1068949155877228554, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(39, 'Jerry_Op', 'DE07B980A05F60A475CACEEA8C8D6676B85C81959812FCE0CF25C30457FD7289541B863A5F938F57D6C11D35326FC214CAD27DB3F1D00032AA30C1B731BF7F85', '2023-01-29 05:36:52', '2023-05-16 13:11:51', '152.58.218.92', 0, 1, 23, 292, 0, 0, 0, 1094.04, -1400.12, 15.787, 1090.62, -1399.89, 14.621, 188.133, 0, 0, 13000, 83668, 37123, 1, 3, 27, 3, 7, 'None', 0, 60, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '285578', '3571', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 60, 44, 48, 84, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'JERRY', 7803, 782921371901755412, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40, 'Larry_Scofield', 'A5175ACC82550469825F9351A20CA06DFDE5FFDB0D951F09F4FCA974B3C99873EA4FB89CFA9CA6A780CEC2EC4FB0147BD586B1B7EEDF2F59DCD20ADA5A0AA7E3', '2023-01-29 09:44:41', '2023-01-29 09:44:41', '117.230.37.23', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(41, 'Dotz_Sir', '310CB2B38ED6C8C24BB9BC7BC65AA6322D577C79A0DD3E8A5887BC6347FBF0C6EAD1EB291441FAB096EE47784CF391C768642FA2F0E48499700BDA2F540259D9', '2023-02-02 01:46:02', '2023-02-02 01:46:02', '42.107.193.51', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dotz', 9103, 965477332745855016, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(42, 'Malak_Steve', '8EE2883FE1D0E03D0AE8680A8EDF7B0F43DAE7E4A8C303BD54C1E842747B28D138AB04355F7B05033085CC34D7D59AA8929AAAF4E9A231FAB33A6B2B2639DC36', '2023-04-06 03:42:21', '2023-04-06 03:42:21', '137.97.71.44', 0, 1, 20, 18, 0, 0, 0, 1212.29, -1383.35, 14.105, 1207.85, -1385.9, 12.813, 77.244, 0, 0, 13000, 2000, 0, 1, 0, 8, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1681357808, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 154, 97, 104, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '!          STEVE', 3517, 952197815688380456, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(43, 'Maari_Ins', '20C9BB89CCD0BFCB879E82BB63E52238378F797F758F05E68639ABC998F09F063A95A2790CCE5078A876A7E8141334EA6DE94229AE42605DC9952F75133C89E1', '2023-04-06 03:42:46', '2023-04-06 10:55:02', '103.210.40.231', 0, 1, 35, 46, 0, 0, 0, -296.23, -878.976, 47.889, -271.403, -895.373, 45.027, 66.676, 0, 0, 13000, 100336, 0, 1, 1, 8, 1, 0, 'None', 0, 80, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '935491', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1681357785, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 78, 4, 72, 104, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'INS', 2601, 820658422692839486, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(44, 'Terror_Jimbru', '2D7B95D229565271F6EA2411D15C4CAAFE3543A84B1D590282C361C3F7A95D488DDE3F0BAA6DC4340D3E83949592031F75068726E367BB2BF792BECB4263236C', '2023-04-06 04:58:51', '2023-04-06 04:58:51', '49.15.138.204', 0, 1, 17, 299, 0, 0, 0, 204.386, -169.086, 1001.22, 204.386, -168.459, 1000.52, 0, 14, 3000099, 13000, 2000, 0, 1, 0, 5, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1681363185, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 161, 29, 31, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'IG TERROR', 4451, 860066205784080424, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(46, 'Pothan_Vaava', '4925DA7DA7A56260BAF1C37925A8FA24E46AD8B107DCD21F44E39E4751BAE1304FC70DE7ACB847FFA96126BB372DE005F5320F1EDE6F9DF07C7D53F9C160F022', '2023-04-06 10:35:38', '2023-04-29 17:17:39', '106.200.89.146', 0, 1, 20, 177, 0, 0, 0, 1555.09, -1676.65, 17.17, 1552.97, -1675.57, 16.195, 74.881, 0, 0, 13000, 152361, 0, 1, 1, 77, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '896194', '8900', 12, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 60, 52, 110, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'Fujitora', 7520, 872751204566990859, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(47, 'Derick_Abraham', '268A7D07456B62951E4B1DD7AD6D17E2AB854E0089480250C10623B53BAF1B1FE31F8DB63855BFD98A9F53D7E2F8C0C5A5AA0607045A6B7748B272BAC792DA01', '2023-04-06 12:36:17', '2023-04-06 12:36:17', '49.37.233.102', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Derick', 2125, 1055545529699938386, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(48, 'Chekuthan_Lazar', 'EC7A79AC90B926A040DEB5E3601C9BF4EA7FF2EB421AE2B683F1EAE4C2E822D500B9559E4E18833546BCAEC3937F3689C545A4ADC46AE5759BE4714C07E9B258', '2023-04-06 14:59:01', '2023-05-09 08:44:07', '103.140.16.47', 0, 1, 21, 299, 0, 0, 0, 1253.02, -1302.73, 14.038, 1249.76, -1303.48, 13.38, 102.927, 0, 0, 13000, 99000, 0, 1, 0, 59, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '344922', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 28, 47, 28, 127, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ï¼¤ï½…ï½–ï½‰ï½Œ.ï¼ª ðŸ‘º', 8822, 833296381547511811, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(49, 'Theeppori_Akku', '2F9959B230A44678DD2DC29F037BA1159F233AA9AB183CE3A0678EAAE002E5AA6F27F47144A1A4365116D3DB1B58EC47896623B92D85CB2F191705DAF11858B8', '2023-04-08 09:14:59', '2023-04-08 09:14:59', '111.92.17.213', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Theeppori_Akku', 3417, 970213610313900042, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(50, 'dev_sanjai', '107189D68F0C1A90B9FD4725536437B779068F3E20AA46239BAC0AEAA8BBEC5526E88C3BBB6C5305E3281463F5BBD3E721812829CB85A57C5A02C49C4F323AC7', '2023-04-22 06:11:31', '2023-04-22 06:11:31', '106.196.22.243', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(51, 'Keerikkadan_Jose', '1C1E765B88DB29524915C2C5A58896AF6B443E6C98A3084C9694C578E9D488532C0688B73FAA8B024881D5F126987F5A3275FCD8FE6F4BA79A8D9074379BEAEA', '2023-04-26 17:29:28', '2023-05-18 11:50:22', '152.58.201.222', 0, 1, 22, 23, 0, 0, 0, -1864.57, -1611.04, 22.675, -1864.6, -1607.6, 21.758, 29.006, 0, 0, 13000, 12134, 744, 1, 2, 21, 2, 0, 'None', 0, 70, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '532323', '8486', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 12, 48, 88, 0, 0, 0, 0, 10242, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'Gokul', 6568, 843147053047349259, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(52, 'God_Thug', 'F8C4DCCF59FAE4A5027238E45F9B9EAD4B4303CDDF29189E0ACB6065F3D3989E381B3AA4FDDD1D157ED58883CDBA9C9B870A22C21723C5DE211DD3FDEC161546', '2023-04-27 08:26:15', '2023-04-27 08:26:15', '27.62.53.193', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(53, 'Mishal_Rahman', 'DD60FAEB6021D74164ED922434FAFBC4BE924003BA51134250DFC2D90484974676126B67FE40EFF6E79C553E167A7CE3EF2EE003721FCC6C4A6FB3C2999D2A84', '2023-05-02 16:37:28', '2023-05-02 16:37:28', '103.147.209.176', 0, 1, 19, 299, 0, 0, 0, 2347.41, 2144.88, 11.444, 2347.65, 2148.12, 10.681, 347.349, 0, 0, 13000, 2000, 0, 1, 0, 10, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1683631867, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 114, 96, 104, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mishal_10', 5413, 970564396680110090, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(54, 'itx_affuu', '8EB75CAD321DE94EE9A89BF46B8BC3F388F98BE60F8ED8D2589C72240DD363D10DD2608E2E186520D9B73CA11A8EBF3C15FA9AB3720B3ECFCFFAFA67016FCDF1', '2023-05-03 23:46:21', '2023-05-03 23:46:21', '49.204.13.28', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(55, 'Mr_Spydy', '2F9959B230A44678DD2DC29F037BA1159F233AA9AB183CE3A0678EAAE002E5AA6F27F47144A1A4365116D3DB1B58EC47896623B92D85CB2F191705DAF11858B8', '2023-05-04 17:23:14', '2023-05-04 17:23:14', '43.229.88.50', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'shanin', 4099, 1088240705438228564, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(56, 'smit_sdvt', '9C2CA0B2E6687625616DD6AF1D8A28E4DA8247AD51505BFC8C3899337574FF503AAFB920181E1664DE5E95BE3C70FCFA0334C6A697FE0016F476A855B50AE4D1', '2023-05-05 12:10:33', '2023-05-05 12:10:33', '49.43.43.246', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(57, 'Kevin_Heart', '2B689FD512021EE8914F06FA42187799A6DB5E30554251AE8FC72AE3368E35C191E99F1E530E305DDD654B344048357016A299DC595F8FCA28CE1E7A94A5599C', '2023-05-06 11:20:29', '2023-05-06 11:20:29', '78.100.245.165', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'KEVIN HEART', 2413, 792036793171968042, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(58, 'Tabrej_Carter', 'E66F466E53AA720491EB2DF61A8BE050D3EDF03C5AC39C644C96788A0C27D8167A3EB433CED74402E9F6D3B02BF1E897CA8471430E846A6AC535A19878397F0B', '2023-05-06 16:43:56', '2023-05-06 16:43:56', '116.206.203.244', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabrej', 523, 703567104346947586, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(59, 'Ramanan_Jocky', 'D2526C24BA5DD344367CCC44791CA4AF12F713907D87E6D972C2318EF704D93A3583B92B4CF7270BBDB009745E94A9BBBAFC9CA4905648EF212BF98C37E4CF75', '2023-05-07 16:26:12', '2023-05-08 10:32:38', '202.164.138.251', 0, 1, 88, 124, 0, 0, 0, 640.286, -107.805, -76.81, 642.119, -108.949, -78.914, 135.626, 1, 1, 13000, 6995, 0, 1, 0, 43, 0, 0, 'None', 0, 98, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '715240', '11518', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1684062076, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 85, 86, 80, 36, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'spidey', 5536, 894815210353852486, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(60, 'Sarak_Annan', 'B1016867552F4C3F5608CA7DF4876A54F7B57826EE7F9993BC64BD499155D370AE333FC9102F483A7907A994A626C9774D5940781D18309C5EE7011B1893F2A7', '2023-05-07 17:13:13', '2023-05-12 21:31:53', '27.63.235.107', 0, 1, 22, 290, 0, 0, 0, 1209.41, -1346.8, 14.212, 1208.48, -1345.7, 13.403, 281.738, 0, 0, 13000, 102001, 0, 1, 0, 71, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '830365', '4773', 12, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1684064725, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43, 45, 91, 65, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1686499485, 1, 0, 'Sulthan_Carloz', 6175, 948857273277644820, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(61, 'Niko_Patrick', '727E35DC3641F15169F05FC38613DD9E92AC6D13CF53192C86CC8B5A4B5C04515D7D42EEAAC0A8AAC58BD7B74259D80EEC198526E983DD7F35D6274057B730DD', '2023-05-10 03:02:22', '2023-05-10 03:02:22', '94.174.110.61', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(62, 'Vicky_Kgm', 'BCC396099B4EA2198056AC7100A9C8036469C31D0D738CA737C7E004D99683A98FC10B913C64A5240AD417A3506B57C431C4E2B700894882210490433BD20F9E', '2023-05-12 10:44:09', '2023-05-12 10:44:09', '42.104.148.51', 0, 1, 33, 299, 0, 0, 0, 1215.8, -1317.44, 16.535, 1219.23, -1313.07, 15.912, 229.996, 0, 0, 13000, 2000, 0, 1, 0, 10, 0, 0, 'None', 0, 95, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '954732', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1684486480, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 127, 96, 117, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ð—©ð—¶ð—°ð—¸ð˜†', 278, 837750200993972295, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(63, 'Bilal_Bilu', '6536938E4513A86AAA9C0D5EDD78D3F00D30AA556D11F0D4267A8AB22D2513269CB151FC6D1BDB2FF8C92459E93E3F2F3331398B72C121A26DE0F6178DF69070', '2023-05-12 22:58:48', '2023-05-12 22:58:48', '27.59.228.126', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'L0veðŸ¦‹', 9848, 882598863536545862, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(64, 'Theja_Bhai', '6017F3C80AF6CA82F3F3E79489C556BEFB31864C05481A50205D2245194B057A027F1497186F64F075A7A9F182B8A26F710AE9ADB8355CE6679061BE8C1E66F2', '2023-05-12 23:01:30', '2023-05-12 23:01:30', '182.69.64.91', 0, 1, 25, 46, 0, 0, 0, 1131.92, -1371.59, 14.662, 1132.91, -1370.04, 13.984, 317.991, 6, 3000106, 13000, 2000, 0, 1, 0, 5, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1684517892, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 99, 111, 98, 21, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'MADHAV', 9269, 721943490497478696, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(65, 'Black_Venom', 'FD9D94340DBD72C11B37EBB0D2A19B4D05E00FD78E4E2CE8923B9EA3A54E900DF181CFB112A8A73228D1F3551680E2AD9701A4FCFB248FA7FA77B95180628BB2', '2023-05-14 23:27:20', '2023-05-14 23:27:20', '116.68.73.238', 0, 1, 27, 299, 0, 0, 0, 910.134, -1379.92, 14.899, 911.773, -1384.69, 13.514, 199.567, 0, 0, 13000, 2000, 0, 1, 0, 10, 0, 0, 'None', 0, 77, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 104, 96, 94, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Black_Venom', 7888, 703188049877794817, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(66, 'Roxl_Kgm', '79B2CD07C5BD4B336FD3B7A81304E99A5EA1B40A97F2CEA389A6D0D039392084CFA7C337E381D7C835B91697644D54A81924F63A2C2AA630714FB89ACB0460A6', '2023-05-15 14:44:54', '2023-05-15 14:44:54', '27.61.43.62', 0, 1, 25, 299, 0, 0, 0, 1133.61, -1376.48, 15.813, 1135.66, -1379.03, 14.281, 194.811, 0, 0, 13000, 2000, 0, 1, 0, 2, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '142491', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1684760413, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 154, 99, 24, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'R O X L', 5717, 765771216304341024, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(67, 'Sm_Toman', 'B40F7315EB7674E521F015FF6290DF5FD93D327581803E9F4F21D0B79F30FF7EFA5144BA594964CCC2062490475A0419D8E556E7A5A95F07DC8D2C01442159C7', '2023-05-16 09:45:51', '2023-05-16 12:59:14', '117.216.91.49', 0, 1, 23, 299, 0, 0, 0, 975.403, -676.035, 122.773, 974.573, -677.208, 121.976, 323.712, 0, 0, 13000, 2000, 0, 1, 0, 14, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1684827282, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 96, 133, 94, 33, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sm_Miles & Miles Pc', 3561, 1100282444474761236, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`) VALUES
(68, 'Sm_Neelakandan', '31DD9C9CB5AE083D570B01ABD129E742C036EDCAC7F732ECF6E9969141513812DE138CA06B772EDE7C53A6D4ED7FE578AE7A207AF6ED4B054A6D8F0B76B24205', '2023-05-16 12:01:01', '2023-05-16 12:01:01', '157.44.187.176', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'NAZCO PC', 3079, 1003307079584448512, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(69, 'Sm_Gulan', 'A0A0B7D55625F573BE8657811473FDB7780DD9DC5476D176C0DDC5439C0811509681F2DE4E81FE94E2F728B1331DFA24F29918D46C1AE523DD11C488E6A94E72', '2023-05-16 13:30:55', '2023-05-16 13:30:55', '117.230.185.137', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ã— G U L A N Ã—', 4963, 1097496701566206044, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(70, 'Henry_Scofield', 'FB5682A846F448380AA106933611BAD3728D52AAD50192D16E1F7C7E1AD8322594C3C4322AF6689801805D55AF36958DA5C8990E5FCEAFA24DA7A506B432FAFF', '2023-05-17 02:28:24', '2023-05-17 02:28:24', '42.106.181.7', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(71, 'God_Madx', 'FB5682A846F448380AA106933611BAD3728D52AAD50192D16E1F7C7E1AD8322594C3C4322AF6689801805D55AF36958DA5C8990E5FCEAFA24DA7A506B432FAFF', '2023-05-17 02:33:38', '2023-05-17 02:33:38', '42.106.181.7', 0, 1, 18, 101, 0, 0, 0, 1358.85, -1290.82, 14.466, 1360.12, -1287.66, 13.315, 155.77, 0, 0, 13000, 2000, 0, 1, 0, 11, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '501296', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 136, 96, 126, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Há´‡É´Ê€ySá´„á´êœ°Éªá´‡ÊŸá´…', 6774, 1065984503266426921, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(72, 'troy_brian', '8815D344F3DC1FBAD1D16BC77D21FD74783F3546B13CD6800D84BEEBCE618BB7EBEB2E5669E7654EABCE4938211CB4AFDA6AC9848B58B68278AAC6B9A9C4ED4C', '2023-05-18 02:59:12', '2023-05-18 02:59:12', '197.156.137.166', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(73, 'No_Kratoz', '32395F46887F358FE21EB5DE18EB7052FAFB924A665ADD238B4EBA7F3CDC945F344C3143D3EB678D9BEB8197E1054553427B7736221C490852B61F5D647645DA', '2023-05-18 09:54:46', '2023-05-18 09:54:46', '111.92.81.222', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `vehicles`
--

CREATE TABLE `vehicles` (
  `id` int(10) NOT NULL,
  `ownerid` int(10) DEFAULT 0,
  `owner` varchar(24) DEFAULT 'Nobody',
  `modelid` smallint(3) DEFAULT 0,
  `price` int(10) DEFAULT 0,
  `tickets` int(10) DEFAULT 0,
  `locked` tinyint(1) DEFAULT 0,
  `dlock` tinyint(1) DEFAULT 0,
  `dlocked` tinyint(1) DEFAULT 0,
  `plate` varchar(32) DEFAULT 'None',
  `fuel` tinyint(3) DEFAULT 100,
  `health` float DEFAULT 1000,
  `pos_x` float DEFAULT 0,
  `pos_y` float DEFAULT 0,
  `pos_z` float DEFAULT 0,
  `pos_a` float DEFAULT 0,
  `color1` smallint(3) DEFAULT 0,
  `color2` smallint(3) DEFAULT 0,
  `paintjob` smallint(3) DEFAULT -1,
  `interior` tinyint(2) DEFAULT 0,
  `world` int(10) DEFAULT 0,
  `neon` smallint(5) DEFAULT 0,
  `neonenabled` tinyint(1) DEFAULT 0,
  `trunk` tinyint(1) DEFAULT 0,
  `gpsSystem` tinyint(1) DEFAULT 0,
  `lockSystem` tinyint(1) DEFAULT 0,
  `mod_1` smallint(4) DEFAULT 0,
  `mod_2` smallint(4) DEFAULT 0,
  `mod_3` smallint(4) DEFAULT 0,
  `mod_4` smallint(4) DEFAULT 0,
  `mod_5` smallint(4) DEFAULT 0,
  `mod_6` smallint(4) DEFAULT 0,
  `mod_7` smallint(4) DEFAULT 0,
  `mod_8` smallint(4) DEFAULT 0,
  `mod_9` smallint(4) DEFAULT 0,
  `mod_10` smallint(4) DEFAULT 0,
  `mod_11` smallint(4) DEFAULT 0,
  `mod_12` smallint(4) DEFAULT 0,
  `mod_13` smallint(4) DEFAULT 0,
  `mod_14` smallint(4) DEFAULT 0,
  `cash` int(10) DEFAULT 0,
  `materials` int(10) DEFAULT 0,
  `pot` int(10) DEFAULT 0,
  `crack` int(10) DEFAULT 0,
  `meth` int(10) DEFAULT 0,
  `painkillers` int(10) DEFAULT 0,
  `weapon_1` tinyint(2) DEFAULT 0,
  `weapon_2` tinyint(2) DEFAULT 0,
  `weapon_3` tinyint(2) DEFAULT 0,
  `ammo_1` smallint(5) DEFAULT 0,
  `ammo_2` smallint(5) DEFAULT 0,
  `ammo_3` smallint(5) DEFAULT 0,
  `gangid` tinyint(2) DEFAULT -1,
  `factiontype` tinyint(2) DEFAULT 0,
  `vippackage` tinyint(2) NOT NULL DEFAULT 0,
  `job` tinyint(2) DEFAULT -1,
  `respawndelay` int(10) DEFAULT 0,
  `pistolammo` smallint(5) DEFAULT 0,
  `shotgunammo` smallint(5) DEFAULT 0,
  `smgammo` smallint(5) DEFAULT 0,
  `arammo` smallint(5) DEFAULT 0,
  `rifleammo` smallint(5) DEFAULT 0,
  `hpammo` smallint(5) DEFAULT 0,
  `poisonammo` smallint(5) DEFAULT 0,
  `fmjammo` smallint(5) DEFAULT 0,
  `registered` int(11) NOT NULL DEFAULT 0,
  `siren` tinyint(2) DEFAULT 0,
  `rank` tinyint(3) DEFAULT 0,
  `alarm` int(11) NOT NULL DEFAULT 0,
  `impounded` tinyint(1) NOT NULL DEFAULT 0,
  `broken` tinyint(1) DEFAULT 0,
  `burger` int(10) DEFAULT 0,
  `gascan` int(10) DEFAULT 0,
  `repairkit` int(10) DEFAULT 0,
  `water` int(10) DEFAULT 0,
  `milk` int(10) DEFAULT 0,
  `pizza` int(10) DEFAULT 0,
  `pistol` int(10) DEFAULT 0,
  `dirtycash` int(10) DEFAULT 0,
  `pistol_ammo` int(10) NOT NULL DEFAULT 0,
  `brake1` int(10) DEFAULT 0,
  `brake2` int(10) DEFAULT 0,
  `brake3` int(10) DEFAULT 0,
  `engineup` int(10) DEFAULT 0,
  `methveh` int(10) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vehicles`
--

INSERT INTO `vehicles` (`id`, `ownerid`, `owner`, `modelid`, `price`, `tickets`, `locked`, `dlock`, `dlocked`, `plate`, `fuel`, `health`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `color1`, `color2`, `paintjob`, `interior`, `world`, `neon`, `neonenabled`, `trunk`, `gpsSystem`, `lockSystem`, `mod_1`, `mod_2`, `mod_3`, `mod_4`, `mod_5`, `mod_6`, `mod_7`, `mod_8`, `mod_9`, `mod_10`, `mod_11`, `mod_12`, `mod_13`, `mod_14`, `cash`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `weapon_1`, `weapon_2`, `weapon_3`, `ammo_1`, `ammo_2`, `ammo_3`, `gangid`, `factiontype`, `vippackage`, `job`, `respawndelay`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `registered`, `siren`, `rank`, `alarm`, `impounded`, `broken`, `burger`, `gascan`, `repairkit`, `water`, `milk`, `pizza`, `pistol`, `dirtycash`, `pistol_ammo`, `brake1`, `brake2`, `brake3`, `engineup`, `methveh`) VALUES
(2, 6, 'Professor_Dinkan', 521, 0, 0, 0, 0, 0, 'None', 69, 651.564, 1137.52, -1390.76, 13.156, 271.297, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 2, 'Cruz_Annan', 521, 0, 0, 0, 0, 0, 'None', 87, 967, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 7, 'Henry_Fok', 521, 0, 0, 0, 0, 0, 'None', 83, 688.371, 1216.15, -1408.71, 12.76, 338.332, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 8, 'Devil_Dude', 521, 0, 0, 1, 0, 0, 'None', 57, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 4, 'Raju_Annan', 521, 0, 0, 0, 0, 0, 'None', 90, 960.109, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(9, 8, 'Devil_Dude', 468, 150000, 0, 0, 0, 0, 'None', 54, 858, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, 9, 'Ins_Marri', 521, 0, 0, 0, 0, 0, 'None', 47, 859.75, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(11, 10, 'Angoor_Rawther', 521, 0, 0, 0, 0, 0, 'None', 77, 875.501, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, 11, 'Rex_Annan', 521, 0, 0, 0, 0, 0, 'None', 89, 882.759, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(13, 12, 'Starlord_Ak', 521, 0, 0, 0, 0, 0, 'None', 26, 605.996, 2062.19, -1919.92, 13.12, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 15, 'Antony_Op', 521, 0, 0, 0, 0, 0, 'None', 61, 748.509, 1305.25, -1371.39, 13.15, 356.036, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, 18, 'Ml_Mathen', 521, 0, 0, 0, 0, 0, 'None', 66, 633, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(16, 20, 'Memo_Exe', 521, 0, 0, 0, 0, 0, 'None', 99, 969.985, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(17, 19, 'Thu_Nder', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(18, 21, 'Daniel_Alexander', 521, 0, 0, 1, 0, 0, 'None', 99, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(19, 16, 'Moro_Exe', 521, 0, 0, 0, 0, 0, 'None', 87, 653.301, 1235.34, -1375.18, 12.557, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(20, 23, 'Black_Venom', 521, 0, 0, 0, 0, 0, 'None', 59, 837.468, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(21, 26, 'Sound_Toma', 521, 0, 0, 1, 0, 0, 'None', 87, 851.042, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(22, 28, 'Draken_Scythe', 521, 0, 0, 0, 0, 0, 'None', 89, 704.16, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(23, 22, 'Bellari_Raja', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(24, 10, 'Angoor_Rawther', 579, 100, 0, 0, 0, 0, 'None', 95, 949, 557.867, -1283.98, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(25, 21, 'Daniel_Alexander', 562, 100, 0, 1, 0, 0, 'None', 97, 880.785, 557.867, -1283.98, 17.0007, 0, 0, 0, -1, 0, 0, 18652, 1, 3, 1, 1, 1146, 0, 1035, 1041, 0, 1010, 1037, 1083, 0, 1087, 1172, 1148, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(33, 16, 'Moro_Exe', 562, 100, 0, 0, 0, 0, 'None', 96, 696.76, 552.818, -1284.13, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(34, 0, 'Nobody', 482, 0, 0, 0, 0, 0, 'None', 96, 998, 2504.68, -1233.93, 37.45, 182.494, 211, 211, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(35, 0, 'Nobody', 579, 0, 0, 0, 0, 0, 'None', 98, 875.254, 2507.33, -1237.43, 36.727, 253.866, 211, 211, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(36, 0, 'Nobody', 554, 0, 0, 0, 0, 0, 'None', 99, 998.546, 2555.89, -1216.74, 54.051, 289.242, 1, 211, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(37, 0, 'Nobody', 522, 0, 0, 0, 0, 0, 'None', 99, 1000, 2550.99, -1221.45, 51.6, 274.554, 211, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(38, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 99, 1000, 1530.59, -1662.96, 13.104, 13.761, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(39, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 99, 1000, 1565.71, -1630.51, 13.1, 89.459, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 99, 1000, 1553.21, -1628.34, 13.104, 262.868, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(41, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 100, 1000, 1599.36, -1700.06, 5.613, 91.411, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(42, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 100, 1000, 1599.42, -1703.77, 5.612, 90.923, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(43, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 100, 1000, 1594.76, -1709.89, 5.613, 3.384, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(44, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 93, 663.776, -715.766, -1007.12, 74.126, 295.31, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(45, 0, 'Nobody', 427, 0, 0, 0, 0, 0, 'None', 100, 968.67, 1579.42, -1710.79, 6.022, 355.496, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(46, 0, 'Nobody', 427, 0, 0, 0, 0, 0, 'None', 100, 1000, 1574.17, -1709.57, 6.023, 5.724, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(47, 0, 'Nobody', 427, 0, 0, 0, 0, 0, 'None', 100, 1000, 1570.35, -1709.62, 6.022, 1.512, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(48, 0, 'Nobody', 599, 0, 0, 0, 0, 0, 'None', 100, 1000, 1564.68, -1711.78, 6.079, 355.548, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(49, 0, 'Nobody', 599, 0, 0, 0, 0, 0, 'None', 100, 1000, 1559, -1710.16, 6.082, 352.226, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(52, 15, 'Antony_Op', 562, 100, 0, 0, 0, 0, 'None', 75, 842.729, 1412.47, -559.864, 80.008, 163.501, 0, 0, -1, 0, 0, 18649, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1010, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(53, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 99, 1000, -381.786, -1380.38, 22.925, 282.321, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(54, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 98, 917.117, -380.195, -1377.12, 22.916, 276.71, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(55, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 100, 1000, -382.832, -1374.43, 23.123, 275.951, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(56, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 100, 1000, -380.761, -1371.39, 23.084, 277.481, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(57, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 98, 988.129, -383.407, -1368.98, 23.284, 277.532, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(58, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 97, 1000, 2097.87, -1792.82, 12.989, 88.842, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(59, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 100, 1000, 2097.86, -1794.09, 12.989, 86.972, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(60, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 100, 1000, 2097.84, -1795.35, 12.988, 87.803, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(61, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 100, 1000, 2097.76, -1796.67, 12.988, 89.415, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(62, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 100, 1000, 2097.79, -1798.19, 12.99, 86.41, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(63, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 95, 981.463, 2435.18, -2078.61, 13.613, 180.541, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(64, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 100, 1000, 2440.44, -2079.06, 13.615, 179.314, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(65, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 100, 1000, 2445.44, -2079.5, 13.613, 178.023, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(66, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 100, 1000, 2450.42, -2079.5, 13.615, 180, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(67, 29, 'Britto_God', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(68, 0, 'Nobody', 414, 0, 0, 0, 0, 0, 'None', 100, 1000, 2455.87, -2079.44, 13.64, 175.477, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(69, 0, 'Nobody', 414, 0, 0, 0, 0, 0, 'None', 100, 990.037, 2459.7, -2079.9, 13.621, 178.257, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(70, 0, 'Nobody', 414, 0, 0, 0, 0, 0, 'None', 100, 1000, 2429.17, -2105.32, 13.641, 270.137, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(71, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 100, 1000, 2429.36, -2107.68, 13.615, 272.129, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(72, 0, 'Nobody', 452, 0, 0, 0, 0, 0, 'None', 100, 952.402, 192.712, -2017.23, -0.472, 184.888, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(73, 0, 'Nobody', 452, 0, 0, 0, 0, 0, 'None', 94, 930.635, 225.335, -2015.15, -0.51, 177.659, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(74, 0, 'Nobody', 452, 0, 0, 0, 0, 0, 'None', 100, 1000, 219.645, -1996.6, -0.44, 273.775, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(75, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 975.456, 1753.06, -1863.78, 13.355, 182.018, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(76, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1759.25, -1863.61, 13.354, 180, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(77, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1765.5, -1863.68, 13.354, 178.509, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(78, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1770.26, -1863.58, 13.354, 179.342, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(79, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1755.58, -1846.79, 13.357, 178.158, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(80, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1758.94, -1846.96, 13.357, 180.492, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(81, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2170.78, -1977.67, 14.097, 272.483, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(82, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2167.93, -1981.62, 14.109, 273.922, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(83, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2168.85, -1985.3, 14.094, 268.98, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(84, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2192.31, -1995.27, 14.093, 359.024, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(85, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2188.13, -1996.49, 14.098, 358.119, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(86, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 90, 974.044, 249.586, 1396.12, 11.605, 270.713, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(87, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 100, 1000, 248.653, 1420.59, 11.59, 269.788, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(88, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 100, 1000, 281.883, 1424.17, 11.173, 91.508, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(89, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 100, 1000, 281.623, 1440.02, 11.17, 88.778, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(90, 0, 'Nobody', 403, 0, 0, 0, 0, 0, 'None', 94, 1000, 250.892, 1371.78, 11.191, 270.878, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(91, 0, 'Nobody', 403, 0, 0, 0, 0, 0, 'None', 100, 1000, 248.143, 1445.38, 11.193, 271.58, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(92, 9, 'Ins_Marri', 562, 100, 0, 0, 0, 0, 'INS ', 82, 887.839, 1609.48, -1783.27, 13.12, 149.669, 6, 9, 1, 0, 0, 18649, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(93, 30, 'Zayden_Marcus', 521, 0, 0, 0, 0, 0, 'None', 100, 985.635, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(94, 12, 'Starlord_Ak', 599, 0, 0, 0, 0, 0, 'None', 83, 839.102, 1537.05, -1622.31, 13.547, 109.538, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(96, 7, 'Henry_Fok', 562, 100, 0, 0, 0, 0, 'None', 50, 925.275, 1535.75, -1667.51, 13.042, 179.528, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 1146, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(97, 15, 'Antony_Op', 596, 0, 0, 0, 0, 0, 'None', 90, 1000, 1538.93, -1669.86, 13.383, 277.033, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(98, 33, 'Eren_Yeager', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(100, 23, 'Black_Venom', 541, 0, 0, 0, 0, 0, 'None', 99, 1000, 1210.48, -1359.84, 13.369, 3.872, 3, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(101, 33, 'Eren_Yeager', 462, 120000, 0, 1, 0, 0, 'None', 85, 890.699, 557.867, -1283.98, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(102, 35, 'Lsd_Saleo', 521, 0, 0, 0, 0, 0, 'None', 100, 999.974, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(103, 35, 'Lsd_Saleo', 510, 1800, 0, 0, 0, 0, 'None', 100, 1000, 557.867, -1283.98, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(104, 21, 'Daniel_Alexander', 596, 0, 0, 0, 0, 0, 'None', 75, 928.727, 1495.33, -1702.66, 13.355, 291.806, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(106, 21, 'Daniel_Alexander', 523, 0, 0, 1, 0, 0, 'None', 82, 1000, 778.522, -1381.22, 13.705, 355.676, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(107, 15, 'Antony_Op', 523, 0, 0, 0, 0, 0, 'None', 98, 1000, 778.522, -1381.22, 13.705, 355.676, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(108, 12, 'Starlord_Ak', 523, 0, 0, 0, 0, 0, 'None', 99, 1000, 771.725, -1372.66, 13.532, 146.677, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(109, 6, 'Professor_Dinkan', 582, 0, 0, 0, 0, 0, 'None', 100, 997.935, 779.216, -1350.27, 13.542, 352.782, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 3, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(110, 6, 'Professor_Dinkan', 488, 0, 0, 0, 0, 0, 'None', 98, 1000, 777.719, -1360.2, 13.532, 355.365, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 3, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(111, 10, 'Angoor_Rawther', 599, 0, 0, 0, 0, 0, 'None', 100, 1000, 1563.9, -1630.38, 13.589, 182.338, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(113, 10, 'Angoor_Rawther', 523, 0, 0, 0, 0, 0, 'None', 100, 1000, 1563.9, -1630.38, 13.589, 182.338, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(114, 10, 'Angoor_Rawther', 497, 0, 0, 0, 0, 0, 'None', 100, 1000, 1563.9, -1630.38, 13.589, 182.338, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(115, 18, 'Ml_Mathen', 468, 150000, 0, 0, 0, 0, 'None', 15, 927.364, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(116, 36, 'Blacks_Mon', 521, 0, 0, 0, 0, 0, 'None', 100, 996.438, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(117, 37, 'Abhi_Annan', 521, 0, 0, 0, 0, 0, '20000', 0, 443.604, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(118, 38, 'Jonathan_Luker', 521, 0, 0, 0, 0, 0, 'None', 100, 999.58, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(119, 21, 'Daniel_Alexander', 510, 1800, 0, 0, 0, 0, 'None', 100, 776.676, 552.818, -1284.13, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(124, 4, 'Raju_Annan', 550, 0, 0, 1, 0, 0, 'None', 49, 927.745, 1334.26, -1441.96, 13.535, 39.663, 2, 4, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(125, 4, 'Raju_Annan', 510, 1800, 0, 0, 0, 0, 'None', 100, 1000, 552.818, -1284.13, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(126, 1, 'Simon_Josh', 587, 700000, 0, 0, 0, 0, 'rjryt', 41, 498.969, 192.514, -1594.35, 13.982, 215.574, 122, 3, -1, 0, 0, 18652, 1, 3, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(127, 2, 'Cruz_Annan', 560, 0, 0, 0, 0, 0, 'None', 74, 547.118, 1229.73, -1377.25, 12.987, 281.36, 3, 2, -1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(128, 5, 'Mr_Dinkan', 521, 0, 0, 0, 0, 0, 'None', 81, 913.607, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(129, 25, 'Babz_Abraham', 521, 0, 0, 0, 0, 0, 'None', 96, 972.134, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(130, 43, 'Maari_Ins', 521, 0, 0, 0, 0, 0, 'None', 87, 911.272, 0, 2, 0, 0, 2, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(131, 42, 'Malak_Steve', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(132, 0, 'Nobody', 525, 0, 0, 0, 0, 0, 'None', 100, 1000, 1611.25, -1785.39, 13.372, 177.649, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(133, 0, 'Nobody', 525, 0, 0, 0, 0, 0, 'None', 100, 1000, 1607.63, -1784.23, 13.369, 175.943, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(134, 0, 'Nobody', 525, 0, 0, 0, 0, 0, 'None', 100, 1000, 1604.47, -1783.27, 13.355, 182.114, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(135, 0, 'Nobody', 463, 0, 0, 0, 0, 0, 'None', 100, 1000, 1611.99, -1807.06, 13.022, 1.716, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(136, 0, 'Nobody', 463, 0, 0, 0, 0, 0, 'None', 100, 1000, 1608.71, -1806.65, 13.005, 1.716, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(137, 44, 'Terror_Jimbru', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(138, 39, 'Jerry_Op', 521, 0, 0, 0, 0, 0, 'None', 80, 618.518, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(139, 46, 'Pothan_Vaava', 521, 0, 0, 0, 0, 0, 'None', 60, 867, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(140, 46, 'Pothan_Vaava', 510, 1800, 0, 0, 0, 0, 'None', 100, 916.038, 557.867, -1283.98, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(141, 48, 'Chekuthan_Lazar', 521, 0, 0, 0, 0, 0, 'None', 68, 794.765, 1228.4, -1379.67, 12.551, 83.512, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(142, 21, 'Daniel_Alexander', 521, 0, 0, 0, 0, 0, 'None', 98, 930.945, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(143, 23, 'Black_Venom', 518, 1800000, 0, 0, 0, 0, 'None', 100, 1000, 552.818, -1284.13, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(144, 23, 'Black_Venom', 562, 4500000, 0, 0, 0, 0, 'None', 98, 922.257, 552.818, -1284.13, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(145, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 100, 1000, 282.363, 1426.33, 11.172, 95.017, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(146, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 100, 1000, 281.424, 1421.68, 11.158, 93.315, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(147, 51, 'Keerikkadan_Jose', 521, 0, 0, 0, 0, 0, 'None', 5, 251, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(149, 1, 'Simon_Josh', 522, 0, 0, 0, 0, 0, 'None', 100, 1000, 1254.04, -1275.66, 13.549, 94.126, 9, 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(150, 1, 'Simon_Josh', 560, 0, 0, 0, 0, 0, 'None', 100, 1000, 1254.04, -1275.66, 13.549, 94.126, 14, 3, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(153, 1, 'Simon_Josh', 470, 0, 0, 0, 0, 0, 'None', 100, 1000, 1138.39, -1418.3, 13.62, 185.685, 4, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(154, 1, 'Simon_Josh', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 363.271, -1678.84, 32.413, 182.192, 3, 4, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(155, 53, 'Mishal_Rahman', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(156, 59, 'Ramanan_Jocky', 521, 0, 0, 0, 0, 0, 'None', 79, 887.743, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(157, 60, 'Sarak_Annan', 521, 0, 0, 0, 0, 0, 'None', 73, 817.061, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(158, 62, 'Vicky_Kgm', 521, 0, 0, 0, 0, 0, 'None', 98, 980.733, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(159, 64, 'Theja_Bhai', 521, 0, 0, 0, 0, 0, 'None', 91, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(160, 51, 'Keerikkadan_Jose', 587, 0, 0, 0, 0, 0, 'None', 79, 842.072, 1216.85, -1269.81, 13.554, 135.898, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(161, 66, 'Roxl_Kgm', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(162, 67, 'Sm_Toman', 521, 0, 0, 0, 0, 0, 'None', 86, 931.469, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `vendorID` int(12) NOT NULL,
  `vendorModel` int(12) DEFAULT 980,
  `vendorPosX` float DEFAULT 0,
  `vendorPosY` float DEFAULT 0,
  `vendorPosZ` float DEFAULT 0,
  `vendorInterior` int(12) DEFAULT 0,
  `vendorWorld` int(12) DEFAULT 0,
  `vendorAngle` int(12) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` int(10) NOT NULL,
  `multiple` int(10) NOT NULL DEFAULT 1,
  `type` int(10) NOT NULL DEFAULT 0,
  `code` int(12) NOT NULL DEFAULT 0,
  `Coupon` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `count` int(10) NOT NULL DEFAULT 0,
  `owner` int(12) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `multiple`, `type`, `code`, `Coupon`, `count`, `owner`) VALUES
(1, 5, 11, 0, 'NCRPV7', 0, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anticheat_settings`
--
ALTER TABLE `anticheat_settings`
  ADD UNIQUE KEY `ac_code` (`ac_code`);

--
-- Indexes for table `atms`
--
ALTER TABLE `atms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bans`
--
ALTER TABLE `bans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `businesses`
--
ALTER TABLE `businesses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `carstorage`
--
ALTER TABLE `carstorage`
  ADD PRIMARY KEY (`itemID`);

--
-- Indexes for table `changes`
--
ALTER TABLE `changes`
  ADD UNIQUE KEY `slot` (`slot`);

--
-- Indexes for table `charges`
--
ALTER TABLE `charges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `clothing`
--
ALTER TABLE `clothing`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `divisions`
--
ALTER TABLE `divisions`
  ADD UNIQUE KEY `id` (`id`,`divisionid`);

--
-- Indexes for table `dropped`
--
ALTER TABLE `dropped`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `entrances`
--
ALTER TABLE `entrances`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `factiongarage`
--
ALTER TABLE `factiongarage`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `factionlockers`
--
ALTER TABLE `factionlockers`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `factionpay`
--
ALTER TABLE `factionpay`
  ADD UNIQUE KEY `id` (`id`,`rank`);

--
-- Indexes for table `factionranks`
--
ALTER TABLE `factionranks`
  ADD UNIQUE KEY `id` (`id`,`rank`);

--
-- Indexes for table `factions`
--
ALTER TABLE `factions`
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `factionskins`
--
ALTER TABLE `factionskins`
  ADD UNIQUE KEY `id` (`id`,`slot`);

--
-- Indexes for table `flags`
--
ALTER TABLE `flags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `furniture`
--
ALTER TABLE `furniture`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ganggarage`
--
ALTER TABLE `ganggarage`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gangranks`
--
ALTER TABLE `gangranks`
  ADD UNIQUE KEY `id` (`id`,`rank`);

--
-- Indexes for table `gangs`
--
ALTER TABLE `gangs`
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `gangskins`
--
ALTER TABLE `gangskins`
  ADD UNIQUE KEY `id` (`id`,`slot`);

--
-- Indexes for table `garages`
--
ALTER TABLE `garages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gasstation`
--
ALTER TABLE `gasstation`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gates`
--
ALTER TABLE `gates`
  ADD PRIMARY KEY (`gateID`);

--
-- Indexes for table `heists`
--
ALTER TABLE `heists`
  ADD PRIMARY KEY (`hID`);

--
-- Indexes for table `houses`
--
ALTER TABLE `houses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `insta_msgs`
--
ALTER TABLE `insta_msgs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`invID`);

--
-- Indexes for table `jobgarage`
--
ALTER TABLE `jobgarage`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kills`
--
ALTER TABLE `kills`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `landobjects`
--
ALTER TABLE `landobjects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lands`
--
ALTER TABLE `lands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_admin`
--
ALTER TABLE `log_admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_bans`
--
ALTER TABLE `log_bans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_cheat`
--
ALTER TABLE `log_cheat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_contracts`
--
ALTER TABLE `log_contracts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_faction`
--
ALTER TABLE `log_faction`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_gang`
--
ALTER TABLE `log_gang`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_give`
--
ALTER TABLE `log_give`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_namechanges`
--
ALTER TABLE `log_namechanges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_property`
--
ALTER TABLE `log_property`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_punishments`
--
ALTER TABLE `log_punishments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_referrals`
--
ALTER TABLE `log_referrals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_vip`
--
ALTER TABLE `log_vip`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `muthuklocker`
--
ALTER TABLE `muthuklocker`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `object`
--
ALTER TABLE `object`
  ADD PRIMARY KEY (`mobjID`);

--
-- Indexes for table `olx_ad`
--
ALTER TABLE `olx_ad`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Phone`
--
ALTER TABLE `Phone`
  ADD PRIMARY KEY (`pID`),
  ADD UNIQUE KEY `pUser` (`pUser`);

--
-- Indexes for table `phonebook`
--
ALTER TABLE `phonebook`
  ADD UNIQUE KEY `number` (`number`);

--
-- Indexes for table `phone_contacts`
--
ALTER TABLE `phone_contacts`
  ADD PRIMARY KEY (`contact_id`);

--
-- Indexes for table `points`
--
ALTER TABLE `points`
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `publicgarage`
--
ALTER TABLE `publicgarage`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `server_info`
--
ALTER TABLE `server_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shots`
--
ALTER TABLE `shots`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `speedcameras`
--
ALTER TABLE `speedcameras`
  ADD PRIMARY KEY (`speedID`);

--
-- Indexes for table `texts`
--
ALTER TABLE `texts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `turfs`
--
ALTER TABLE `turfs`
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `UsedVoucher`
--
ALTER TABLE `UsedVoucher`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`uid`);

--
-- Indexes for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`vendorID`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `atms`
--
ALTER TABLE `atms`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `bans`
--
ALTER TABLE `bans`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `businesses`
--
ALTER TABLE `businesses`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT for table `carstorage`
--
ALTER TABLE `carstorage`
  MODIFY `itemID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=621;

--
-- AUTO_INCREMENT for table `charges`
--
ALTER TABLE `charges`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `clothing`
--
ALTER TABLE `clothing`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=234;

--
-- AUTO_INCREMENT for table `dropped`
--
ALTER TABLE `dropped`
  MODIFY `ID` int(12) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entrances`
--
ALTER TABLE `entrances`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=386;

--
-- AUTO_INCREMENT for table `factiongarage`
--
ALTER TABLE `factiongarage`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `factionlockers`
--
ALTER TABLE `factionlockers`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `flags`
--
ALTER TABLE `flags`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `furniture`
--
ALTER TABLE `furniture`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `ganggarage`
--
ALTER TABLE `ganggarage`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `garages`
--
ALTER TABLE `garages`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `gasstation`
--
ALTER TABLE `gasstation`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `gates`
--
ALTER TABLE `gates`
  MODIFY `gateID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=191;

--
-- AUTO_INCREMENT for table `heists`
--
ALTER TABLE `heists`
  MODIFY `hID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `houses`
--
ALTER TABLE `houses`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `insta_msgs`
--
ALTER TABLE `insta_msgs`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `invID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=360;

--
-- AUTO_INCREMENT for table `jobgarage`
--
ALTER TABLE `jobgarage`
  MODIFY `id` tinyint(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `kills`
--
ALTER TABLE `kills`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- AUTO_INCREMENT for table `landobjects`
--
ALTER TABLE `landobjects`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lands`
--
ALTER TABLE `lands`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `log_admin`
--
ALTER TABLE `log_admin`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=262;

--
-- AUTO_INCREMENT for table `log_bans`
--
ALTER TABLE `log_bans`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `log_cheat`
--
ALTER TABLE `log_cheat`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- AUTO_INCREMENT for table `log_contracts`
--
ALTER TABLE `log_contracts`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_faction`
--
ALTER TABLE `log_faction`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `log_gang`
--
ALTER TABLE `log_gang`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `log_give`
--
ALTER TABLE `log_give`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `log_namechanges`
--
ALTER TABLE `log_namechanges`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `log_property`
--
ALTER TABLE `log_property`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `log_punishments`
--
ALTER TABLE `log_punishments`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `log_referrals`
--
ALTER TABLE `log_referrals`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_vip`
--
ALTER TABLE `log_vip`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `muthuklocker`
--
ALTER TABLE `muthuklocker`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `object`
--
ALTER TABLE `object`
  MODIFY `mobjID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `olx_ad`
--
ALTER TABLE `olx_ad`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `Phone`
--
ALTER TABLE `Phone`
  MODIFY `pID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `phone_contacts`
--
ALTER TABLE `phone_contacts`
  MODIFY `contact_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `publicgarage`
--
ALTER TABLE `publicgarage`
  MODIFY `id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `server_info`
--
ALTER TABLE `server_info`
  MODIFY `id` int(6) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `shots`
--
ALTER TABLE `shots`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `speedcameras`
--
ALTER TABLE `speedcameras`
  MODIFY `speedID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `texts`
--
ALTER TABLE `texts`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `UsedVoucher`
--
ALTER TABLE `UsedVoucher`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `uid` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `vehicles`
--
ALTER TABLE `vehicles`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=163;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `vendorID` int(12) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
