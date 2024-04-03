-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: in4.snhcloud.com
-- Generation Time: Nov 15, 2023 at 02:34 PM
-- Server version: 10.6.12-MariaDB-0ubuntu0.22.04.1
-- PHP Version: 8.1.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `s1038_NCRP`
--

-- --------------------------------------------------------

--
-- Table structure for table `anticheat_settings`
--

CREATE TABLE `anticheat_settings` (
  `ac_code` int(2) NOT NULL,
  `ac_code_trigger_type` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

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
(14, 1274.57, -946.802, 1084.5, 0),
(15, 2228.39, -1714.26, 13.1583, 270),
(17, 1642.3, -1805.89, 13.533, 178.406);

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

--
-- Dumping data for table `bans`
--

INSERT INTO `bans` (`id`, `username`, `ip`, `bannedby`, `date`, `reason`, `permanent`) VALUES
(27, 'luttappi_gm', '49.15.91.151', 'Raju_Bhai', '2023-09-08 14:23:31', 'Boss parnju', 0),
(30, 'Ammukutty_Carlos', '157.44.162.209', 'cruzgaming', '2023-10-09 07:42:27', 'lefted', 0);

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
(76, 1, 'Simon_Josh', 'Burger Shot', 'welcome bro... use /buy to order foods', 4, 20000000, 101, 0, 1696958318, 1419.69, -1623.86, 13.547, -92.653, 363.328, -74.65, 1001.51, 315, 10, 3000076, 0, 0, 123787, 500, 0, NULL, 390, 215, 310, 199, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(78, 2, 'Cruz_Annan', 'Unamed Business', 'Welcome to the business!', 1, 500000000, 0, 0, 1697561136, 1368.57, -1279.94, 13.547, 92.332, 316.287, -169.647, 999.601, 0, 6, 3000078, 0, 0, 1516193, 1980, 0, 0, 30000, 30000, 30000, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(99, 180, 'TG_Mikey', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 10000000, 0, 0, 1696219512, 1286.8, -1329.09, 13.555, 85.767, 204.386, -168.459, 1000.52, 0, 14, 3000099, 0, 0, 51750, 429, 0, NULL, 1000, 500, 800, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(103, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 5000000, 0, 0, 1695216551, 2423.03, -1761.06, 13.539, 80.331, 363.328, -74.65, 1001.51, 315, 10, 3000103, 0, 0, 11990, 500, 0, NULL, 720, 530, 423, 390, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(106, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 0, 20000000, 0, 0, 1697603999, 1133.46, -1370.1, 13.984, 171.274, -27.438, -57.611, 1003.55, 0, 6, 3000106, 0, 0, 1588500, 493, 0, NULL, 5000, 5000, 5000, 4000, 7000, 5000, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(107, 0, 'Nobody', 'TG Food Shop', 'Welcome to TG Food Shop (type  \"/buy\" to purchase', 4, 15000000, 0, 0, 1697043090, 1125.99, -1370.03, 13.984, -171.208, 363.328, -74.65, 1001.51, 315, 10, 3000107, 0, 0, 52750, 177, 0, NULL, 150, 150, 200, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(111, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Gym. /buy to purchase a fighting style.', 3, 5000000, 0, 0, 1697604035, 1073.23, -1384.87, 13.87, 132.111, 773.78, -78.258, 1000.66, 0, 7, 3000111, 0, 0, 10000, 500, 0, NULL, 10000, 10000, 10000, 10000, 10000, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(112, 2, 'Cruz_Annan', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 1000000, 0, 0, 1697604071, 982.449, -1418.34, 13.502, 6.723, 204.386, -168.459, 1000.52, 0, 14, 3000112, 0, 0, 14142, 479, 0, 0, 2500, 2000, 1500, 1200, 1250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(113, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 15000000, 0, 0, 1697604098, 928.517, -1352.89, 13.344, 90.637, 363.328, -74.65, 1001.51, 315, 10, 3000113, 0, 0, 183500, 120, 0, NULL, 500, 500, 250, 250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(114, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Club/Bar (500 Products left). Type /buy to purchase from this business.', 5, 5000000, 0, 0, 1695875234, 1022.45, -1121.42, 23.865, 169.787, 6.016, -31.035, 1003.55, 0, 10, 3000114, 0, 0, 2231, 67, 0, NULL, 500, 638, 466, 277, 977, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(115, 101, 'Mr_Parunth_Vasu', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 0, 17500000, 0, 0, 1697399515, 1000.58, -919.821, 42.328, 98.89, -27.438, -57.611, 1003.55, 0, 6, 3000115, 0, 0, 0, 500, 0, NULL, 10000, 5000, 2500, 3000, 5000, 6000, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(119, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 10000000, 0, 0, 1695875244, 1199.32, -918.629, 43.127, -172.362, 363.328, -74.65, 1001.51, 315, 10, 3000119, 0, 0, 127100, 0, 0, NULL, 300, 250, 300, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(130, 176, 'Tg_Charley', 'TG Tool Shop', 'Welcome To Youtools', 7, 5000000, 350, 0, 1699868801, 1104.78, -1370.06, 13.984, 11.427, 6.016, -31.035, 1003.55, 0, 10, 3000130, 0, 0, 58450, 221, 0, 0, 3500, 2500, 4000, 5000, 3000, 1500, 1500, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(133, 0, 'Nobody', 'TG BAR', 'chill broo weed meth ellaam und', 5, 2000000, 200, 0, 1696820572, 816.327, -1386.09, 13.597, -5.64, 501.869, -68.005, 998.758, 179.612, 11, 3000133, 0, 0, 42800, 172, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(135, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 3000000, 0, 0, 1695875266, 377.262, -1638, 32.891, -10.593, 204.386, -168.459, 1000.52, 0, 14, 3000135, 0, 0, 0, 230, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(136, 0, 'Nobody', 'Unamed Business', '', 7, 5000000, 0, 0, 1695875273, 822.742, -1756.78, 13.655, -69.25, 6.016, -31.035, 1003.55, 0, 10, 3000136, 0, 0, 33000, 307, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(137, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 0, 4000000, 0, 0, 1695875280, 1070.84, -1868.35, 13.547, -88.674, -27.438, -57.611, 1003.55, 0, 6, 3000137, 0, 0, 4000, 496, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(138, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 5000000, 0, 0, 0, 1568.03, -1898.01, 13.561, 152.149, 363.328, -74.65, 1001.51, 315, 10, 3000138, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(139, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 3000000, 0, 0, 0, 2244.5, -1665.6, 15.477, 152.486, 204.386, -168.459, 1000.52, 0, 14, 3000139, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(140, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 5000000, 0, 0, 0, 2354.56, -1511.54, 24, -70.879, 363.328, -74.65, 1001.51, 315, 10, 3000140, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(141, 0, 'Nobody', 'Unamed Business', '', 7, 5000000, 0, 0, 1695875331, 1852.31, -1110.67, 23.828, 72.345, 6.016, -31.035, 1003.55, 0, 10, 3000141, 0, 0, 1000, 499, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(142, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Club/Bar (500 Products left). Type /buy to purchase from this business.', 5, 2000000, 0, 0, 1695875358, 279.74, -1435.35, 13.982, -173.917, 501.869, -68.005, 998.758, 179.612, 11, 3000142, 0, 0, 2000, 498, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(143, 0, 'Nobody', 'Unamed Business', '', 4, 5000000, 0, 0, 0, -154.17, -1912.29, 2.067, 96.371, 363.328, -74.65, 1001.51, 315, 10, 3000143, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(144, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 0, 4000000, 0, 0, 0, 1833.78, -1842.59, 13.578, -104.62, -27.438, -57.611, 1003.55, 0, 6, 3000144, 0, 0, 2000, 498, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(145, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 3000000, 0, 0, 0, 499.624, -1360.67, 16.369, 140.531, 204.386, -168.459, 1000.52, 0, 14, 3000145, 0, 0, 19000, 481, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(146, 0, 'Nobody', 'T&J Restaurant', 'Welcome To T&J Restaurant', 4, 3000000, 250, 0, 1697105064, 1352.31, -1759.25, 13.508, -175.489, 363.328, -74.65, 1001.51, 315, 10, 3000146, 0, 0, 962, 68, 0, NULL, 1, 1, 1, 1, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(140, 42, 'Pachila Seeds', 2328, 45),
(139, 43, 'Pachila Seeds', 2328, 45),
(225, 90, 'M4', 356, 2),
(225, 123, 'Magazine', 2358, 7),
(241, 146, 'Fuel Can', 1650, 90),
(222, 163, 'meth', 3027, 30),
(276, 184, 'baking soda', 19573, 8),
(276, 185, 'muriatic acid', 1644, 8),
(276, 186, 'Ephedrine', 19897, 16),
(267, 192, 'meth', 3027, 65),
(267, 193, 'muriatic acid', 1644, 13),
(267, 194, 'baking soda', 19573, 10),
(267, 195, 'Pachila', 1578, 30),
(275, 199, 'Crack', 2891, 63),
(275, 200, 'PainKillers', 1241, 74),
(275, 201, 'First Aid', 11738, 28),
(275, 202, 'Mask', 11704, 1),
(164, 214, 'Repair Kit', 920, 3),
(164, 215, 'Fuel Can', 1650, 10),
(275, 216, 'Pachila', 1578, 59),
(276, 225, 'M4', 356, 62),
(276, 241, 'Magazine', 2039, 170),
(302, 253, 'white money', 1212, 22000000),
(302, 255, 'Materials', 1279, 3100000),
(302, 260, 'First Aid', 11738, 810),
(302, 261, 'Bandage', 11747, 550),
(302, 262, 'PainKillers', 1241, 220),
(302, 263, 'Repair Kit', 920, 1200),
(302, 264, 'Diamond', 1559, 400),
(302, 269, 'meth', 3027, 750),
(302, 270, 'Crack', 2891, 235),
(302, 271, 'Fuel Can', 1650, 1500),
(302, 275, 'Pachila', 1578, 890),
(276, 278, 'Pachila Seeds', 2328, 50),
(276, 281, 'Materials', 1279, 2000),
(276, 282, 'Shotgun', 349, 1),
(141, 283, 'milk', 19569, 310),
(141, 284, 'pizza', 2702, 150),
(141, 285, 'burger', 2703, 160),
(141, 286, 'Whiskey', 1512, 490),
(141, 287, 'Beer', 1544, 220),
(141, 288, 'Wine', 1517, 80),
(141, 289, 'Sprunk', 1546, 120),
(141, 296, 'muriatic acid', 1644, 250),
(141, 297, 'baking soda', 19573, 250),
(141, 298, 'Ephedrine', 19897, 500),
(141, 299, 'Pachila Seeds', 2328, 500),
(141, 302, 'Knife', 335, 1),
(302, 303, 'Katana', 339, 1);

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
(1, 176, 'Henry_Fok', '2023-09-29 23:06:21', '1'),
(2, 2, 'Theeppori_Akku', '2023-10-23 20:21:36', 'petti'),
(3, 2, 'Theeppori_Akku', '2023-10-23 20:21:37', 'petti'),
(4, 2, 'Theeppori_Akku', '2023-10-23 20:21:38', 'petti');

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
(1, 101, 'Black tinted shades', 19012, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(2, 109, 'Wavy glasses', 19035, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 109, 'Purple watch', 19044, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 77, 'Hiker backpack', 19559, 1, 0, 0.098, -0.052, 0, 2.2, 87.5, -7.7, 1, 1, 1),
(5, 87, 'CjHead', 18963, 2, 0, 0.037, 0.014, -0.174, 0, 89.1, 89.7, 1.083, 1.065, 1),
(6, 87, 'CjHead', 18963, 2, 0, 0, 0, 0.157, 89.7, 72.9, -5.7, 1, 1, 1),
(7, 87, 'Hammer', 18635, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 87, 'Flashlight', 18641, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, 87, 'Bass guitar', 19317, 1, 1, 0, -0.11, 0, 2.5, 57.9, 0, 1, 1, 1),
(12, 87, 'Police radio', 19942, 1, 1, -0.106, 0.183, 0.121, -137.7, 94, 4.7, 1, 1, 1),
(14, 87, 'Orange fedora', 18972, 2, 0, 0.1, 0.037, -0.012, 87.7, 95.5, 0, 0.857, 1.065, 0.978),
(15, 87, 'Blue sunglasses', 19023, 2, 1, 0.092, 0.025, -0.004, 140.1, 90.5, -51.8, 1, 1, 1),
(16, 86, 'Pilot hat', 19520, 2, 0, 0.057, 0.015, 0, 0, 0, 0, 1, 1, 1),
(17, 86, 'Top hat', 19352, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(18, 133, 'Bag of money', 1550, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(19, 133, 'Parachute', 371, 4, 0, -0.245, -0.155, 0.000000004889, -12.3, 89.7, 14.6, 1.168, 1.504, 1.271),
(20, 133, 'Katana', 3028, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(21, 133, 'Katana', 3028, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(23, 127, 'White headphones', 19421, 1, 1, 0.316, 0.078, 0.01, 100.7, -54.4, -84.6, 0.82, 1, 1),
(24, 168, 'Spiralled shades', 19011, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(25, 168, 'Balaclava', 19801, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(26, 164, 'Wave cap', 18927, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(27, 165, 'White cap', 18933, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(28, 173, 'Green tinted shades', 19008, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(29, 173, 'Top hat', 19352, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(30, 168, 'Green sunglasses', 19029, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(33, 176, 'Checkered shades', 19014, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(35, 180, 'Devil mask', 11704, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(36, 180, 'CjHead', 18963, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(37, 180, 'Katana', 3028, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(41, 176, 'Katana', 3028, 1, 1, 0.28, -0.13, 0.11, 0, 55, 180, 1, 1, 1),
(42, 176, 'Katana', 3028, 1, 1, 0.28, -0.12, -0.11, 0, 125, 0, 1, 1, 1),
(43, 176, 'White guitar', 19318, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1),
(44, 2, 'Katana', 3028, 2, 0, -0.202, -0.169, 0.169, 15.5, 58.3, -1.1, 1, 1, 1),
(45, 2, 'Katana', 3028, 2, 0, 0, -0.151, -0.166, 7.3, 99, 156.5, 1, 1, 1),
(46, 176, 'White headphones', 19421, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(50, 176, 'White hockey mask', 19036, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(51, 204, 'Katana', 3028, 1, 0, 0.28, -0.12, -0.11, 0, 125, 0, 1, 1, 1),
(52, 204, 'Katana', 3028, 1, 0, 0.28, -0.12, 0.11, 0, 55, 180, 1, 1, 1),
(53, 204, 'Red sunglasses', 19026, 2, 1, 0.1, 0.04, 0, 90, 90, 0, 1.1, 1.1, 1.2),
(55, 204, 'Fedora', 18639, 2, 1, 0.16, 0.02, 0, 0, 0, 0, 1, 1, 1),
(58, 160, 'Green tinted shades', 19008, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(59, 160, 'Orange fedora', 18972, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(60, 160, 'Cigarette', 19625, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(61, 204, 'Bag of money', 1550, 1, 0, 0, -0.14, 0, 90, 90, 0, 0.9, 0.7, 0.9),
(62, 97, 'Pink sunglasses', 19025, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(63, 97, 'Pink sunglasses', 19025, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(64, 217, 'Plastic black shades', 19017, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(29, 0, NULL, 'NCRP Bank', 1550, 0, 3, 1458.07, -1010.1, 26.844, 169.553, 1386.3, -16.692, 1000.93, 178.825, 0, 4000029, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 52, -256),
(30, 0, NULL, 'Backdoor', 1239, 0, 3, 1904.85, -2432.73, 13.595, 297.746, 1457.99, -1010.19, 26.844, 184.75, 0, 0, 3, 0, 0, 0, 0, 0, 1, 'None', 1, -1, -256),
(50, 0, NULL, 'Crack Lab', 1239, 0, 3, 2352, -1170.67, 28.075, -0.12, 2352.79, -1180.94, 1027.98, 92.316, 5, 4000050, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 12, -256),
(51, 0, NULL, 'Drug House', 1239, 0, 3, 2165.92, -1671.21, 15.073, -135.096, 318.829, 1114.48, 1083.88, 359.864, 5, 4000051, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 24, -256),
(61, 0, NULL, 'Church', 1239, 1, 3, -1989.35, 1118.06, 54.469, -80.52, 0, 0, 0, 0, 0, 4000061, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(69, 0, NULL, 'Church', 1239, 1, 3, -2482.06, 2406.68, 17.109, 127.284, 298.653, -1338.36, 53.442, 217.312, 0, 4000069, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(70, 0, NULL, 'Crack Factory', 1239, 0, 3, 412.019, -1729.02, 9.285, -4.595, 2204.4, 1552.29, 1008.72, 93.624, 1, 4000070, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 23, -256),
(71, 0, NULL, 'Casino', 19320, 0, 3, 2019.32, 1007.7, 10.82, -93.893, 2019.06, 1018.16, 996.875, 96.725, 10, 4000071, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 25, -256),
(72, 0, NULL, 'Casino', 19132, 0, 3, 2196.96, 1677.06, 12.367, 87.258, 1133.34, -15.827, 1000.68, 5.975, 12, 4000072, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 25, -256),
(75, 859, 'RJR_YT', 'mapicon', 19300, 1, 3, 2143.31, -2263.31, 13.298, 138.512, 0, 0, 0, 0, 0, 4000075, 0, 0, 0, 0, 0, 0, 0, 'None', 0, 23, -256),
(108, 0, 'Nobody', 'Staff Headquarters', 1239, 0, 3, 1653.94, -1654.76, 22.516, 177.394, 1298.99, -797.007, 1084.01, 0.034, 5, 4000108, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(115, 0, NULL, 'CHURCH', 1239, 1, 3, 1720.47, -1740.93, 13.547, 170.388, -2029.07, 1019.36, 1418.5, 89.606, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(130, 0, NULL, 'LS NEWS DEPARTMENT', 19132, 0, 3, 648.408, -1357.32, 13.563, 85.323, -192.48, 1345.3, 1500.98, 197.17, 18, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 47, -256),
(142, 0, 'Nobody', 'REST HOUSE', 1239, 0, 3, 1764.77, -1342.71, 15.757, 158.199, 2215.66, -1150.64, 1025.8, 75.453, 15, 4000142, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 21, 591330047),
(143, 0, 'Nobody', 'LOS SANTOS GOVERNMENT', 19133, 0, 4, 327.066, -1512.88, 36.033, -125.883, 389.983, 173.606, 1008.38, 84.661, 3, 4000143, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 39, -256),
(145, 0, NULL, 'AIRPORT', 1239, 0, 3, 131.12, -68.053, 1.578, 38.532, 1629, -2237.75, 13.515, 171.489, 0, 4000145, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(148, 0, NULL, 'ROOFTOP', 1239, 0, 1, 1243.97, -1297.69, 1061.14, 356.348, 1163.6, -1342.9, 26.616, 358.257, 0, 0, 18, 1000, 0, 2, 0, 0, 1, 'None', 1, -1, -256),
(157, 0, NULL, 'ROOFTOP 1', 1239, 0, 3, 1240.72, -1293.2, 1061.15, 260.322, 1161.38, -1330.02, 31.498, 175.708, 0, 4000157, 18, 1000, 0, 2, 0, 0, 1, 'None', 1, -1, -256),
(173, 0, 'Nobody', 'JEWELRY', 1239, 0, 3, 476.609, -1498.95, 20.483, 271.248, 195.447, 1851.81, 994.373, 63.085, 1, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 56, -256),
(182, 0, NULL, 'Allsaints Hospital', 19132, 0, 5, 1172.08, -1322.97, 15.401, 87.591, 1266.47, -1291.82, 1061.15, 307.011, 18, 1000, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 22, -256),
(187, 0, NULL, 'FOUR DRAGON CASINO', 1239, 0, 3, 2695.25, -1704.56, 11.844, 58.974, 2019.06, 1018.31, 996.875, 100.623, 10, 4000187, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(229, 0, NULL, 'CLUB', 1239, 0, 3, 1154.96, -1180.96, 32.813, 100.022, -2634.29, 1409.62, 906.461, 102.849, 3, 4000229, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 46, -256),
(256, 0, 'Nobody', 'chill', 2057, 0, 3, -350.097, -1036.13, 59.664, 0.98, 226.301, 1114.05, 1080.99, 276.401, 5, 4000256, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(260, 0, NULL, 'STAR TOWER', 1239, 0, 3, 1570.44, -1337.45, 16.484, -42.838, 1548.34, -1363.77, 326.211, 174.126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 34, -256),
(267, 0, NULL, 'Mafia Boss Headquarters', 1239, 0, 3, 1106.55, -299.664, 74.539, 93.623, 223.272, 1287.08, 1082.14, 167.566, 1, 4000267, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(290, 0, NULL, 'DRUG SELLING', 1239, 0, 3, 2792.91, -1087.86, 31.258, -119.359, 1204.66, -13.852, 1000.92, 199.099, 2, 4000290, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(291, 0, NULL, 'fire exit', 1239, 0, 3, 1220.7, -16.629, 1001.53, -91.676, 2790.35, -1088.8, 94.187, 84.444, 0, 4000291, 2, 4000290, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(299, 0, NULL, 'Exit', 19300, 0, 3, 1266.41, -1291.67, 1061.15, -88.338, 1183.38, -1324.55, 13.573, 268.579, 0, 0, 1, 2, 0, 0, 0, 0, 1, 'None', 0, 0, -256),
(312, 0, NULL, '/getmats', 1279, 0, 3, 588.267, -1527.05, 15.17, 124.987, 0, 0, 0, 0, 0, 4000312, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(316, 0, NULL, '::', 1239, 0, 3, 1836.83, -1683.3, 13.33, -62.017, 2233.95, 1714.31, 1012.38, 165.089, 1, 4000316, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 34, -256),
(318, 0, NULL, 'L V Police Department', 1247, 0, 3, 2286.86, 2432.36, 10.82, 152.484, 246.716, 108.054, 1003.22, 356.253, 10, 4000318, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 20, -256),
(319, 0, NULL, 'BLACKMARKET', 2044, 0, 3, 2814.86, 973.5, 10.75, 183.888, 2140.54, -1173.59, -10.893, 356.145, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 18, -256),
(322, 0, 'Nobody', 'Washmoney', 1212, 0, 1, 1324.03, 286.234, 20.045, 336.574, 2541.89, -1304.31, 1025.07, 273.493, 2, 0, 0, 0, 0, 0, 0, 0, 1, '5858', 1, 46, -256),
(325, 0, NULL, 'light_top', 19300, 0, 3, 151.516, -1946.52, 3.773, 20.66, 154.41, -1951.9, 47.875, 337.754, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'None', 0, 0, -256),
(329, 0, NULL, 'Studio', 1239, 0, 3, -170.394, 1344.47, 1500.98, 270.813, -160.436, 1334.52, 1500.99, 254.138, 18, 4000329, 18, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(330, 0, NULL, 'Bank Third Floor', 1239, 0, 3, -2667.11, 787.807, 1500.97, 76.021, 1667.37, -995.628, 683.691, 354.733, 1, 4000330, 90, 0, 0, 0, 0, 0, 1, 'None', 1, -1, -256),
(331, 0, NULL, '/robbank1', 19605, 1, 3, -2688.01, 815.446, 1500.97, 81.465, 1427.84, 1426.91, 10.969, 273.276, 3, 4000331, 90, 0, 0, 0, 0, 0, 1, 'None', 1, -1, -256),
(332, 0, NULL, 'vault', 1239, 0, 3, 1462.56, 1427.07, 11.109, 92.659, 1921.1, -2442.57, 13.735, 269.86, 3, 4000332, 3, 4000331, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(334, 0, NULL, 'LV Planning Department', 1239, 0, 3, 2412.51, 1124.14, 10.82, 106.823, 390.764, 173.942, 1008.38, 79.524, 3, 4000334, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 30, -256),
(335, 0, NULL, 'LV Hospital', 11738, 0, 3, 1607.12, 1815.25, 10.82, 4.292, -1772.27, -2019.08, 1500.79, 352.579, 90, 4000335, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 22, -256),
(336, 0, NULL, 'lv airport', 19300, 1, 3, 1529.99, 1416.29, 10.43, -38.096, 0, 0, 0, 0, 0, 4000336, 0, 0, 0, 0, 0, 0, 0, 'None', 0, 5, -256),
(338, 0, NULL, 'abhi punda', 1239, 0, 3, 1534.96, -88.961, 19.522, -45.453, 1519.15, -80.172, 26.602, 326.703, 0, 4000338, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(340, 0, NULL, 'PAWNSHOP', 1239, 0, 3, 1163.16, -1489.63, 15.413, -137.711, 81.833, 2496.38, 2001.09, 350.77, 1, 0, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(345, 0, NULL, '.', 19300, 0, 3, 1266.31, -1291.44, 1061.15, 116.341, 1184.08, -1319.03, 13.569, 275.838, 0, 4000345, 1, 1000, 0, 0, 0, 0, 1, 'None', 0, 0, -256),
(348, 0, NULL, 'exit', 1239, 0, 3, 1162.12, -1336.81, 31.5, 5.807, 1148.21, -1342.83, 13.647, 148.67, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(349, 0, NULL, 'top', 1239, 0, 3, 1147.87, -1342.74, 13.638, 174.385, 1161.93, -1336.67, 31.5, 147.259, 0, 4000349, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(351, 0, NULL, 'Bank Second Floor', 1239, 0, 3, 1375.57, -34.882, 1000.93, 1.453, -2693.41, 798.326, 1500.97, 280.694, 90, 4000351, 0, 4000029, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(354, 0, NULL, 'LSPD HELIPAD', 1239, 0, 3, 1524.48, -1677.91, 6.219, -101.341, 1564.91, -1667, 28.396, 176.362, 0, 4000354, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(356, 0, NULL, 'GARAGE', 1239, 0, 3, 1568.69, -1690.65, 5.891, 350.873, 2343.55, 74.34, 1501.99, 352.767, 0, 5000, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(357, 0, NULL, 'GARAGE', 1239, 0, 3, 2340.38, 74.339, 1501.99, 93.768, 1568.61, -1689.98, 6.219, 5.149, 0, 0, 0, 5000, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(366, 0, NULL, 'top', 1239, 0, 3, 282.757, -1615.45, 33.044, -18.123, 279.605, -1619.11, 114.678, 261.634, 0, 4000366, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(375, 21, 'Cruz_Annan', 'boss secondhand shop call 2255', 1239, 0, 3, 2568.48, 1416.31, 11.07, -90.209, 0, 0, 0, 0, 0, 4000375, 0, 0, 7, 0, 0, 0, 0, 'None', 1, 0, -256),
(377, 0, NULL, 'VIP LOUNGE', 19133, 0, 3, 1797.47, -1579.05, 14.086, 283.311, 975.32, -8.705, 1001.15, 64.958, 3, 4000377, 0, 0, 0, 0, 1, 0, 1, 'None', 1, 44, -256),
(384, 0, NULL, 'EMPLOYMENT OFFICE ', 1239, 0, 3, 1289.15, -1271.52, 13.54, -174.728, 1285.81, -1270.22, 13.594, 157.768, 0, 4000384, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 56, -256),
(389, 0, NULL, 'TVA', 1239, 0, 3, 725.602, -1440.45, 13.532, -177.526, 1260.65, -785.72, 1091.91, 71.308, 5, 4000389, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
(390, 0, NULL, 'TG GH', 1239, 0, 3, -2072.05, -859.832, 32.184, 91.485, 887.729, 1918.29, -88.974, 97.896, 2, 4000390, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(391, 97, 'Raju_Annan', 'Raju Builders', 1272, 0, 3, 1286.81, -1308.28, 13.55, -95.014, -2158.47, 643.141, 1052.38, 189.48, 1, 4000391, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(392, 0, NULL, 'material pickup 2', 1239, 0, 3, 2393.72, -2008.41, 13.554, -153.812, 0, 0, 0, 0, 0, 4000392, 0, 0, 7, 0, 0, 0, 0, 'None', 1, -1, -256);

-- --------------------------------------------------------

--
-- Table structure for table `factiongarage`
--

CREATE TABLE `factiongarage` (
  `id` int(10) NOT NULL,
  `faction` int(10) DEFAULT -1,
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

INSERT INTO `factiongarage` (`id`, `faction`, `pos_x`, `pos_y`, `pos_z`, `pos_r`, `pos_a`, `pos_b`, `pos_c`, `pos_d`) VALUES
(1, 2, 1150.93, -1250.79, 14.749, 6.82, 1151.37, -1231.33, 16.739, 187.158),
(2, 1, 1572.94, -1624.9, 13.383, 143.297, 1571.07, -1612.24, 13.383, 80.254),
(3, 4, 1611.31, -1802.2, 13.46, 350.729, 1608.19, -1786.95, 13.415, 17.316),
(4, 3, 778.073, -1362.04, 13.533, 354.471, 778.436, -1350.14, 13.534, 358.945);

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
(1, 1, 2330.07, 88.555, 1502, 0, 5000, 1239, 1, 1, 1, '0', 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 100, 50, 0, 0, 850, 1000, 1500, 2500, 3500, 5000, 0, 0, 0),
(10, 2, 1174.54, -1356.35, 14.303, 0, 0, 1239, 1, 1, 1, '0', 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 100, 50, 0, 0, 850, 1000, 1500, 2500, 3500, 5000, 0, 0, 0),
(11, 4, 1655.89, -1815.38, 13.725, 0, 0, 1239, 1, 1, 1, '0', 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 100, 50, 0, 0, 850, 1000, 1500, 2500, 3500, 5000, 0, 0, 0),
(12, 3, -211.304, 1315.67, 1500.99, 18, 0, 1239, 1, 1, 1, '0', 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 100, 50, 0, 0, 850, 1000, 1500, 2500, 3500, 5000, 0, 0, 0);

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
(4, 1, 20000),
(2, 0, 10000),
(2, 1, 15000),
(2, 2, 25000),
(2, 3, 40000),
(2, 4, 70000),
(2, 5, 100000),
(3, 1, 20000),
(3, 2, 30000),
(3, 3, 50000),
(3, 4, 75000),
(3, 5, 110000),
(4, 0, 15000),
(5, 5, 100000),
(5, 4, 90000),
(5, 3, 70000),
(5, 2, 60000),
(5, 1, 50000),
(5, 0, 40000);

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
(4, 5, 'C.E.O'),
(4, 4, 'Manager '),
(4, 1, 'Junior Mechanic'),
(4, 3, 'Senior Mechanic'),
(4, 2, 'General Mechanic'),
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
(2, 5, 'CHIEF DOCTOR'),
(4, 0, 'Trainee Mechanic'),
(5, 5, 'Prime minister'),
(5, 4, 'President'),
(5, 3, 'Director'),
(5, 2, 'Assistant Director'),
(5, 1, 'Staff'),
(5, 0, 'Trainee '),
(6, 5, 'Chief'),
(6, 4, 'Ass-Chief');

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
(1, 'NCRP POLICE DEPARTMENT', 'Ncrp Police', 'No-one', 1, 1044480, 7, 934.969, 1280.76, 7.726, 0, 0, 3, 2331.15, 94.79, 1502, 0, 5000, 0, 101, 5211653),
(2, 'NCRP MEDICAL DEPARTMENT', 'Ncrp Medic', 'No-one', 2, -1727426560, 6, 1541.68, -1675.15, 13.553, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 'NCRP NEWS', 'Ncrp News', 'No-one', 3, 10066176, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 'NCRP MECHANIC SERVICE', 'Ncrp Mech', 'No-one', 7, 16711680, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 'NCRP GOVERNMENT', 'Ncrp Govt', 'No-one', 4, -65536, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6, 'FBI ', NULL, 'No-one', 6, -1, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(4, 0, 42),
(4, 1, 50),
(4, 2, 268),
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
(3, 4, 147),
(5, 0, 163),
(5, 1, 164),
(2, 4, 70),
(2, 3, 308);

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

--
-- Dumping data for table `furniture`
--

INSERT INTO `furniture` (`id`, `houseid`, `modelid`, `name`, `price`, `pos_x`, `pos_y`, `pos_z`, `rot_x`, `rot_y`, `rot_z`, `interior`, `world`, `door_opened`, `door_locked`) VALUES
(26, 13, 14532, 'TV on wheels', 250, 1171.38, -423.159, 1234.86, 0, 0, -48.11, 9, 1000013, 0, 0),
(29, 13, 19786, 'Large LCD television', 1000, 1174.22, -423.847, 1235.67, 0, 0, 179.707, 9, 1000013, 0, 0),
(31, 13, 1709, 'Ultra wide beige couch', 2000, 1170.97, -420.167, 1233.59, 0, 0, 0.281, 9, 1000013, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `ganggarage`
--

CREATE TABLE `ganggarage` (
  `id` int(10) NOT NULL,
  `gangid` int(10) DEFAULT -1,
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

INSERT INTO `ganggarage` (`id`, `gangid`, `pos_x`, `pos_y`, `pos_z`, `pos_r`, `pos_a`, `pos_b`, `pos_c`, `pos_d`) VALUES
(8, 1, 701.328, -1437.56, 13.539, 273.266, 739.599, -1440, 13.539, 189.763),
(9, 2, -2083.56, -917.127, 32.176, 108.469, -2065.33, -898.573, 32.184, 241.991),
(10, 1, 722.127, -1421.08, 22.07, 266.34, 730.604, -1463.48, 22.441, 112.077);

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
(1, 6, 'LEADER'),
(1, 5, 'CO-LEADER'),
(1, 4, 'HITMAN'),
(1, 3, 'HARDWORKER'),
(1, 2, 'FIGHTER'),
(1, 1, 'GRINDER'),
(1, 0, 'THARA'),
(2, 6, 'LEADER'),
(2, 5, 'COLEADER'),
(2, 4, 'WARRIOR'),
(2, 3, 'shooter');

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
(1, 'TVA', 'None', 'Mr_Parunth_Vasu', -16777216, 0, 1, 122, 10, 1266.41, -785.77, 1091.91, 5, 4000389, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1),
(2, 'TG', 'None', 'Tg_David', -1727987968, 0, 1, 507, 10, 882.913, 1897.66, -93.899, 2, 4000390, 0, 0, 0, 47, 0, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1);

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
(1, 0, 240),
(1, 1, 186),
(2, 0, 261);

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

--
-- Dumping data for table `garages`
--

INSERT INTO `garages` (`id`, `ownerid`, `owner`, `type`, `price`, `locked`, `timestamp`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `exit_x`, `exit_y`, `exit_z`, `exit_a`, `world`) VALUES
(77, 180, 'TG_Mikey', 2, 9500000, 0, 1696218814, 1515.39, -695.145, 94.75, 84.6, 1518.37, -695.427, 94.75, -95.4, 2000077),
(78, 101, 'Mr_Parunth_Vasu', 2, 9500000, 0, 1697400089, 853.293, -1527.84, 13.096, 262.628, 854.69, -1512.31, 13.153, 260.775, 2000078);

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
(3, 617.289, -1510.88, 14.954, 139.461, 4953, 100, 0, 0, 0, 0, 0, -1078468, 'The State', 0),
(4, 1944.5, -1772.27, 13.391, 186.085, 4912, 88, 0, 0, 0, 0, 0, -251821, 'The State', 0),
(5, 611.858, 1694.68, 6.561, 310.429, 5000, 110, 0, 0, 0, 0, 0, -26352875, 'The State', 0),
(6, -1605.53, -2714.39, 48.104, 152.511, 4958, 80, 0, 0, 0, 0, 0, -293350, 'The State', 0),
(7, -92.041, -1169.73, 2.008, 152.511, 4989, 90, 0, 0, 0, 0, 0, 1090, 'The State', 0),
(8, -131.246, -1927.18, 1.591, 93.958, 3627, 82, 0, 0, 0, 0, 0, -43504, 'The State', 0),
(9, 652.455, -564.198, 16.005, 249.52, 1070, 100, 0, 0, 0, 0, 0, -57780, 'The State', 0),
(10, 1003.94, -939.772, 42.18, 169.503, 4699, 150, 0, 0, 0, 0, 0, 11860, 'Mr_Parunth_Vasu', 101),
(11, 1283.72, 1361.59, 10.82, 94.268, 1000, 150, 0, 0, 0, 0, 0, 10, 'The State', 0);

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
(155, 985, 3, 0, 1260.67, -2049.22, 60.0069, 0, 0, -179.984, 0, 0, 1255.18, -2049.22, 60.0069, 0, 0, -179.984, 159, -1, '2255', 5),
(156, 986, 3, 0, 923.77, -484.918, 845.407, 0, 0, -2.4328, 0, 0, 296.181, -1358.48, 53.2455, 0, 0, 130.895, 155, -1, '5858', 5),
(159, 986, 3, 0, 1268.66, -2049.39, 60.0161, 0, 0, 177.877, 0, 0, 1274.88, -2049.63, 60.0161, 0, 0, 177.877, 155, -1, '7025', 5),
(164, 7657, 3, 0, 1527.38, 663.375, 11.455, 0, 0, 0.3075, 0, 0, 1547.42, 663.483, 11.455, 0, 0, 0.3075, -1, -1, '', 5),
(166, 7657, 3, 0, 1447.46, 663.341, 11.3573, 0, 0, 0.5746, 0, 0, 1427.48, 663.14, 11.3573, 0, 0, 0.5746, -1, -1, '', 5),
(169, 989, 3, 0, 1328.36, 294.235, 20.4545, 0, 0, 82.8143, 0, 0, 1328.36, 294.235, 17.1046, 0, 0, 82.8143, -1, -1, '2255', 5),
(174, 980, 3, 0, 1002.22, -644.405, 122.21, 0, 0, 23.0309, 0, 0, 1003.87, -644.117, 111.244, -1000, -1000, -1000, -1, -1, '', 5),
(180, 980, 3, 0, -1335.06, 487.695, 12.1976, 0, 0, 359.605, 0, 0, -1334.64, 487.707, 2.1971, -1000, -1000, -1000, -1, -1, '007', 5),
(181, 980, 3, 0, -1529.94, 481.822, 7.1796, 0, 0, 179.017, 0, 0, -1529.64, 483.499, -2.8203, -1000, -1000, -1000, -1, -1, '007', 5),
(191, 980, 3, 0, 710.359, -1417.51, 15.3171, 0, 0, -0.0719, 0, 0, 721.618, -1417.62, 15.3171, 0, 0, -0.5719, -1, -1, '', 5),
(193, 988, 3, 0, 698.241, -1472.74, 5.4765, 0, 0, 1.7396, 0, 0, 702.309, -1472.62, 5.4765, 0, 0, 1.7396, -1, -1, '', 5),
(194, 988, 3, 0, 744.831, -1475.9, 5.4687, 0, 0, -0.0252, 0, 0, 740.29, -1475.9, 5.4687, 0, 0, -0.0252, -1, -1, '', 5),
(195, 980, 3, 0, 1408.39, -1715.49, 7.2476, 0, 0, 267.29, 0, 0, 1408.12, -1714.45, -2.724, -1000, -1000, -1000, -1, -1, 'hahaha', 5),
(196, 980, 3, 0, -2000.86, -859.579, 33.8934, 0, 0, -89.2962, 0, 0, -2000.73, -870.258, 33.8934, 0, 0, -89.2962, -1, -1, '', 5),
(197, 980, 3, 0, -2153.77, -968.702, 33.7654, 0, 0, 89.9695, 0, 0, -2153.77, -960.692, 33.7654, 0, 0, 89.9695, -1, -1, '', 5);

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
(2, 97, 'Raju_Annan', 14, 20000, 0, 0, 1, 1696444568, 1179.89, -1260.97, 18.898, -79.01, 2259.38, -1136, 1050.64, 265.401, 10, 1000002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 111, 'Mr_Mack', 1, 22000, 0, 0, 0, 1694268457, 1187.44, -1261.03, 18.898, 81.617, 1434.08, -1832.79, 1313.56, 270, 2, 1000003, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 85, 'Stranger_21142', 2, 23000, 0, 3, 1, 1697961824, 1179.82, -1254.7, 18.898, -97.774, 2259.76, -1135.88, 1050.63, 270, 10, 1000004, 0, 0, 0, 0, 0, 0, 0, 0, 31, 31, 25, 0, 0, 0, 0, 0, 0, 0, 0, 19999, 32767, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 101, 'Mr_Parunth_Vasu', 3, 24000, 0, 0, 0, 1694948512, 1187.36, -1254.54, 18.898, 87.807, 2008.83, -1698.85, 1165.7, 90, 8, 1000005, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 180, 'TG_Mikey', 18, 1, 0, 0, 0, 1696145612, 1497.07, -687.894, 95.563, 176.643, 1298.87, -796.205, 1084.01, 0, 5, 1000007, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 1, 'Simon_Josh', 7, 820000, 1500, 5, 0, 1696157887, 1174.31, -1124.4, 24.084, -110.32, 828.632, -1014, 799.966, 270, 3, 1000008, 0, 0, 1000000, 250, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, 0, 'Nobody', 7, 820000, 0, 0, 0, 0, 1141.81, -1070.11, 31.766, 90.009, 828.632, -1014, 799.966, 270, 3, 1000012, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(13, 2, 'Cruz_Annan', 6, 800000, 0, 0, 0, 1696645482, 1142.68, -1092.62, 28.188, 258.99, 1178.34, -419.083, 1234.7, 180, 9, 1000013, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 0, 'Nobody', 8, 850000, 0, 0, 0, 0, 1103.41, -1092.49, 28.469, -101.305, 1320.11, -167.617, 1088.07, 90, 5, 1000014, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, 0, 'Nobody', 7, 820000, 0, 0, 0, 0, 1103.4, -1069.2, 31.89, -112.01, 828.632, -1014, 799.966, 270, 3, 1000015, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(25, 85, 'John_Christopher', 14, 2500000, 0, 5, 1, 1697961938, 1094.09, -807.108, 107.425, -157.861, 2324.39, -1148.88, 1050.71, 0, 12, 1000025, 0, 0, 1000000, 100000, 300, 200, 100, 50, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 19999, 32767, 32767, 19999, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(26, 101, 'Mr_Parunth_Vasu', 14, 14000000, 0, 0, 0, 1697475409, 850.003, -1519.95, 14.352, 76.683, 2324.39, -1148.88, 1050.71, 0, 12, 1000026, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(1, 76, 'Ml Mathen', 'ee number yaka yadukune', '2023-09-07'),
(2, 83, 'Asg Loki', 'hy goooooys', '2023-09-08'),
(3, 81, 'Asg Jokey', 'kundii', '2023-09-08'),
(4, 91, 'Chekuthan Lazar', 'hi', '2023-09-08'),
(6, 103, 'Appu Kuttan', 'HIIII', '2023-09-09'),
(7, 101, 'Parunth Vasu', 'hi', '2023-09-09'),
(8, 99, 'Derry Annan', 'garage vaado', '2023-09-09'),
(9, 101, 'Parunth Vasu', 'okda', '2023-09-09'),
(10, 101, 'Parunth Vasu', 'hi', '2023-09-09'),
(11, 103, 'Appu Kuttan', 'echi vasu evda', '2023-09-09'),
(12, 101, 'Parunth Vasu', 'RADIO 81 ker', '2023-09-09'),
(13, 111, 'Mr Mack', 'hi', '2023-09-09'),
(14, 103, 'Appu Kuttan', 'vasu anna purath ba', '2023-09-09'),
(15, 103, 'Appu Kuttan', 'vasu anna pb va', '2023-09-09'),
(16, 101, 'Parunth Vasu', 'job', '2023-09-09'),
(17, 103, 'Appu Kuttan', 'PD I WANT GUN LICENSE', '2023-09-10'),
(18, 103, 'Appu Kuttan', 'mech udayip ann shopil 1500 ollu', '2023-09-10'),
(19, 125, 'Robin Tyson', 'ULIP ONDODAA', '2023-09-10'),
(20, 1, 'Simon Josh', 'yeahh onnd', '2023-09-10'),
(21, 76, 'Ml Mathen', 'number yakna yadukune', '2023-09-11'),
(22, 77, 'Raju Bhai', 'Hi', '2023-09-11'),
(23, 76, 'Ml Mathen', 'kooia', '2023-09-11'),
(24, 126, 'Parunth dude', 'hi everyone', '2023-09-11'),
(25, 126, 'Parunth Dude', 'hi', '2023-09-12'),
(26, 85, 'Stranger 73977', 'Hi', '2023-09-12'),
(27, 142, 'Cv Aman', 'Hai', '2023-09-14'),
(28, 147, 'Razz Pq', 'hoi', '2023-09-14'),
(29, 127, 'Aibel Bejoy', 'repair kit price ethraya?', '2023-09-15'),
(30, 85, 'John Christopher', '1400', '2023-09-15'),
(31, 127, 'Aibel Bejoy', 'ippo ithiri busy ann pinne avar sry', '2023-09-15'),
(32, 127, 'Aibel Bejoy', 'ee mechinokke ethra salary und?', '2023-09-15'),
(33, 150, 'Rexto Annan', 'Nthan bro hi', '2023-09-15'),
(34, 117, 'Sound Toma', 'hi', '2023-09-15'),
(35, 117, 'Sound Toma', 'painkillers for sale', '2023-09-15'),
(36, 107, 'Chandra Boss', 'ENTE MACHA POLI SANAM MY**', '2023-09-16'),
(37, 127, 'Aibel Bejoy', 'sunide potikkum njan maryak vanno', '2023-09-16'),
(38, 107, 'Chandra Boss', 'POLI SANAM MY**', '2023-09-16'),
(39, 127, 'Aibel Bejoy', 'sunimonte potikkum najnvanno', '2023-09-16'),
(40, 107, 'Chandra Boss', 'NI PATHOKI THOTE NOKE MONE', '2023-09-16'),
(41, 127, 'Aibel Bejoy', 'aysheri ningalteamaa', '2023-09-16'),
(42, 107, 'Chandra Boss', 'GUNE SET AVATE NINAKO ULLA PANI NJN THARA ', '2023-09-16'),
(43, 127, 'Aibel Bejoy', 'lock system vekkan ethra avum evde veranam?', '2023-09-16'),
(44, 127, 'Aibel Bejoy', 'mech undo?', '2023-09-16'),
(45, 116, 'Pothan Vaava', 'mechanic come to mec shop', '2023-09-16'),
(46, 85, 'John Christopher', 'ok', '2023-09-16'),
(47, 127, 'Aibel Bejoy', 'suni mining varunundengi 2 medkit enik vedichat varane', '2023-09-17'),
(48, 107, 'Stranger 39435', 'SUNI CHETTA I LOVE YOU UMMA', '2023-09-17'),
(49, 103, 'Appu Kuttan', 'PD GUN LIC THERO ', '2023-09-17'),
(50, 103, 'Appu Kuttan', 'pd gun lic thero', '2023-09-17'),
(51, 127, 'Aibel Bejoy', 'suni evde?', '2023-09-17'),
(52, 156, 'Sanju Lal', 'hi ncrp ', '2023-09-18'),
(53, 156, 'Sanju Lal', 'ncrp hi', '2023-09-18'),
(54, 146, 'Subhiksha Miri', 'hi', '2023-09-20'),
(55, 77, 'Mr Dinkan', 'Hi', '2023-09-22'),
(56, 77, 'Mr Dinkan', 'Hi', '2023-09-22'),
(57, 147, 'Razz Pq', 'HY', '2023-09-25'),
(58, 91, 'Chekuthan Lazar', 'hi', '2023-09-25'),
(59, 167, 'Tg David', 'hyy', '2023-09-25'),
(60, 85, 'John Christopher', 'hi', '2023-09-25'),
(61, 167, 'Tg David', 'bro dmv varumo ', '2023-09-25'),
(62, 167, 'Tg David', 'bro,avidaya', '2023-09-25'),
(63, 85, 'John Christopher', 'nc park', '2023-09-25'),
(64, 167, 'Tg David', 'any one hlp,me,dmv varumoo', '2023-09-25'),
(65, 146, 'Subhiksha Miri', 'is john their if their then come to front of pd', '2023-09-26'),
(66, 146, 'Subhiksha Miri', 'come back', '2023-09-26'),
(67, 146, 'Subhiksha Miri', 'god do wishes full', '2023-09-26'),
(68, 167, 'Tg David', 'TVA ARAKILLUM,INDOO', '2023-09-27'),
(69, 106, 'Suni Mon', 'hlo', '2023-09-27'),
(70, 103, 'Appu Kuttan', 'IF ANYONE ENTERS GH WITHOUT PERMISSION WE WILL FIRE', '2023-09-27'),
(71, 167, 'Tg David', 'wolf,mine vaa', '2023-09-27'),
(72, 103, 'Appu Kuttan', 'TG COME TO  TVA GH', '2023-09-27'),
(73, 167, 'Tg David', 'devil,bro avide', '2023-09-28'),
(74, 167, 'Tg David', 'simon bro can we meet', '2023-09-28'),
(75, 1, 'Simon Josh', 'yeahhh man', '2023-09-28'),
(76, 147, 'Razz Pq', 'hi', '2023-09-29'),
(77, 168, 'Tg Wolf', 'hloo  up down righ left where iam i find me heheee', '2023-09-29'),
(78, 176, 'Stranger 99956', '20  meth  1L', '2023-09-30'),
(79, 176, 'Stranger 99956', '30 meth 1 L vannumegilll ehe nu 768808  villikaya', '2023-09-30'),
(80, 167, 'Tg David', 'hy gooys', '2023-09-30'),
(81, 77, 'Mr Dinkan', 'Hi', '2023-09-30'),
(82, 167, 'Tg David', 'big function vallom,nadthendayo', '2023-09-30'),
(83, 2, 'Cruz Annan', 'do you want raice?', '2023-09-30'),
(84, 167, 'Tg David', 'race oru event ayi vekk dc,annouce,id nale,with time', '2023-09-30'),
(85, 167, 'Tg David', 'RESTART ENTHINAYIRUNU ANY UPDATES', '2023-09-30'),
(86, 97, 'Raju Annan', 'Any one need house', '2023-10-01'),
(87, 168, 'Tg Wolf', 'simon broo', '2023-10-01'),
(88, 167, 'Tg David', 'devil dude avide ind', '2023-10-01'),
(89, 168, 'Tg Wolf', 'cruz bro gate', '2023-10-01'),
(90, 87, 'Devil Dude', 'Hai All', '2023-10-03'),
(91, 176, 'Stranger 68396', '30 meth 1 L if you want call 7698', '2023-10-03'),
(92, 184, 'Mufi Annan', 'hlo kuttukare sugamanneo', '2023-10-04'),
(93, 176, 'Tg Charley', 'pinnna', '2023-10-04'),
(94, 99, 'Derry Annan', 'hey guyzz sugamano', '2023-10-04'),
(95, 127, 'Aibel Bejoy', 'mech undo?', '2023-10-04'),
(96, 97, 'Raju Annan', 'Anyone want House ', '2023-10-05'),
(97, 123, 'Starlord Ak', 'Hi all', '2023-10-05'),
(98, 123, 'Starlord Ak', 'Ellarum papu kazicho', '2023-10-05'),
(100, 199, 'Kunnummal Babu', 'hyy  aaarelum endhelum panni theruo', '2023-10-08'),
(101, 167, 'Tg David', 'cruz avide ind can we meet', '2023-10-08'),
(102, 167, 'Tg David', 'babu bro pani tharamallo', '2023-10-08'),
(103, 199, 'Kunnummal Babu', 'yes david bro oru pani tharuo', '2023-10-08'),
(104, 167, 'Tg David', 'avide ind bro meet chyam', '2023-10-08'),
(105, 199, 'Kunnummal Babu', 'bro evida njn angott veraam', '2023-10-08'),
(106, 167, 'Tg David', 'bro njn loc tharam', '2023-10-08'),
(107, 199, 'Kunnummal Babu', 'david bro vannal loc sentane', '2023-10-09'),
(108, 167, 'Tg David', 'bro avie ind', '2023-10-09'),
(109, 167, 'Tg David', 'babu bro avide ind', '2023-10-09'),
(110, 199, 'Kunnummal Babu', 'hy aarelum undo friend aaavan', '2023-10-09'),
(111, 85, 'John Christopher', 'Hi bro', '2023-10-09'),
(112, 199, 'Kunnummal Babu', 'halo bro location ayakkuo namukk meet cheyyam', '2023-10-09'),
(113, 167, 'Tg David', 'hy gooys', '2023-10-09'),
(114, 199, 'Kunnummal Babu', 'david bro evideya', '2023-10-09'),
(115, 167, 'Tg David', 'bro avidaya meet chyam    mall vaa', '2023-10-09'),
(116, 199, 'Kunnummal Babu', 'njn mallinte frontil bikil und', '2023-10-09'),
(117, 167, 'Tg David', 'wait iam coming', '2023-10-09'),
(118, 2, 'Cruz Annan', 'DAVID LOC AYAK 1', '2023-10-09'),
(119, 167, 'Tg David', 'mall varuva', '2023-10-09'),
(120, 167, 'Tg David', 'mufi city hall va namukk chillad povam', '2023-10-09'),
(121, 167, 'Tg David', 'come to chillayad all', '2023-10-09'),
(122, 167, 'Tg David', 'varunaver mesidanee', '2023-10-09'),
(123, 199, 'Kunnummal Babu', 'JHON BRO CITY HALL ULLILL VANNU WATER THARUMOO', '2023-10-10'),
(124, 199, 'Kunnummal Babu', 'BRO HLP ME', '2023-10-10'),
(125, 85, 'John Christopher', 'avede njan city hall und', '2023-10-10'),
(126, 199, 'Kunnummal Babu', 'VANNU VWATER THERUMOO', '2023-10-10'),
(127, 85, 'John Christopher', 'ninne city hall ill kaanunnillallo', '2023-10-10'),
(128, 199, 'Kunnummal Babu', 'pls help njn bug aayi irikaann help', '2023-10-10'),
(129, 199, 'Kunnummal Babu', 'admins aarelum enne help aakuo', '2023-10-10'),
(130, 167, 'Tg David', 'babu loc tha', '2023-10-10'),
(131, 199, 'Kunnummal Babu', 'water kudikknnath engane', '2023-10-10'),
(132, 165, 'Chekuttan vasu', 'hi', '2023-10-10'),
(133, 167, 'Tg David', 'hy gooys', '2023-10-10'),
(134, 199, 'Kunnummal Babu', 'AARELUM ENNE ONN PICK CHEYYUMO', '2023-10-10'),
(135, 176, 'Stranger 26590', 'evida und', '2023-10-10'),
(136, 176, 'Stranger 26590', 'babu loc send 0', '2023-10-10'),
(137, 199, 'Kunnummal Babu', 'devid bro verum', '2023-10-10'),
(138, 167, 'Tg David', 'varuva', '2023-10-10'),
(139, 167, 'Stranger 20454', 'oru pd koode vilikunoo', '2023-10-10'),
(140, 127, 'Aibel Bejoy', 'briitto vand odikk', '2023-10-10'),
(141, 176, 'Tg Charley', 'PD be carfulee', '2023-10-10'),
(142, 176, 'Tg Charley', 'PD,illy arakandallum addikkum ethu  fishani annu', '2023-10-10'),
(143, 176, 'Tg Charley', 'police offeser be carfull ara kandallum addikkum ethu bhishani annu', '2023-10-10'),
(144, 167, 'Tg David', 'house sale ittittu phone off akki vchakunnu owner', '2023-10-10'),
(145, 176, 'Stranger 56044', '1 pd down', '2023-10-10'),
(146, 199, 'Kunnummal Babu', 'drop cheytha item engane retern edukkuka s', '2023-10-11'),
(147, 127, 'Aibel Bejoy', 'MECH OPEN AKKO', '2023-10-11'),
(148, 127, 'Aibel Bejoy', 'mech varoo plss', '2023-10-11'),
(149, 97, 'Raju Annan', 'House for sale', '2023-10-11'),
(150, 127, 'Aibel Bejoy', 'install gpay', '2023-10-13'),
(151, 167, 'Tg David', 'babu bro avide', '2023-10-14'),
(152, 199, 'Kunnummal Babu', 'frndina pic cheyyaan vannatha', '2023-10-14'),
(153, 167, 'Tg David', 'loc zent to 3', '2023-10-14'),
(154, 167, 'Tg David', 'onn kood sent', '2023-10-14'),
(155, 199, 'Kunnummal Babu', 'sent cheythkk', '2023-10-14'),
(156, 167, 'Tg David', 'mall vaa', '2023-10-14'),
(157, 97, 'Raju Annan', 'House for sale', '2023-10-14');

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
(76, 2, 'white money', 1212, 78181),
(76, 3, 'Portable Radio', 18868, 1),
(76, 4, 'Cigars', 19897, 10),
(1, 6, 'Music Player', 2103, 1),
(1, 7, 'Driving License', 1581, 1),
(79, 8, 'white money', 1212, 84671),
(78, 9, 'white money', 1212, 89671),
(79, 10, 'Portable Radio', 18868, 1),
(81, 11, 'white money', 1212, 132721),
(83, 12, 'white money', 1212, 84681),
(83, 13, 'Portable Radio', 18868, 1),
(81, 14, 'Camera', 367, 1),
(81, 15, 'Portable Radio', 18868, 1),
(81, 16, 'Music Player', 2103, 1),
(87, 23, 'Portable Radio', 18868, 1),
(87, 24, 'Camera', 367, 1),
(82, 25, 'white money', 1212, 78601),
(82, 26, 'Portable Radio', 18868, 1),
(88, 27, 'white money', 1212, 96456),
(88, 28, 'Portable Radio', 18868, 1),
(82, 30, 'Driving License', 1581, 1),
(80, 31, 'white money', 1212, 100000),
(90, 34, 'white money', 1212, 132201),
(90, 35, 'Cigars', 19897, 10),
(90, 36, 'Portable Radio', 18868, 1),
(92, 40, 'white money', 1212, 170000),
(93, 41, 'white money', 1212, 12446),
(91, 42, 'white money', 1212, 34289),
(94, 43, 'white money', 1212, 138193),
(96, 46, 'white money', 1212, 149721),
(96, 47, 'Portable Radio', 18868, 1),
(104, 53, 'white money', 1212, 101701),
(101, 54, 'Portable Radio', 18868, 1),
(101, 55, 'Music Player', 2103, 1),
(103, 58, 'Driving License', 1581, 1),
(89, 60, 'white money', 1212, 170000),
(104, 61, 'Music Player', 2103, 1),
(104, 62, 'Portable Radio', 18868, 1),
(107, 64, 'Portable Radio', 18868, 1),
(101, 65, 'Driving License', 1581, 1),
(107, 68, 'Driving License', 1581, 1),
(99, 69, 'Portable Radio', 18868, 1),
(99, 70, 'Music Player', 2103, 1),
(106, 74, 'Driving License', 1581, 1),
(94, 76, 'Pachila Seeds', 2328, 100),
(94, 77, 'Ephedrine', 19897, 50),
(94, 78, 'Fuel Can', 1650, 2),
(109, 80, 'rope', 19469, 2),
(109, 81, 'Cigars', 19897, 10),
(109, 82, 'Camera', 367, 1),
(111, 83, 'white money', 1212, 50181),
(112, 93, 'white money', 1212, 146981),
(112, 94, 'Portable Radio', 18868, 1),
(112, 95, 'Cigars', 19897, 10),
(114, 105, 'white money', 1212, 86981),
(115, 107, 'white money', 1212, 2036),
(86, 108, 'white money', 1212, 138621),
(111, 110, 'Repair Kit', 920, 4),
(111, 111, 'Ephedrine', 19897, 50),
(111, 112, 'Pachila Seeds', 2328, 80),
(111, 113, 'Driving License', 1581, 1),
(117, 115, 'white money', 1212, 3097),
(111, 116, 'water', 1484, 5),
(111, 117, 'burger', 2703, 10),
(111, 118, 'pizza', 2702, 20),
(111, 119, 'milk', 19569, 10),
(116, 120, 'white money', 1212, 199053),
(105, 121, 'white money', 1212, 85851),
(116, 131, 'Music Player', 2103, 1),
(111, 134, 'Fuel Can', 1650, 61),
(77, 136, 'First Aid', 11738, 7),
(118, 141, 'white money', 1212, 62401),
(118, 142, 'Portable Radio', 18868, 1),
(99, 143, 'Driving License', 1581, 1),
(116, 144, 'Driving License', 1581, 1),
(77, 147, 'Music Player', 2103, 1),
(77, 148, 'Driving License', 1581, 1),
(1, 150, 'Repair Kit', 920, 6),
(110, 151, 'white money', 1212, 135900),
(110, 152, 'Portable Radio', 18868, 1),
(122, 153, 'white money', 1212, 36481),
(87, 156, 'pizza', 2702, 3),
(87, 157, 'milk', 19569, 9),
(116, 164, 'First Aid', 11738, 2),
(117, 173, 'Driving License', 1581, 1),
(123, 174, 'white money', 1212, 20912),
(103, 177, 'Portable Radio', 18868, 1),
(122, 178, 'Mask', 11704, 1),
(122, 179, 'Repair Kit', 920, 1),
(103, 180, 'Mask', 11704, 1),
(122, 188, 'Driving License', 1581, 1),
(114, 189, 'Repair Kit', 920, 1),
(114, 190, 'Mask', 11704, 1),
(109, 191, 'Driving License', 1581, 1),
(122, 192, 'First Aid', 11738, 6),
(122, 193, 'PainKillers', 1241, 5),
(109, 197, 'Mask', 11704, 1),
(95, 199, 'white money', 1212, 54721),
(125, 200, 'white money', 1212, 64730),
(122, 209, 'M4', 356, 1),
(122, 211, 'NiteStick', 334, 1),
(122, 215, 'burger', 2703, 17),
(122, 216, 'milk', 19569, 17),
(126, 254, 'white money', 1212, 143761),
(127, 256, 'Driving License', 1581, 1),
(128, 260, 'white money', 1212, 139612),
(128, 261, 'Music Player', 2103, 1),
(128, 265, 'rope', 19469, 2),
(90, 267, 'burger', 2703, 9),
(90, 268, 'pizza', 2702, 10),
(90, 269, 'milk', 19569, 10),
(90, 270, 'water', 1484, 10),
(131, 272, 'white money', 1212, 114681),
(133, 273, 'white money', 1212, 86815),
(134, 274, 'white money', 1212, 155681),
(132, 275, 'white money', 1212, 158721),
(132, 276, 'Portable Radio', 18868, 1),
(132, 277, 'Mask', 11704, 1),
(77, 278, 'Mask', 11704, 1),
(101, 296, 'Mask', 11704, 1),
(126, 305, 'Fuel Can', 1650, 2),
(126, 306, 'Cigars', 19897, 10),
(99, 350, 'Fuel Can', 1650, 1),
(138, 362, 'white money', 1212, 32465),
(2, 364, 'First Aid', 11738, 4),
(142, 371, 'white money', 1212, 152171),
(142, 372, 'Cigars', 19897, 9),
(143, 373, 'white money', 1212, 158581),
(147, 379, 'white money', 1212, 32171),
(147, 380, 'Cigars', 19897, 9),
(147, 381, 'Portable Radio', 18868, 1),
(2, 382, 'Cigars', 19897, 7),
(137, 398, 'white money', 1212, 139956),
(137, 399, 'Mask', 11704, 1),
(149, 413, 'white money', 1212, 99900),
(150, 415, 'white money', 1212, 133021),
(150, 417, 'Portable Radio', 18868, 1),
(99, 421, 'Diamond', 1559, 1),
(107, 423, 'Mask', 11704, 1),
(99, 438, 'PainKillers', 1241, 1),
(2, 449, 'Pachila Seeds', 2328, 48),
(2, 456, 'Portable Radio', 18868, 2),
(77, 459, 'Portable Radio', 18868, 1),
(1, 461, 'Boombox', 2226, 1),
(115, 467, 'burger', 2703, 3),
(115, 469, 'water', 1484, 4),
(106, 473, 'Mask', 11704, 1),
(107, 475, 'white money', 1212, 9250),
(1, 477, 'white money', 1212, 811548),
(99, 483, 'Spray Can', 365, 3),
(139, 488, 'white money', 1212, 146621),
(156, 511, 'white money', 1212, 110451),
(97, 513, 'Driving License', 1581, 1),
(157, 514, 'white money', 1212, 79731),
(157, 515, 'Portable Radio', 18868, 1),
(146, 525, 'Portable Radio', 18868, 1),
(116, 539, 'Repair Kit', 920, 8),
(116, 540, 'burger', 2703, 10),
(116, 541, 'water', 1484, 10),
(116, 542, 'Ephedrine', 19897, 25),
(116, 543, 'baking soda', 19573, 4),
(116, 544, 'muriatic acid', 1644, 5),
(116, 545, 'Mask', 11704, 1),
(116, 546, 'meth', 3027, 44),
(116, 547, 'Fuel Can', 1650, 15),
(116, 548, 'Crack', 2891, 49),
(139, 553, 'Portable Radio', 18868, 1),
(139, 554, 'rope', 19469, 2),
(2, 555, 'Black Money', 1550, 1030578),
(1, 614, 'Opium', 19896, 26),
(127, 626, 'pizza', 2702, 21),
(127, 628, 'muriatic acid', 1644, 4),
(127, 630, 'milk', 19569, 7),
(127, 631, 'Fuel Can', 1650, 115),
(127, 632, 'Diamond', 1559, 5),
(127, 633, 'white money', 1212, 6510),
(160, 635, 'white money', 1212, 109836),
(160, 636, 'Portable Radio', 18868, 1),
(123, 645, 'Driving License', 1581, 1),
(2, 648, 'Pachila', 1578, 118),
(162, 652, 'white money', 1212, 74171),
(111, 654, 'Mask', 11704, 1),
(77, 655, 'white money', 1212, 63449),
(77, 658, 'Spray Can', 365, 2),
(169, 663, 'white money', 1212, 110120),
(169, 664, 'Portable Radio', 18868, 1),
(166, 665, 'white money', 1212, 74721),
(77, 666, 'Repair Kit', 920, 1),
(167, 667, 'Driving License', 1581, 1),
(168, 672, 'Portable Radio', 18868, 1),
(168, 673, 'pizza', 2702, 10),
(168, 674, 'milk', 19569, 15),
(170, 675, 'white money', 1212, 4351),
(164, 682, 'white money', 1212, 43493),
(93, 683, 'First Aid', 11738, 8),
(172, 692, 'white money', 1212, 99950),
(168, 693, 'Diamond', 1559, 7),
(166, 710, 'Portable Radio', 18868, 1),
(166, 711, 'rope', 19469, 2),
(166, 712, 'Mask', 11704, 1),
(166, 713, 'Repair Kit', 920, 1),
(166, 714, 'Driving License', 1581, 1),
(173, 716, 'white money', 1212, 71002),
(173, 718, 'Cigars', 19897, 10),
(173, 719, 'burger', 2703, 12),
(173, 720, 'water', 1484, 12),
(174, 721, 'white money', 1212, 117351),
(176, 732, 'Driving License', 1581, 1),
(99, 737, 'milk', 19569, 6),
(164, 739, 'Driving License', 1581, 1),
(165, 740, 'Driving License', 1581, 1),
(174, 746, 'Driving License', 1581, 1),
(168, 747, 'Driving License', 1581, 1),
(175, 748, 'white money', 1212, 89801),
(174, 750, 'Diamond', 1559, 1),
(168, 783, 'First Aid', 11738, 4),
(2, 784, 'muriatic acid', 1644, 4),
(2, 785, 'meth', 3027, 14),
(2, 786, 'Ephedrine', 19897, 1),
(2, 787, 'baking soda', 19573, 1),
(1, 820, 'Cigars', 19897, 7),
(168, 828, 'burger', 2703, 25),
(2, 839, 'Mask', 11704, 1),
(97, 840, 'Portable Radio', 18868, 1),
(88, 852, 'Driving License', 1581, 1),
(88, 853, 'Magazine', 2039, 14),
(167, 857, 'Mask', 11704, 1),
(168, 861, 'Mask', 11704, 1),
(77, 869, 'Magazine', 2039, 21),
(168, 873, 'Magazine', 2039, 0),
(77, 876, 'M4', 356, 2),
(174, 877, 'water', 1484, 2),
(174, 878, 'burger', 2703, 9),
(174, 879, 'milk', 19569, 10),
(174, 880, 'Magazine', 2039, 0),
(0, 883, 'Magazine', 2039, 0),
(127, 888, 'Magazine', 2039, 0),
(0, 889, 'Magazine', 2039, 0),
(0, 890, 'Magazine', 2039, 0),
(0, 897, 'Magazine', 2039, 0),
(0, 901, 'Magazine', 2039, 0),
(0, 902, 'Magazine', 2039, 0),
(0, 903, 'Magazine', 2039, 0),
(1, 909, 'burger', 2703, 26),
(1, 910, 'pizza', 2702, 37),
(1, 911, 'milk', 19569, 39),
(1, 912, 'water', 1484, 14),
(1, 916, 'Fuel Can', 1650, 40),
(93, 926, 'Driving License', 1581, 1),
(169, 935, 'Magazine', 2039, 5),
(0, 942, 'Magazine', 2039, 0),
(0, 943, 'Magazine', 2039, 0),
(0, 944, 'Magazine', 2039, 0),
(0, 945, 'Magazine', 2039, 0),
(179, 948, 'Magazine', 2039, 0),
(179, 949, 'Magazine', 2039, 0),
(176, 950, 'white money', 1212, 80917),
(175, 951, 'Portable Radio', 18868, 1),
(0, 953, 'Magazine', 2039, 0),
(175, 954, 'Magazine', 2039, 2),
(109, 955, 'Magazine', 2039, 0),
(99, 956, 'Magazine', 2039, 5),
(0, 958, 'Magazine', 2039, 0),
(0, 964, 'Magazine', 2039, 0),
(0, 965, 'Magazine', 2039, 0),
(0, 966, 'Magazine', 2039, 0),
(0, 967, 'Magazine', 2039, 0),
(0, 976, 'Magazine', 2039, 0),
(0, 978, 'Magazine', 2039, 0),
(0, 981, 'Magazine', 2039, 0),
(0, 982, 'Magazine', 2039, 0),
(2, 984, 'Spray Can', 365, 3),
(0, 986, 'Magazine', 2039, 0),
(0, 988, 'Magazine', 2039, 0),
(180, 989, 'Magazine', 2039, 6),
(180, 990, 'white money', 1212, 683111),
(180, 991, 'Portable Radio', 18868, 1),
(180, 992, 'Boombox', 2226, 1),
(0, 993, 'Magazine', 2039, 0),
(180, 994, 'Driving License', 1581, 1),
(0, 995, 'Magazine', 2039, 0),
(166, 996, 'Magazine', 2039, 0),
(180, 999, 'Colt 45', 346, 1),
(180, 1000, 'MP5', 353, 1),
(180, 1002, 'M4', 356, 3),
(180, 1004, 'Music Player', 2103, 1),
(180, 1005, 'rope', 19469, 2),
(180, 1006, 'burger', 2703, 13),
(180, 1007, 'water', 1484, 20),
(165, 1008, 'Diamond', 1559, 1),
(0, 1009, 'Magazine', 2039, 0),
(0, 1010, 'Magazine', 2039, 0),
(181, 1011, 'white money', 1212, 135681),
(182, 1014, 'Magazine', 2039, 0),
(182, 1015, 'white money', 1212, 170000),
(0, 1016, 'Magazine', 2039, 0),
(181, 1018, 'Magazine', 2039, 1),
(181, 1019, 'Portable Radio', 18868, 1),
(181, 1020, 'Music Player', 2103, 1),
(181, 1021, 'Camera', 367, 1),
(181, 1022, 'burger', 2703, 5),
(0, 1029, 'Magazine', 2039, 0),
(0, 1030, 'Magazine', 2039, 0),
(0, 1031, 'Magazine', 2039, 0),
(0, 1032, 'Magazine', 2039, 0),
(168, 1041, 'Repair Kit', 920, 1),
(0, 1042, 'Magazine', 2039, 0),
(0, 1044, 'Magazine', 2039, 0),
(0, 1045, 'Magazine', 2039, 0),
(0, 1046, 'Magazine', 2039, 0),
(0, 1048, 'Magazine', 2039, 0),
(143, 1049, 'Magazine', 2039, 0),
(0, 1051, 'Magazine', 2039, 0),
(0, 1059, 'Magazine', 2039, 0),
(180, 1068, 'Fuel Can', 1650, 11),
(180, 1069, 'pizza', 2702, 20),
(180, 1070, 'Spray Can', 365, 6),
(180, 1071, 'Mask', 11704, 1),
(180, 1072, 'Repair Kit', 920, 5),
(0, 1095, 'Magazine', 2039, 0),
(0, 1096, 'Magazine', 2039, 0),
(0, 1114, 'Magazine', 2039, 0),
(0, 1145, 'Magazine', 2039, 0),
(0, 1154, 'Magazine', 2039, 0),
(0, 1155, 'Magazine', 2039, 0),
(0, 1156, 'Magazine', 2039, 0),
(0, 1157, 'Magazine', 2039, 0),
(0, 1158, 'Magazine', 2039, 0),
(0, 1159, 'Magazine', 2039, 0),
(0, 1160, 'Magazine', 2039, 0),
(0, 1161, 'Magazine', 2039, 0),
(0, 1162, 'Magazine', 2039, 0),
(0, 1163, 'Magazine', 2039, 0),
(0, 1164, 'Magazine', 2039, 0),
(0, 1165, 'Magazine', 2039, 0),
(0, 1166, 'Magazine', 2039, 0),
(0, 1167, 'Magazine', 2039, 0),
(0, 1168, 'Magazine', 2039, 0),
(0, 1173, 'Magazine', 2039, 0),
(89, 1175, 'Magazine', 2039, 0),
(170, 1176, 'Magazine', 2039, 0),
(0, 1177, 'Magazine', 2039, 0),
(1, 1178, 'Materials', 1279, 998),
(184, 1189, 'Magazine', 2039, 0),
(0, 1190, 'Magazine', 2039, 0),
(0, 1191, 'Magazine', 2039, 0),
(87, 1206, 'Fuel Can', 1650, 4),
(0, 1208, 'Magazine', 2039, 0),
(0, 1212, 'Magazine', 2039, 0),
(176, 1228, 'Music Player', 2103, 1),
(185, 1234, 'white money', 1212, 164150),
(185, 1235, 'Magazine', 2039, 13),
(0, 1236, 'Magazine', 2039, 0),
(0, 1237, 'Magazine', 2039, 0),
(93, 1238, 'Mask', 11704, 1),
(0, 1239, 'Magazine', 2039, 0),
(112, 1255, 'Magazine', 2039, 0),
(1, 1274, 'Diamond', 1559, 59),
(0, 1279, 'Magazine', 2039, 0),
(88, 1294, 'Mask', 11704, 1),
(88, 1295, 'Repair Kit', 920, 9),
(85, 1301, 'Spray Can', 365, 61),
(2, 1308, 'Opium', 19896, 2),
(2, 1311, 'M4', 356, 3),
(184, 1323, 'Ephedrine', 19897, 32),
(184, 1324, 'muriatic acid', 1644, 1),
(184, 1326, 'Mask', 11704, 1),
(184, 1327, 'meth', 3027, 25),
(178, 1330, 'white money', 1212, 71825),
(175, 1333, 'Pachila', 1578, 12),
(175, 1334, 'meth', 3027, 46),
(93, 1336, 'M4', 356, 3),
(93, 1337, 'MP5', 353, 3),
(93, 1338, 'Magazine', 2039, 16),
(165, 1339, 'burger', 2703, 2),
(184, 1356, 'Repair Kit', 920, 7),
(169, 1368, 'meth', 3027, 38),
(169, 1370, 'Mask', 11704, 1),
(169, 1371, 'baking soda', 19573, 6),
(169, 1376, 'muriatic acid', 1644, 11),
(169, 1381, 'burger', 2703, 20),
(169, 1382, 'milk', 19569, 20),
(99, 1391, 'Desert Eagle', 348, 1),
(99, 1392, 'MP5', 353, 1),
(99, 1393, 'M4', 356, 1),
(99, 1394, 'Sniper', 358, 1),
(93, 1397, 'Desert Eagle', 348, 1),
(93, 1398, 'Sniper', 358, 1),
(184, 1399, 'First Aid', 11738, 1),
(184, 1400, 'M4', 356, 1),
(184, 1401, 'MP5', 353, 1),
(146, 1406, 'Fuel Can', 1650, 3),
(103, 1413, 'First Aid', 11738, 10),
(146, 1415, 'M4', 356, 1),
(97, 1418, 'Music Player', 2103, 1),
(87, 1419, 'meth', 3027, 1),
(169, 1420, 'Pachila', 1578, 19),
(186, 1423, 'white money', 1212, 99900),
(169, 1427, 'M4', 356, 6),
(87, 1435, 'white money', 1212, 111389),
(186, 1442, 'Magazine', 2039, 2),
(186, 1454, 'M4', 356, 1),
(188, 1530, 'white money', 1212, 99950),
(168, 1557, 'white money', 1212, 586674),
(185, 1560, 'Desert Eagle', 348, 1),
(185, 1561, 'Tec-9', 372, 1),
(185, 1562, 'M4', 356, 1),
(185, 1563, 'Sniper', 358, 1),
(167, 1565, 'burger', 2703, 12),
(167, 1566, 'water', 1484, 12),
(168, 1575, 'Cigars', 19897, 1),
(168, 1611, 'Beer', 1544, 1),
(193, 1613, 'white money', 1212, 86672),
(191, 1614, 'white money', 1212, 164721),
(2, 1626, 'Magazine', 2358, 1),
(106, 1633, 'white money', 1212, 230146),
(168, 1634, 'Fuel Can', 1650, 971),
(97, 1639, 'Mask', 11704, 1),
(193, 1642, 'Driving License', 1581, 1),
(194, 1644, 'Driving License', 1581, 1),
(194, 1647, 'pizza', 2702, 28),
(194, 1648, 'water', 1484, 29),
(175, 1650, 'First Aid', 11738, 6),
(175, 1651, 'Bandage', 11747, 1),
(137, 1654, 'Pachila', 1578, 29),
(175, 1658, 'M4', 356, 1),
(176, 1662, 'Mask', 11704, 1),
(137, 1665, 'M4', 356, 1),
(137, 1666, 'Magazine', 2039, 1),
(85, 1669, 'Mask', 11704, 1),
(167, 1675, 'M4', 356, 1),
(196, 1679, 'white money', 1212, 52241),
(196, 1681, 'Mask', 11704, 1),
(196, 1682, 'Portable Radio', 18868, 1),
(175, 1684, 'Mask', 11704, 1),
(178, 1689, 'Mask', 11704, 1),
(184, 1691, 'PainKillers', 1241, 1),
(193, 1698, 'First Aid', 11738, 6),
(176, 1701, 'burger', 2703, 8),
(176, 1702, 'pizza', 2702, 14),
(176, 1703, 'milk', 19569, 11),
(167, 1708, 'white money', 1212, 48320),
(176, 1710, 'rope', 19469, 2),
(176, 1711, 'Cigars', 19897, 10),
(176, 1712, 'Fuel Can', 1650, 4),
(91, 1714, 'Repair Kit', 920, 2),
(198, 1715, 'white money', 1212, 159471),
(201, 1717, 'white money', 1212, 154621),
(201, 1718, 'Portable Radio', 18868, 1),
(184, 1720, 'Spray Can', 365, 11),
(202, 1721, 'white money', 1212, 170000),
(199, 1722, 'white money', 1212, 2156),
(175, 1730, 'burger', 2703, 1),
(167, 1732, 'Ephedrine', 19897, 25),
(1, 1738, 'Mask', 11704, 1),
(88, 1739, 'First Aid', 11738, 9),
(184, 1743, 'milk', 19569, 3),
(200, 1744, 'white money', 1212, 170000),
(167, 1753, 'Whiskey', 1512, 1),
(167, 1754, 'Beer', 1544, 4),
(184, 1755, 'Beer', 1544, 3),
(184, 1757, 'Whiskey', 1512, 1),
(204, 1762, 'Driving License', 1581, 1),
(143, 1763, 'Driving License', 1581, 1),
(176, 1767, 'Repair Kit', 920, 4),
(203, 1768, 'white money', 1212, 33680),
(203, 1769, 'Portable Radio', 18868, 1),
(203, 1770, 'Music Player', 2103, 1),
(203, 1771, 'Mask', 11704, 1),
(176, 1774, 'Materials', 1279, 8100),
(176, 1775, 'Diamond', 1559, 3),
(199, 1777, 'water', 1484, 8),
(199, 1778, 'pizza', 2702, 6),
(206, 1780, 'white money', 1212, 139821),
(1, 1783, 'Black Money', 1550, 40880),
(176, 1786, 'water', 1484, 10),
(204, 1787, 'pizza', 2702, 9),
(204, 1788, 'water', 1484, 15),
(204, 1789, 'white money', 1212, 19751),
(199, 1791, 'Diamond', 1559, 1),
(199, 1792, 'Driving License', 1581, 1),
(85, 1793, 'white money', 1212, 10362),
(117, 1794, 'milk', 19569, 14),
(117, 1795, 'Ephedrine', 19897, 50),
(117, 1796, 'Pachila', 1578, 7),
(117, 1797, 'burger', 2703, 18),
(117, 1798, 'pizza', 2702, 14),
(117, 1799, 'Repair Kit', 920, 1),
(117, 1800, 'Music Player', 2103, 1),
(165, 1801, 'Repair Kit', 920, 4),
(206, 1810, 'Fuel Can', 1650, 1),
(117, 1812, 'First Aid', 11738, 1),
(117, 1813, 'PainKillers', 1241, 10),
(204, 1818, 'burger', 2703, 9),
(85, 1878, 'milk', 19569, 8),
(85, 1879, 'pizza', 2702, 8),
(176, 1885, 'Pachila Seeds', 2328, 20),
(176, 1886, 'Ephedrine', 19897, 15),
(164, 1887, 'Fuel Can', 1650, 9),
(127, 1895, 'Music Player', 2103, 1),
(2, 1903, 'white money', 1212, 2214230),
(2, 1905, 'Gold', 19941, 250),
(204, 1912, 'Portable Radio', 18868, 1),
(204, 1913, 'First Aid', 11738, 14),
(204, 1914, 'PainKillers', 1241, 15),
(127, 1936, 'Pachila', 1578, 58),
(127, 1938, 'water', 1484, 11),
(194, 1939, 'burger', 2703, 24),
(127, 1940, 'burger', 2703, 35),
(127, 1941, 'rope', 19469, 1),
(97, 1942, 'First Aid', 11738, 8),
(204, 1943, 'Repair Kit', 920, 1),
(204, 1947, 'Ephedrine', 19897, 3),
(204, 1949, 'Fuel Can', 1650, 1),
(199, 1950, 'Fuel Can', 1650, 62),
(207, 1951, 'white money', 1212, 169650),
(167, 1952, 'Repair Kit', 920, 4),
(167, 1954, 'meth', 3027, 4),
(207, 1955, 'meth', 3027, 2),
(85, 1959, 'Repair Kit', 920, 107),
(167, 1968, 'Pachila Seeds', 2328, 30),
(199, 1969, 'Ephedrine', 19897, 10),
(199, 1970, 'milk', 19569, 2),
(199, 1971, 'muriatic acid', 1644, 4),
(167, 1972, 'muriatic acid', 1644, 10),
(167, 1973, 'baking soda', 19573, 9),
(164, 1992, 'Beer', 1544, 2),
(165, 1994, 'white money', 1212, 52432),
(209, 1996, 'white money', 1212, 70000),
(210, 1997, 'white money', 1212, 70000),
(101, 1998, 'Boombox', 2226, 1),
(110, 2002, 'burger', 2703, 9),
(110, 2003, 'milk', 19569, 9),
(110, 2004, 'First Aid', 11738, 9),
(101, 2007, 'First Aid', 11738, 8),
(107, 2008, 'burger', 2703, 5),
(107, 2009, 'water', 1484, 7),
(170, 2012, 'M4', 356, 1),
(170, 2013, 'Repair Kit', 920, 10),
(170, 2014, 'Driving License', 1581, 1),
(99, 2021, 'white money', 1212, 10000),
(103, 2022, 'white money', 1212, 3391),
(97, 2023, 'white money', 1212, 52357),
(160, 2024, 'Driving License', 1581, 1),
(85, 2030, 'First Aid', 11738, 4),
(85, 2035, 'Fuel Can', 1650, 100),
(85, 2038, 'Driving License', 1581, 1),
(85, 2042, 'Bandage', 11747, 9),
(85, 2061, 'PainKillers', 1241, 10),
(176, 2066, 'Crack', 2891, 7),
(85, 2077, 'Music Player', 2103, 1),
(217, 2080, 'white money', 1212, 98704),
(217, 2081, 'water', 1484, 1),
(217, 2083, 'Fuel Can', 1650, 1),
(217, 2087, 'Mask', 11704, 1),
(85, 2114, 'Whiskey', 1512, 5),
(193, 2129, 'Repair Kit', 920, 9),
(193, 2130, 'Fuel Can', 1650, 13),
(85, 2133, 'Pachila Seeds', 2328, 10),
(101, 2134, 'white money', 1212, 6300);

-- --------------------------------------------------------

--
-- Table structure for table `jobgarage`
--

CREATE TABLE `jobgarage` (
  `id` tinyint(10) NOT NULL,
  `job` int(10) DEFAULT -1,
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

INSERT INTO `jobgarage` (`id`, `job`, `pos_x`, `pos_y`, `pos_z`, `pos_r`, `pos_a`, `pos_b`, `pos_c`, `pos_d`) VALUES
(1, 10, 2186.8, -1986.3, 13.547, 154.137, 2192.25, -1979.64, 13.549, 325.141),
(2, 1, 2433.36, -2113.8, 13.616, 170.222, 2448.49, -2089.55, 13.547, 236.777),
(3, 0, 2095.9, -1796.58, 13.383, 179.389, 2096.61, -1814.22, 13.383, 180.83),
(4, 6, 1747.69, -1858.31, 13.414, 278.476, 1758.67, -1858.12, 13.414, 267.602),
(5, 14, 279.841, 1387.32, 10.586, 188.5, 279.459, 1371.14, 10.586, 177.375),
(6, 13, 1592.36, -1525.8, 13.655, 312.563, 1576.07, -1531.01, 13.63, 187.378),
(12, 11, -377.483, -1431.76, 25.727, 14.023, -377.76, -1419.96, 25.727, 11.944),
(13, 2, 230.804, -2010.21, -0.524, 185.475, 213.763, -2028.56, -0.433, 182.739);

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
(1, 76, 77, 'Ml_Mathen', 'Raju_Bhai', 'Fists', '2023-09-07 16:30:38'),
(2, 87, 77, 'Devil_Dude', 'Raju_Bhai', 'Fists', '2023-09-09 14:14:28'),
(3, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-09 14:26:03'),
(4, 2, 101, 'Cruz_Annan', 'Parunth_Vasu', 'M4', '2023-09-09 14:28:22'),
(5, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-09 14:30:33'),
(6, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'Fists', '2023-09-09 18:37:45'),
(7, 117, 77, 'Sound_Toma', 'Raju_Bhai', 'Fists', '2023-09-10 15:17:25'),
(8, 117, 122, 'Sound_Toma', 'Pokkiri_Thomas', 'Fists', '2023-09-10 15:21:10'),
(9, 125, 97, 'Robin_Tyson', 'Raju_Annan', 'Fists', '2023-09-10 18:27:57'),
(10, 125, 97, 'Robin_Tyson', 'Raju_Annan', 'M4', '2023-09-10 18:34:25'),
(11, 125, 97, 'Robin_Tyson', 'Raju_Annan', 'M4', '2023-09-10 18:39:39'),
(12, 125, 97, 'Robin_Tyson', 'Raju_Annan', 'Fists', '2023-09-10 18:40:27'),
(13, 97, 125, 'Raju_Annan', 'Robin_Tyson', 'Fists', '2023-09-10 18:41:25'),
(14, 97, 125, 'Raju_Annan', 'Robin_Tyson', 'Fists', '2023-09-10 18:41:40'),
(15, 117, 109, 'Sound_Toma', 'Jerry_Op', 'Fists', '2023-09-10 18:46:07'),
(16, 125, 95, 'Robin_Tyson', 'Dark_Devil', 'Explosion', '2023-09-10 19:26:46'),
(17, 2, 87, 'Cruz_Annan', 'Devil_Dude', 'Fists', '2023-09-11 17:56:36'),
(18, 117, 87, 'Sound_Toma', 'Devil_Dude', 'Fists', '2023-09-11 17:56:52'),
(19, 117, 2, 'Sound_Toma', 'Cruz_Annan', 'Fists', '2023-09-11 17:57:38'),
(20, 77, 87, 'Raju_Bhai', 'Devil_Dude', 'Fists', '2023-09-12 15:05:42'),
(21, 87, 77, 'Devil_Dude', 'Raju_Bhai', 'Fists', '2023-09-12 15:11:28'),
(22, 87, 77, 'Devil_Dude', 'Raju_Bhai', 'Fists', '2023-09-12 15:39:55'),
(23, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'Helicopter Blades', '2023-09-12 15:52:23'),
(24, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'Helicopter Blades', '2023-09-12 15:52:35'),
(25, 103, 2, 'Appu_Kuttan', 'Cruz_Annan', 'Combat Shotgun', '2023-09-13 17:39:50'),
(26, 77, 87, 'Raju_Bhai', 'Devil_Dude', 'Helicopter Blades', '2023-09-14 14:22:35'),
(27, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'Fists', '2023-09-14 17:50:28'),
(28, 109, 77, 'Jerry_Op', 'Raju_Bhai', 'Fists', '2023-09-14 17:52:06'),
(29, 77, 2, 'Raju_Bhai', 'Cruz_Annan', 'M4', '2023-09-16 16:55:54'),
(30, 77, 2, 'Raju_Bhai', 'Cruz_Annan', 'M4', '2023-09-16 16:58:42'),
(31, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-16 16:59:17'),
(32, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-16 16:59:33'),
(33, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-16 17:05:49'),
(34, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-16 17:21:52'),
(35, 2, 116, 'Cruz_Annan', 'Pothan_Vaava', 'Silenced Pistol', '2023-09-16 17:27:26'),
(36, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-16 17:36:06'),
(37, 116, 77, 'Pothan_Vaava', 'Raju_Bhai', 'Fists', '2023-09-16 17:37:39'),
(38, 2, 116, 'Cruz_Annan', 'Pothan_Vaava', 'M4', '2023-09-16 17:38:15'),
(39, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-16 18:54:38'),
(40, 2, 85, 'Cruz_Annan', 'John_Christopher', 'M4', '2023-09-16 18:54:52'),
(41, 2, 85, 'Cruz_Annan', 'John_Christopher', 'M4', '2023-09-16 19:00:12'),
(42, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-16 19:01:01'),
(43, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-16 19:01:13'),
(44, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-16 19:03:06'),
(45, 2, 85, 'Cruz_Annan', 'John_Christopher', 'M4', '2023-09-16 19:03:41'),
(46, 2, 85, 'Cruz_Annan', 'John_Christopher', 'M4', '2023-09-16 19:03:49'),
(47, 2, 85, 'Cruz_Annan', 'John_Christopher', 'M4', '2023-09-16 19:05:28'),
(48, 2, 85, 'Cruz_Annan', 'John_Christopher', 'M4', '2023-09-16 19:09:08'),
(49, 101, 106, 'Mr_Parunth_Vasu', 'Stranger_15113', 'Shotgun', '2023-09-17 08:01:02'),
(50, 2, 123, 'Cruz_Annan', 'Starlord_Ak', 'M4', '2023-09-17 20:27:24'),
(51, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-17 20:28:29'),
(52, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-17 20:28:38'),
(53, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-17 20:29:24'),
(54, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-17 20:37:43'),
(55, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-17 20:45:25'),
(56, 2, 77, 'Cruz_Annan', 'Raju_Bhai', 'M4', '2023-09-17 20:45:53'),
(57, 1, 77, 'Simon_Josh', 'Raju_Bhai', 'M4', '2023-09-17 21:00:28'),
(58, 2, 146, 'Cruz_Annan', 'Subhiksha_Miri', 'M4', '2023-09-19 22:01:24'),
(59, 101, 146, 'Mr_Parunth_Vasu', 'Subhiksha_Miri', 'Shotgun', '2023-09-19 22:01:40'),
(60, 101, 146, 'Mr_Parunth_Vasu', 'Subhiksha_Miri', 'Shotgun', '2023-09-19 22:02:00'),
(61, 101, 77, 'Mr_Parunth_Vasu', 'Mr_Dinkan', 'Shotgun', '2023-09-19 22:02:01'),
(62, 101, 146, 'Mr_Parunth_Vasu', 'Subhiksha_Miri', 'Shotgun', '2023-09-19 22:06:03'),
(63, 146, 101, 'Subhiksha_Miri', 'Mr_Parunth_Vasu', 'Fists', '2023-09-19 22:07:14'),
(64, 2, 146, 'Cruz_Annan', 'Subhiksha_Miri', 'M4', '2023-09-19 22:07:19'),
(65, 146, 77, 'Subhiksha_Miri', 'Mr_Dinkan', 'Fists', '2023-09-19 22:25:36'),
(66, 146, 97, 'Subhiksha_Miri', 'Raju_Annan', 'Vehicle', '2023-09-19 22:42:05'),
(67, 146, 97, 'Subhiksha_Miri', 'Raju_Annan', 'Fists', '2023-09-19 22:43:04'),
(68, 97, 2, 'Raju_Annan', 'Cruz_Annan', 'Fists', '2023-09-21 00:15:34'),
(69, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Explosion', '2023-09-23 23:59:37'),
(70, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Explosion', '2023-09-23 23:59:54'),
(71, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Explosion', '2023-09-24 00:00:58'),
(72, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Explosion', '2023-09-24 00:01:07'),
(73, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Explosion', '2023-09-24 00:01:39'),
(74, 117, 77, 'Sound_Toma', 'Mr_Dinkan', 'Fists', '2023-09-24 00:02:22'),
(75, 117, 77, 'Sound_Toma', 'Mr_Dinkan', 'Fists', '2023-09-24 00:03:31'),
(76, 2, 117, 'Cruz_Annan', 'Sound_Toma', 'Explosion', '2023-09-24 00:04:06'),
(77, 2, 117, 'Cruz_Annan', 'Sound_Toma', 'Explosion', '2023-09-24 00:04:17'),
(78, 2, 117, 'Cruz_Annan', 'Sound_Toma', 'Explosion', '2023-09-24 00:04:56'),
(79, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Explosion', '2023-09-24 00:05:20'),
(80, 2, 117, 'Cruz_Annan', 'Sound_Toma', 'Explosion', '2023-09-24 00:06:19'),
(81, 1, 77, 'Simon_Josh', 'Mr_Dinkan', 'M4', '2023-09-24 15:42:28'),
(82, 1, 77, 'Simon_Josh', 'Mr_Dinkan', 'M4', '2023-09-24 15:43:43'),
(83, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Knife', '2023-09-24 15:48:54'),
(84, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Knife', '2023-09-24 15:49:24'),
(85, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Knife', '2023-09-24 15:51:11'),
(86, 1, 77, 'Simon_Josh', 'Mr_Dinkan', 'Knife', '2023-09-24 15:51:29'),
(87, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Knife', '2023-09-24 15:55:14'),
(88, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'Knife', '2023-09-24 15:55:34'),
(89, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'Knife', '2023-09-24 15:55:51'),
(90, 77, 1, 'Mr_Dinkan', 'Simon_Josh', 'Knife', '2023-09-24 15:57:28'),
(91, 77, 1, 'Mr_Dinkan', 'Simon_Josh', 'Knife', '2023-09-24 15:59:42'),
(92, 1, 2, 'Simon_Josh', 'Cruz_Annan', 'Fists', '2023-09-24 18:28:54'),
(93, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-24 19:33:03'),
(94, 85, 77, 'John_Christopher', 'Mr_Dinkan', 'Fists', '2023-09-25 22:57:37'),
(95, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-25 23:46:42'),
(96, 101, 2, 'Mr_Parunth_Vasu', 'Cruz_Annan', 'Shotgun', '2023-09-27 01:38:03'),
(97, 166, 106, 'Ammukutty_Carlos', 'Suni_Mon', 'M4', '2023-09-27 21:24:55'),
(98, 2, 103, 'Cruz_Annan', 'Appu_Kuttan', 'M4', '2023-09-27 21:57:29'),
(99, 2, 101, 'Cruz_Annan', 'Mr_Parunth_Vasu', 'M4', '2023-09-27 21:58:11'),
(100, 101, 97, 'Mr_Parunth_Vasu', 'Raju_Annan', 'M4', '2023-09-28 00:55:50'),
(101, 101, 97, 'Mr_Parunth_Vasu', 'Raju_Annan', 'M4', '2023-09-28 00:57:25'),
(102, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-09-28 00:58:48'),
(103, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'Fists', '2023-09-28 13:31:37'),
(104, 2, 176, 'Cruz_Annan', 'Stranger_44311', 'M4', '2023-09-29 00:16:53'),
(105, 97, 167, 'Raju_Annan', 'Tg_David', 'M4', '2023-09-29 00:17:01'),
(106, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'Tec-9', '2023-09-29 17:03:12'),
(107, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'Tec-9', '2023-09-29 17:07:53'),
(108, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-09-29 21:08:14'),
(109, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-29 21:08:23'),
(110, 77, 97, 'Mr_Dinkan', 'Raju_Annan', 'M4', '2023-09-29 21:09:20'),
(111, 77, 97, 'Mr_Dinkan', 'Raju_Annan', 'M4', '2023-09-29 21:09:55'),
(112, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-29 21:09:56'),
(113, 77, 97, 'Mr_Dinkan', 'Raju_Annan', 'Fists', '2023-09-29 21:11:16'),
(114, 77, 97, 'Mr_Dinkan', 'Raju_Annan', 'Fists', '2023-09-29 21:12:27'),
(115, 77, 97, 'Mr_Dinkan', 'Raju_Annan', 'M4', '2023-09-29 21:13:07'),
(116, 2, 168, 'Cruz_Annan', 'Stranger_5383', 'M4', '2023-09-29 23:00:29'),
(117, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'M4', '2023-09-29 23:22:45'),
(118, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-29 23:36:32'),
(119, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-30 23:50:39'),
(120, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:52:08'),
(121, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:52:44'),
(122, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:53:04'),
(123, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-30 23:53:31'),
(124, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-30 23:54:13'),
(125, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-30 23:55:14'),
(126, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:55:22'),
(127, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:55:34'),
(128, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-30 23:55:52'),
(129, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:56:01'),
(130, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:56:10'),
(131, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'Pistol whip', '2023-09-30 23:56:19'),
(132, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:56:29'),
(133, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-30 23:56:39'),
(134, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-30 23:56:55'),
(135, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:57:04'),
(136, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-30 23:57:15'),
(137, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:57:23'),
(138, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:57:34'),
(139, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:57:44'),
(140, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:57:55'),
(141, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-30 23:58:08'),
(142, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:58:24'),
(143, 77, 2, 'Mr_Dinkan', 'Cruz_Annan', 'M4', '2023-09-30 23:58:36'),
(144, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-30 23:59:07'),
(145, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-04 00:08:09'),
(146, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-04 00:08:27'),
(147, 97, 2, 'Raju_Annan', 'Cruz_Annan', 'M4', '2023-10-04 00:08:45'),
(148, 1, 97, 'Simon_Josh', 'Raju_Annan', 'M4', '2023-10-04 00:09:16'),
(149, 97, 1, 'Raju_Annan', 'Simon_Josh', 'M4', '2023-10-04 00:09:28'),
(150, 97, 1, 'Raju_Annan', 'Simon_Josh', 'M4', '2023-10-04 00:10:25'),
(151, 97, 1, 'Raju_Annan', 'Simon_Josh', 'M4', '2023-10-04 00:11:55'),
(152, 1, 97, 'Simon_Josh', 'Raju_Annan', 'M4', '2023-10-04 00:12:22'),
(153, 1, 97, 'Simon_Josh', 'Raju_Annan', 'M4', '2023-10-04 00:12:52'),
(154, 97, 1, 'Raju_Annan', 'Simon_Josh', 'M4', '2023-10-04 00:13:08'),
(155, 97, 1, 'Raju_Annan', 'Simon_Josh', 'M4', '2023-10-04 00:13:17'),
(156, 97, 1, 'Raju_Annan', 'Simon_Josh', 'M4', '2023-10-04 00:13:27'),
(157, 97, 1, 'Raju_Annan', 'Simon_Josh', 'M4', '2023-10-04 00:13:58'),
(158, 1, 97, 'Simon_Josh', 'Raju_Annan', 'M4', '2023-10-04 00:14:16'),
(159, 97, 1, 'Raju_Annan', 'Simon_Josh', 'M4', '2023-10-04 00:15:19'),
(160, 1, 97, 'Simon_Josh', 'Raju_Annan', 'M4', '2023-10-04 00:15:19'),
(161, 97, 1, 'Raju_Annan', 'Simon_Josh', 'M4', '2023-10-04 00:15:35'),
(162, 97, 1, 'Raju_Annan', 'Simon_Josh', 'M4', '2023-10-04 00:16:33'),
(163, 97, 1, 'Raju_Annan', 'Simon_Josh', 'Fists', '2023-10-04 00:19:21'),
(164, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-04 00:19:27'),
(165, 164, 93, 'Chekuthan_Lazer', 'Noxi_Op', 'MP5', '2023-10-04 17:22:10'),
(166, 184, 146, 'Mufi_Annan', 'Subhiksha_Miri', 'Fists', '2023-10-04 21:25:35'),
(167, 107, 176, 'Chandra_Boss', 'Stranger_26963', 'M4', '2023-10-04 23:07:10'),
(168, 176, 107, 'Tg_Charley', 'Chandra_Boss', 'Fists', '2023-10-04 23:09:50'),
(169, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'Fists', '2023-10-05 00:03:50'),
(170, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-05 00:04:27'),
(171, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-05 00:04:47'),
(172, 1, 2, 'Simon_Josh', 'Cruz_Annan', 'M4', '2023-10-06 01:19:17'),
(173, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'M4', '2023-10-06 23:51:05'),
(174, 2, 85, 'Cruz_Annan', 'John_Christopher', 'M4', '2023-10-06 23:51:30'),
(175, 2, 85, 'Cruz_Annan', 'John_Christopher', 'Minigun', '2023-10-06 23:53:12'),
(176, 1, 2, 'Simon_Josh', 'Cruz_Annan', 'M4', '2023-10-07 01:26:14'),
(177, 106, 168, 'Suni_Mon', 'Tg_Wolf', 'Shotgun', '2023-10-07 11:54:56'),
(178, 106, 168, 'Suni_Mon', 'Tg_Wolf', 'Shotgun', '2023-10-07 12:06:40'),
(179, 176, 106, 'Tg_Charley', 'Suni_Mon', 'Shotgun', '2023-10-07 12:32:03'),
(180, 176, 106, 'Tg_Charley', 'Suni_Mon', 'Shotgun', '2023-10-07 12:38:33'),
(181, 106, 168, 'Suni_Mon', 'Tg_Wolf', 'Shotgun', '2023-10-07 14:18:30'),
(182, 176, 106, 'Tg_Charley', 'Suni_Mon', 'Shotgun', '2023-10-07 14:18:52'),
(183, 176, 106, 'Tg_Charley', 'Suni_Mon', 'Fists', '2023-10-07 14:25:06'),
(184, 106, 176, 'Suni_Mon', 'Tg_Charley', 'Shotgun', '2023-10-07 14:34:48'),
(185, 176, 106, 'Tg_Charley', 'Suni_Mon', 'Shotgun', '2023-10-07 15:04:14'),
(186, 176, 106, 'Tg_Charley', 'Suni_Mon', 'Fists', '2023-10-07 15:06:52'),
(187, 164, 165, 'Chekuthan_Lazer', 'Chekuttan_vasu', 'Fists', '2023-10-07 17:10:09'),
(188, 178, 103, 'Tg_Goku', 'Appu_Kuttan', 'Shotgun', '2023-10-07 22:31:52'),
(189, 101, 178, 'Mr_Parunth_Vasu', 'Tg_Goku', 'M4', '2023-10-07 22:31:55'),
(190, 101, 176, 'Mr_Parunth_Vasu', 'Tg_Charley', 'M4', '2023-10-07 22:32:02'),
(191, 101, 176, 'Mr_Parunth_Vasu', 'Tg_Charley', 'M4', '2023-10-07 22:32:20'),
(192, 101, 178, 'Mr_Parunth_Vasu', 'Tg_Goku', 'M4', '2023-10-07 22:32:29'),
(193, 101, 103, 'Mr_Parunth_Vasu', 'Appu_Kuttan', 'M4', '2023-10-07 22:37:22'),
(194, 2, 176, 'Cruz_Annan', 'Stranger_81204', 'M4', '2023-10-08 00:00:08'),
(195, 2, 168, 'Cruz_Annan', 'Stranger_64358', 'M4', '2023-10-08 00:00:12'),
(196, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'M4', '2023-10-08 00:35:48'),
(197, 2, 109, 'Cruz_Annan', 'Jerry_Op', 'M4', '2023-10-08 10:47:04'),
(198, 88, 176, 'Henry_Fok', 'Stranger_6108', 'M4', '2023-10-08 23:08:20'),
(199, 2, 193, 'Cruz_Annan', 'Itachi_Uchiha', 'M4', '2023-10-08 23:47:12'),
(200, 93, 164, 'Noxi_Op', 'Chekuthan_Lazer', 'Fists', '2023-10-09 17:40:29'),
(201, 176, 203, 'Tg_Charley', 'Tg_Carlo', 'Shotgun', '2023-10-10 17:08:21'),
(202, 176, 203, 'Tg_Charley', 'Tg_Carlo', 'Shotgun', '2023-10-10 17:10:23'),
(203, 97, 176, 'Raju_Annan', 'Tg_Charley', 'M4', '2023-10-10 22:18:30'),
(204, 97, 2, 'Raju_Annan', 'Cruz_Annan', 'MP5', '2023-10-10 23:35:35'),
(205, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-10 23:35:58'),
(206, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-10 23:36:23'),
(207, 1, 97, 'Simon_Josh', 'Raju_Annan', 'Fists', '2023-10-10 23:52:08'),
(208, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'M4', '2023-10-11 00:30:35'),
(209, 1, 2, 'Simon_Josh', 'Cruz_Annan', 'M4', '2023-10-11 00:30:53'),
(210, 1, 2, 'Simon_Josh', 'Cruz_Annan', 'M4', '2023-10-11 00:31:05'),
(211, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'M4', '2023-10-11 22:53:17'),
(212, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'Minigun', '2023-10-11 22:57:37'),
(213, 168, 2, 'Tg_Wolf', 'Cruz_Annan', 'Fists', '2023-10-11 22:58:04'),
(214, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'Minigun', '2023-10-11 23:00:22'),
(215, 176, 2, 'Stranger_83903', 'Cruz_Annan', 'Shotgun', '2023-10-11 23:07:48'),
(216, 2, 176, 'Cruz_Annan', 'Stranger_83903', 'AK-47', '2023-10-11 23:07:56'),
(217, 2, 168, 'Cruz_Annan', 'Tg_Wolf', 'Flamethrower', '2023-10-11 23:09:36'),
(218, 176, 2, 'Tg_Charley', 'Cruz_Annan', 'Shotgun', '2023-10-11 23:10:09'),
(219, 176, 2, 'Tg_Charley', 'Cruz_Annan', 'Shotgun', '2023-10-11 23:11:14'),
(220, 176, 2, 'Tg_Charley', 'Cruz_Annan', 'Shotgun', '2023-10-11 23:11:26'),
(221, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'Cuntgun', '2023-10-11 23:11:33'),
(222, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'Grenade', '2023-10-11 23:12:44'),
(223, 2, 168, 'Cruz_Annan', 'Tg_Wolf', 'Grenade', '2023-10-11 23:13:43'),
(224, 2, 168, 'Cruz_Annan', 'Tg_Wolf', 'Satchel', '2023-10-11 23:15:10'),
(225, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'Satchel', '2023-10-11 23:15:15'),
(226, 2, 168, 'Cruz_Annan', 'Tg_Wolf', 'Satchel', '2023-10-11 23:18:43'),
(227, 2, 204, 'Cruz_Annan', 'Churali_Thankan', 'Satchel', '2023-10-11 23:19:21'),
(228, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'Satchel', '2023-10-11 23:19:21'),
(229, 2, 168, 'Cruz_Annan', 'Tg_Wolf', 'Satchel', '2023-10-11 23:19:22'),
(230, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'Tec-9', '2023-10-11 23:20:30'),
(231, 2, 87, 'Cruz_Annan', 'Devil_Dude', 'M4', '2023-10-12 22:02:48'),
(232, 2, 167, 'Cruz_Annan', 'Stranger_13433', 'M4', '2023-10-12 22:21:21'),
(233, 176, 2, 'Stranger_36283', 'Cruz_Annan', 'Shotgun', '2023-10-12 22:21:31'),
(234, 97, 176, 'Raju_Annan', 'Stranger_36283', 'M4', '2023-10-12 22:21:55'),
(235, 127, 194, 'Aibel_Bejoy', 'Dagoja_Joel', 'Shotgun', '2023-10-13 18:21:47'),
(236, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-13 22:56:51'),
(237, 97, 2, 'Raju_Annan', 'Cruz_Annan', 'M4', '2023-10-13 22:57:15'),
(238, 2, 109, 'Cruz_Annan', 'Jerry_Op', 'Tec-9', '2023-10-13 23:27:51'),
(239, 127, 194, 'Aibel_Bejoy', 'Dagoja_Joel', 'Shotgun', '2023-10-15 12:50:43'),
(240, 2, 109, 'Cruz_Annan', 'Jerry_Op', 'Fists', '2023-10-15 18:54:38'),
(241, 2, 109, 'Cruz_Annan', 'Jerry_Op', 'M4', '2023-10-15 18:55:09'),
(242, 107, 101, 'Chandra_Boss', 'Mr_Parunth_Vasu', 'Combat shotgun', '2023-10-15 22:20:07'),
(243, 107, 101, 'Chandra_Boss', 'Mr_Parunth_Vasu', 'Combat shotgun', '2023-10-15 22:20:19'),
(244, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'Helicopter Blades', '2023-10-15 23:31:08'),
(245, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'Helicopter Blades', '2023-10-15 23:36:36'),
(246, 97, 2, 'Raju_Annan', 'Cruz_Annan', 'M4', '2023-10-17 21:23:52'),
(247, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-17 21:24:18'),
(248, 97, 2, 'Raju_Annan', 'Cruz_Annan', 'M4', '2023-10-17 21:24:36'),
(249, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-17 21:25:53'),
(250, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'M4', '2023-10-17 21:26:03'),
(251, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'Colt 45', '2023-10-18 23:10:18'),
(252, 2, 176, 'Cruz_Annan', 'Tg_Charley', 'M4', '2023-10-18 23:23:07'),
(253, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'Rocket launcher', '2023-10-23 18:56:41'),
(254, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'Rocket launcher', '2023-10-23 18:56:58'),
(255, 2, 1, 'Cruz_Annan', 'Simon_Josh', 'Rocket launcher', '2023-10-23 18:57:13'),
(256, 1, 2, 'Simon_Josh', 'Cruz_Annan', 'M4', '2023-10-23 18:57:30'),
(257, 1, 2, 'Simon_Josh', 'Cruz_Annan', 'M4', '2023-10-23 18:57:43'),
(258, 1, 2, 'Simon_Josh', 'Cruz_Annan', 'M4', '2023-10-23 18:58:13'),
(259, 2, 198, 'Cruz_Annan', 'Theeppori_Akku', 'Minigun', '2023-10-23 20:02:01'),
(260, 2, 198, 'Cruz_Annan', 'Theeppori_Akku', 'Minigun', '2023-10-23 20:07:45'),
(261, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'Minigun', '2023-10-23 20:07:58'),
(262, 2, 198, 'Cruz_Annan', 'Theeppori_Akku', 'Minigun', '2023-10-23 20:12:00'),
(263, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'Minigun', '2023-10-23 20:12:28'),
(264, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'Minigun', '2023-10-23 20:12:47'),
(265, 2, 198, 'Cruz_Annan', 'Theeppori_Akku', 'Minigun', '2023-10-23 20:23:44'),
(266, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'Minigun', '2023-10-23 20:23:45'),
(267, 2, 97, 'Cruz_Annan', 'Raju_Annan', 'Minigun', '2023-10-23 20:25:06'),
(268, 198, 2, 'Theeppori_Akku', 'Cruz_Annan', 'Nightstick', '2023-10-23 20:35:09'),
(269, 2, 198, 'Cruz_Annan', 'Theeppori_Akku', 'Rocket launcher', '2023-10-23 20:35:30');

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
(1, '2023-09-07 16:26:46', 'Cruz_Annan (uid: 2) set Ml_Mathen\'s (uid: 76) helper level to 7'),
(2, '2023-09-07 16:34:48', 'Simon_Josh (uid: 1) reversed Simon_Josh\'s (uid: 1) DM punishment.'),
(3, '2023-09-08 08:46:10', 'cruz_annan (uid: 2) set Devil_Dude\'s (uid: 87) admin level to 7'),
(4, '2023-09-08 11:37:06', 'Cruz_Annan (uid: 2) set Luttappi_Gm\'s (uid: 92) helper level to 7'),
(5, '2023-09-08 11:37:32', 'Cruz_Annan (uid: 2) has made Luttappi_Gm (uid: 92) a faction moderator.'),
(6, '2023-09-08 11:41:53', 'Cruz_Annan (uid: 2) set Noxi_Op\'s (uid: 93) helper level to 7'),
(7, '2023-09-08 11:42:05', 'Cruz_Annan (uid: 2) has made Noxi_Op (uid: 93) a gang moderator.'),
(8, '2023-09-08 12:25:12', 'Noxi_Op (uid: 93) has offline set Luttappi_Gm\'s helper level to 0.'),
(9, '2023-09-08 12:25:20', 'Noxi_Op (uid: 93) has offline set Luttappi_Gm\'s helper level to 4.'),
(10, '2023-09-08 15:05:34', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 0'),
(11, '2023-09-08 15:24:47', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 1'),
(12, '2023-09-08 15:36:42', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 1'),
(13, '2023-09-08 16:18:10', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 6'),
(14, '2023-09-08 16:23:07', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 13'),
(15, '2023-09-08 16:23:10', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 14'),
(16, '2023-09-08 16:23:12', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 13'),
(17, '2023-09-08 16:23:14', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 12'),
(18, '2023-09-08 16:23:17', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 11'),
(19, '2023-09-08 16:23:33', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 11'),
(20, '2023-09-08 16:25:21', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 13'),
(21, '2023-09-08 16:25:24', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 14'),
(22, '2023-09-08 16:25:27', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 14'),
(23, '2023-09-08 16:26:42', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 11'),
(24, '2023-09-08 16:28:18', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 11'),
(25, '2023-09-08 16:31:11', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 13'),
(26, '2023-09-08 16:31:14', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 14'),
(27, '2023-09-08 16:38:59', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 14'),
(28, '2023-09-08 16:39:02', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 13'),
(29, '2023-09-08 16:39:04', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 12'),
(30, '2023-09-08 16:39:05', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 11'),
(31, '2023-09-08 16:39:07', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 10'),
(32, '2023-09-09 02:41:15', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 0'),
(33, '2023-09-09 02:41:23', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(34, '2023-09-09 02:41:30', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 2'),
(35, '2023-09-09 02:41:37', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 3'),
(36, '2023-09-09 02:41:44', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 4'),
(37, '2023-09-09 02:41:47', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 5'),
(38, '2023-09-09 02:41:52', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 6'),
(39, '2023-09-09 02:41:59', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 7'),
(40, '2023-09-09 02:42:03', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 8'),
(41, '2023-09-09 02:42:07', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 9'),
(42, '2023-09-09 02:42:13', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 10'),
(43, '2023-09-09 02:42:19', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 11'),
(44, '2023-09-09 02:42:24', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 12'),
(45, '2023-09-09 02:42:29', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 13'),
(46, '2023-09-09 02:42:34', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 14'),
(47, '2023-09-09 02:43:11', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 14'),
(48, '2023-09-09 05:04:00', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 1'),
(49, '2023-09-09 05:04:04', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 0'),
(50, '2023-09-09 05:30:31', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 2'),
(51, '2023-09-09 05:30:33', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 1'),
(52, '2023-09-09 14:22:10', 'Raju_Bhai (uid: 77) has used /givemoney to give $100000 to Raju_Bhai (uid: 77).'),
(53, '2023-09-09 14:33:42', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) admin level to 7'),
(54, '2023-09-09 14:42:38', 'Cruz_Annan (uid: 2) has given Cruz_Annan (uid: 2) their own NRG-500.'),
(55, '2023-09-09 14:47:00', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) job to 1'),
(56, '2023-09-09 14:58:51', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 12'),
(57, '2023-09-09 14:58:54', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 14'),
(58, '2023-09-09 15:42:22', 'Raju_Bhai (uid: 77) set Appu_Kuttan\'s (uid: 103) weaponrestricted to 0'),
(59, '2023-09-09 15:45:20', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) weaponrestricted to 1'),
(60, '2023-09-09 15:45:31', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) weaponrestricted to 0'),
(61, '2023-09-09 15:46:20', 'Raju_Bhai (uid: 77) set Appu_Kuttan\'s (uid: 103) weaponrestricted to 0'),
(62, '2023-09-09 15:57:58', 'Raju_Bhai (uid: 77) set Appu_Kuttan\'s (uid: 103) weaponrestricted to 1'),
(63, '2023-09-09 15:58:00', 'Raju_Bhai (uid: 77) set Appu_Kuttan\'s (uid: 103) weaponrestricted to 0'),
(64, '2023-09-09 17:19:42', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 2'),
(65, '2023-09-09 17:19:44', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 5'),
(66, '2023-09-09 17:19:46', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 6'),
(67, '2023-09-09 17:19:48', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 7'),
(68, '2023-09-09 17:19:50', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 9'),
(69, '2023-09-09 17:19:52', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 10'),
(70, '2023-09-09 17:19:54', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 11'),
(71, '2023-09-09 17:20:19', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 5'),
(72, '2023-09-09 17:20:22', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 4'),
(73, '2023-09-09 17:20:24', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 10'),
(74, '2023-09-09 17:20:26', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 11'),
(75, '2023-09-09 17:20:29', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 14'),
(76, '2023-09-09 17:20:56', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 5'),
(77, '2023-09-09 17:21:00', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 10'),
(78, '2023-09-09 17:21:04', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 5'),
(79, '2023-09-09 17:21:06', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 6'),
(80, '2023-09-09 17:21:50', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 12'),
(81, '2023-09-09 17:21:53', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 10'),
(82, '2023-09-09 17:21:55', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 9'),
(83, '2023-09-09 17:21:57', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 7'),
(84, '2023-09-09 17:21:59', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 5'),
(85, '2023-09-09 18:09:40', 'Cruz_Annan (uid: 2) set Raju_Bhai\'s (uid: 77) phone to 3429'),
(86, '2023-09-09 18:26:43', 'Cruz_Annan (uid: 2) has made Raju_Bhai (uid: 77) a faction moderator.'),
(87, '2023-09-10 05:45:40', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) gunlicense to 1'),
(88, '2023-09-10 06:06:54', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 2'),
(89, '2023-09-10 06:06:57', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 1'),
(90, '2023-09-10 06:07:55', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 13'),
(91, '2023-09-10 06:07:58', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 11'),
(92, '2023-09-10 06:08:01', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 12'),
(93, '2023-09-10 06:08:03', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 14'),
(94, '2023-09-10 06:08:09', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 9'),
(95, '2023-09-10 06:08:12', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 8'),
(96, '2023-09-10 06:08:15', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 7'),
(97, '2023-09-10 06:17:05', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) level to 2'),
(98, '2023-09-10 06:53:18', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 2'),
(99, '2023-09-10 07:58:21', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 2'),
(100, '2023-09-10 08:02:46', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) hunger to 100'),
(101, '2023-09-10 11:58:14', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) thirst to 50'),
(102, '2023-09-10 15:31:52', 'Cruz_Annan (uid: 2) has given Henry_Fok (uid: 88) their own Mesa.'),
(103, '2023-09-10 15:39:55', 'Cruz_Annan (uid: 2) set Raju_Bhai\'s (uid: 77) helper level to 7'),
(104, '2023-09-10 15:41:25', 'Cruz_Annan (uid: 2) has made Devil_Dude (uid: 87) a faction moderator.'),
(105, '2023-09-10 15:41:37', 'Cruz_Annan (uid: 2) has made Devil_Dude (uid: 87) a gang moderator.'),
(106, '2023-09-10 16:14:47', 'Simon_Josh (uid: 1) has made Simon_Josh (uid: 1) a faction moderator.'),
(107, '2023-09-10 16:50:56', 'Cruz_Annan (uid: 2) has given Sound_Toma (uid: 117) their own Sultan.'),
(108, '2023-09-10 16:51:03', 'Cruz_Annan (uid: 2) has given Sound_Toma (uid: 117) their own Infernus.'),
(109, '2023-09-10 17:03:04', 'Cruz_Annan (uid: 2) accepted Parunth_Vasu\'s (uid: 101) free namechange to Mr_Parunth_Vasu.'),
(110, '2023-09-10 17:54:59', 'Simon_Josh (uid: 1) set Raju_Annan\'s (uid: 97) gps to 1'),
(111, '2023-09-10 18:20:55', 'Dark_Devil (uid: 95) set Dark_Devil\'s (uid: 95) phone to 1'),
(112, '2023-09-11 17:54:49', 'Devil_Dude (uid: 87) set Sound_Toma\'s (uid: 117) phone to 916'),
(113, '2023-09-13 17:36:37', 'Lei_Nardo\'s account has unwhitelisted from discord.'),
(114, '2023-09-13 17:43:26', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 8'),
(115, '2023-09-13 17:43:29', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 10'),
(116, '2023-09-13 17:43:31', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 11'),
(117, '2023-09-13 17:43:33', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 12'),
(118, '2023-09-13 17:43:35', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 13'),
(119, '2023-09-13 17:43:37', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 14'),
(120, '2023-09-13 17:43:40', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 14'),
(121, '2023-09-14 17:03:38', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 2'),
(122, '2023-09-14 17:03:41', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) job to 1'),
(123, '2023-09-14 17:42:10', 'Cruz_Annan (uid: 2) reversed Raju_Bhai\'s (uid: 77) DM punishment.'),
(124, '2023-09-14 18:27:47', 'Cruz_Annan (uid: 2) set Razz_Pq\'s (uid: 147) atm to 1843'),
(125, '2023-09-16 17:02:03', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) cash to 0'),
(126, '2023-09-16 17:02:27', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) cash to -1000000000000'),
(127, '2023-09-16 17:05:29', 'Cruz_Annan (uid: 2) set Raju_Bhai\'s (uid: 77) cash to 0'),
(128, '2023-09-17 06:12:26', 'Devil_Dude (uid: 87) set Devil_Dude\'s (uid: 87) gunlicense to 1'),
(129, '2023-09-17 20:31:26', 'Raju_Bhai (uid: 77) has used /givemoney to give $5000 to Raju_Bhai (uid: 77).'),
(130, '2023-09-17 20:35:05', 'Raju_Bhai (uid: 77) set Raju_Bhai\'s (uid: 77) bank to 0'),
(131, '2023-09-17 20:43:00', 'Cruz_Annan (uid: 2) fined Cruz_Annan (uid: 2) for $727864000, reason: bug cash'),
(132, '2023-09-17 21:32:04', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) bank to 0'),
(133, '2023-09-18 20:31:22', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 10'),
(134, '2023-09-18 20:31:42', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 10'),
(135, '2023-09-18 20:32:38', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(136, '2023-09-18 21:19:19', 'John_Christopher (uid: 85) whitelist Sanju_Lal\'s account.'),
(137, '2023-09-18 21:35:57', 'Simon_Josh (uid: 1) has given Sanju_Lal (uid: 156) their own Sunrise.'),
(138, '2023-09-18 21:37:58', 'Simon_Josh (uid: 1) has given Sanju_Lal (uid: 156) their own Sultan.'),
(139, '2023-09-18 22:08:23', 'Simon_Josh (uid: 1) denied Raju_Bhai\'s (uid: 77) namechange to Mr_Dinkan.'),
(140, '2023-09-18 22:08:43', 'Sanju_Lal (uid: 156) accepted Raju_Bhai\'s (uid: 77) free namechange to Mr_Dinkan.'),
(141, '2023-09-19 20:52:41', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 3'),
(142, '2023-09-19 20:52:44', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 5'),
(143, '2023-09-19 20:52:48', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 6'),
(144, '2023-09-19 20:52:50', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 7'),
(145, '2023-09-19 20:52:54', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 8'),
(146, '2023-09-19 20:52:57', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 9'),
(147, '2023-09-19 20:52:59', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 10'),
(148, '2023-09-19 20:53:01', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 11'),
(149, '2023-09-19 22:13:44', 'Mr_Dinkan (uid: 77) has made Mr_Dinkan (uid: 77) a gang moderator.'),
(150, '2023-09-19 22:22:29', 'Mr_Dinkan (uid: 77) has used /givemoney to give $1000 to Mr_Dinkan (uid: 77).'),
(151, '2023-09-19 22:37:41', 'Cruz_Annan (uid: 2) has used /givemoney to give $345000 to Mr_Parunth_Vasu (uid: 101).'),
(152, '2023-09-19 22:41:19', 'Cruz_Annan (uid: 2) fined Mr_Parunth_Vasu (uid: 101) for $345000, reason: take back'),
(153, '2023-09-19 22:44:23', 'Cruz_Annan (uid: 2) set Mr_Parunth_Vasu\'s (uid: 101) bank to 378614'),
(154, '2023-09-20 16:09:08', 'Cruz_Annan (uid: 2) fined John_Christopher (uid: 85) for $3750000, reason: refund'),
(155, '2023-09-20 19:21:43', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(156, '2023-09-20 22:27:52', 'Cruz_Annan (uid: 2) has used /givemoney to give $100 to Cruz_Annan (uid: 2).'),
(157, '2023-09-20 23:21:50', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 10'),
(158, '2023-09-20 23:21:54', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 13'),
(159, '2023-09-20 23:21:57', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 9'),
(160, '2023-09-20 23:22:06', 'Simon_Josh (uid: 1) set Mr_Dinkan\'s (uid: 77) job to 10'),
(161, '2023-09-20 23:22:09', 'Simon_Josh (uid: 1) set Mr_Dinkan\'s (uid: 77) job to 11'),
(162, '2023-09-20 23:22:12', 'Simon_Josh (uid: 1) set Mr_Dinkan\'s (uid: 77) job to 14'),
(163, '2023-09-20 23:22:20', 'Mr_Dinkan (uid: 77) set Mr_Dinkan\'s (uid: 77) job to 14'),
(164, '2023-09-20 23:22:31', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 14'),
(165, '2023-09-20 23:39:19', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 1'),
(166, '2023-09-20 23:39:24', 'Simon_Josh (uid: 1) set Mr_Dinkan\'s (uid: 77) job to 1'),
(167, '2023-09-20 23:55:19', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) thirst to 2'),
(168, '2023-09-20 23:59:29', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) thirst to 2'),
(169, '2023-09-22 22:29:54', 'Mr_Dinkan (uid: 77) has used /givemoney to give $50000 to Mr_Dinkan (uid: 77).'),
(170, '2023-09-22 23:46:39', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 14'),
(171, '2023-09-24 20:59:14', 'Cruz_Annan (uid: 2) set Raju_Annan\'s (uid: 97) hunger to 100'),
(172, '2023-09-24 20:59:26', 'Cruz_Annan (uid: 2) set Raju_Annan\'s (uid: 97) thirst to 100'),
(173, '2023-09-24 21:06:31', 'Cruz_Annan (uid: 2) has given Mr_Dinkan (uid: 77) their own Euros.'),
(174, '2023-09-24 21:10:54', 'Cruz_Annan (uid: 2) has given Cruz_Annan (uid: 2) their own Euros.'),
(175, '2023-09-26 23:06:05', 'Cruz_Annan (uid: 2) fined Cruz_Annan (uid: 2) for $6888860, reason: /'),
(176, '2023-09-27 01:54:50', 'Cruz_Annan (uid: 2) has used /givemoney to give $10000 to Cruz_Annan (uid: 2).'),
(177, '2023-09-27 13:41:36', 'Bhaskar_Patelar\'s account has unwhitelisted from discord.'),
(178, '2023-09-27 21:38:25', 'Cruz_Annan (uid: 2) has used /givemoney to give $1000 to Cruz_Annan (uid: 2).'),
(179, '2023-09-27 21:47:13', 'Cruz_Annan (uid: 2) fined Mr_Parunth_Vasu (uid: 101) for $1000000, reason: GANG FUND'),
(180, '2023-09-28 01:09:52', 'Cruz_Annan (uid: 2) has used /givemoney to give $10000 to Raju_Annan (uid: 97).'),
(181, '2023-09-28 01:13:22', 'Cruz_Annan (uid: 2) has given Raju_Annan (uid: 97) their own Bullet.'),
(182, '2023-09-28 22:57:44', 'Cruz_Annan (uid: 2) has given Cruz_Annan (uid: 2) their own Pony.'),
(183, '2023-09-28 22:58:15', 'Mr_Dinkan (uid: 77) has given Mr_Dinkan (uid: 77) their own Pony.'),
(184, '2023-09-28 22:58:38', 'Cruz_Annan (uid: 2) has used /givemoney to give $100000 to Cruz_Annan (uid: 2).'),
(185, '2023-09-29 14:51:26', 'Raju_Annan (uid: 97) set Raju_Annan\'s (uid: 97) hunger to 100'),
(186, '2023-09-29 14:51:56', 'Raju_Annan (uid: 97) set Raju_Annan\'s (uid: 97) thirst to 100'),
(187, '2023-09-29 15:52:27', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 4'),
(188, '2023-09-29 15:52:30', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 5'),
(189, '2023-09-29 17:22:27', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) thirst to 50'),
(190, '2023-09-29 17:41:29', 'Simon_Josh (uid: 1) set Cruz_Annan\'s (uid: 2) thirst to 50'),
(191, '2023-09-29 22:49:16', 'Cruz_Annan (uid: 2) fined John_Christopher (uid: 85) for $224400 (100 percent), reason: no helmet'),
(192, '2023-09-29 22:49:19', 'Cruz_Annan (uid: 2) fined John_Christopher (uid: 85) for $0 (100 percent), reason: no helmet'),
(193, '2023-09-29 22:49:19', 'Cruz_Annan (uid: 2) fined John_Christopher (uid: 85) for $0 (100 percent), reason: no helmet'),
(194, '2023-09-29 22:53:53', 'Cruz_Annan (uid: 2) has used /givemoney to give $224400 to John_Christopher (uid: 85).'),
(195, '2023-09-30 21:17:27', 'Raju_Annan (uid: 97) set Raju_Annan\'s (uid: 97) hunger to 100'),
(196, '2023-09-30 21:17:44', 'Raju_Annan (uid: 97) set Raju_Annan\'s (uid: 97) thirst to 100'),
(197, '2023-10-01 00:37:23', 'Cruz_Annan (uid: 2) has given Tg_Wolf (uid: 168) their own Bloodring Banger.'),
(198, '2023-10-01 00:37:40', 'Cruz_Annan (uid: 2) has given Tg_Wolf (uid: 168) their own Uranus.'),
(199, '2023-10-01 00:52:11', 'Cruz_Annan (uid: 2) has given Tg_Wolf (uid: 168) their own Uranus.'),
(200, '2023-10-01 00:52:57', 'Cruz_Annan (uid: 2) has given Tg_Wolf (uid: 168) their own Uranus.'),
(201, '2023-10-01 11:51:19', 'Cruz_Annan (uid: 2) has used /givemoney to give $2500000 to TG_Mikey (uid: 180).'),
(202, '2023-10-01 11:51:54', 'Cruz_Annan (uid: 2) set TG_Mikey\'s (uid: 180) boombox to 1'),
(203, '2023-10-01 11:54:03', 'Cruz_Annan (uid: 2) set TG_Mikey\'s (uid: 180) phone to 777'),
(204, '2023-10-01 12:55:06', 'Simon_Josh (uid: 1) set Ammukutty_Carlos\'s (uid: 166) helper level to 1'),
(205, '2023-10-01 12:58:17', 'Simon_Josh (uid: 1) has given TG_Mikey (uid: 180) their own Uranus.'),
(206, '2023-10-01 12:58:37', 'Simon_Josh (uid: 1) has given TG_Mikey (uid: 180) their own NRG-500.'),
(207, '2023-10-01 12:59:32', 'Simon_Josh (uid: 1) has given TG_Mikey (uid: 180) their own Hotknife.'),
(208, '2023-10-01 13:10:05', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) helper level to 5'),
(209, '2023-10-01 13:10:09', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) helper level to 1'),
(210, '2023-10-01 13:10:13', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) helper level to 6'),
(211, '2023-10-01 13:11:07', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) helper level to 7'),
(212, '2023-10-01 13:14:01', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) helper level to 0'),
(213, '2023-10-01 17:54:23', 'Simon_Josh (uid: 1) has given Tg_David (uid: 167) their own Sultan.'),
(214, '2023-10-01 17:54:40', 'Simon_Josh (uid: 1) has given Tg_David (uid: 167) their own Alpha.'),
(215, '2023-10-01 17:55:02', 'Simon_Josh (uid: 1) has given Tg_David (uid: 167) their own Super GT.'),
(216, '2023-10-01 18:33:48', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) job to 14'),
(217, '2023-10-03 08:51:50', 'Devil_Dude (uid: 87) has used /givemoney to give $500000 to Devil_Dude (uid: 87).'),
(218, '2023-10-04 21:47:13', 'Tg_Sangi (uid: 169) whitelist Tva_Loki\'s account.'),
(219, '2023-10-04 21:47:13', 'Cruz_Annan (uid: 2) whitelist Tva_Loki\'s account.'),
(220, '2023-10-04 23:02:52', 'John_Christopher (uid: 85) set John_Christopher\'s (uid: 85) helper level to 7'),
(221, '2023-10-05 23:01:43', 'Cruz_Annan (uid: 2) has used /givemoney to give $100000 to Cruz_Annan (uid: 2).'),
(222, '2023-10-05 23:53:05', 'Cruz_Annan (uid: 2) fined Starlord_Ak (uid: 123) for $10000, reason: don\'t say this type chat here'),
(223, '2023-10-05 23:53:31', 'Cruz_Annan (uid: 2) fined Starlord_Ak (uid: 123) for $100000, reason: don\'t say this type chat here'),
(224, '2023-10-06 00:04:51', 'Simon_Josh (uid: 1) fined Starlord_Ak (uid: 123) for $10000, reason: podaaa'),
(225, '2023-10-06 22:19:47', 'Mr_Malik (uid: 0) whitelist Mr_Malik\'s account.'),
(226, '2023-10-07 14:24:54', 'Simon_Josh (uid: 1) fined Suni_Mon (uid: 106) for $10000, reason: ooc'),
(227, '2023-10-07 19:38:05', 'Devil_Dude (uid: 87) has used /givemoney to give $100000 to Devil_Dude (uid: 87).'),
(228, '2023-10-07 19:40:29', 'Devil_Dude (uid: 87) has used /givemoney to give $30000 to Devil_Dude (uid: 87).'),
(229, '2023-10-08 13:00:48', '(undercover) Simon_Josh (uid: 1) changed their name to es_Rose.'),
(230, '2023-10-08 13:03:04', '(undercover) Simon_Josh (uid: 1) changed their name to as_vil.'),
(231, '2023-10-08 13:05:31', '(undercover) Simon_Josh (uid: 1) changed their name to ake_x.'),
(232, '2023-10-08 13:06:05', '(undercover) Simon_Josh (uid: 1) changed their name to sk_suku.'),
(233, '2023-10-08 14:58:10', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own Sultan.'),
(234, '2023-10-08 16:05:51', 'Simon_Josh (uid: 1) has used /givemoney to give $50000 to Simon_Josh (uid: 1).'),
(235, '2023-10-08 16:11:47', 'Simon_Josh (uid: 1) has used /givemoney to give $50000 to Simon_Josh (uid: 1).'),
(236, '2023-10-08 20:04:37', 'Cruz_Annan (uid: 2) has given Cruz_Annan (uid: 2) their own Sultan.'),
(237, '2023-10-08 20:22:19', 'Kunnummal_Babu (uid: 199) whitelist starlord_ak\'s account.'),
(238, '2023-10-08 22:52:26', 'Cruz_Annan (uid: 2) has used /givemoney to give $1000000 to Cruz_Annan (uid: 2).'),
(239, '2023-10-08 23:01:19', 'Simon_Josh (uid: 1) has used /givemoney to give $2899990 to Simon_Josh (uid: 1).'),
(240, '2023-10-08 23:33:09', 'Simon_Josh (uid: 1) has used /givemoney to give $27899999 to Simon_Josh (uid: 1).'),
(241, '2023-10-09 15:48:46', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) their own Sultan.'),
(242, '2023-10-09 21:53:14', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 12'),
(243, '2023-10-09 21:53:19', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 14'),
(244, '2023-10-09 21:53:22', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 10'),
(245, '2023-10-09 21:53:26', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 9'),
(246, '2023-10-09 21:53:30', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 7'),
(247, '2023-10-09 21:53:34', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 3'),
(248, '2023-10-09 21:53:36', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 1'),
(249, '2023-10-09 21:53:39', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 2'),
(250, '2023-10-09 21:53:42', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 4'),
(251, '2023-10-09 21:53:44', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 5'),
(252, '2023-10-09 22:08:02', 'Cruz_Annan (uid: 2) set Cruz_Annan\'s (uid: 2) JOB to 14'),
(253, '2023-10-09 22:13:14', 'Cruz_Annan (uid: 2) set Tg_Charley\'s (uid: 176) JOB to 14'),
(254, '2023-10-09 22:57:35', 'Cruz_Annan (uid: 2) has given Tg_David (uid: 167) their own Sultan.'),
(255, '2023-10-09 23:17:46', 'Cruz_Annan (uid: 2) set Tg_Charley\'s (uid: 176) phone to 9999'),
(256, '2023-10-09 23:29:20', 'DRAGON (uid: 85) has offline set Ammukutty_Carlos\'s helper level to 0.'),
(257, '2023-10-10 10:07:42', 'John_Christopher (uid: 85) has offline set Luttappi_Gm\'s helper level to 0.'),
(258, '2023-10-10 18:31:34', 'John_Christopher (uid: 85) set Kunnummal_Babu\'s (uid: 199) helper level to 0'),
(259, '2023-10-10 18:31:44', 'John_Christopher (uid: 85) set John_Christopher\'s (uid: 85) helper level to 0'),
(260, '2023-10-10 18:31:56', 'John_Christopher (uid: 85) set John_Christopher\'s (uid: 85) helper level to 7'),
(261, '2023-10-10 18:32:07', 'John_Christopher (uid: 85) set John_Christopher\'s (uid: 85) helper level to 6'),
(262, '2023-10-10 18:32:09', 'John_Christopher (uid: 85) set John_Christopher\'s (uid: 85) helper level to 5'),
(263, '2023-10-10 18:32:19', 'John_Christopher (uid: 85) set John_Christopher\'s (uid: 85) helper level to 4'),
(264, '2023-10-10 18:32:22', 'John_Christopher (uid: 85) set John_Christopher\'s (uid: 85) helper level to 3'),
(265, '2023-10-10 18:32:26', 'John_Christopher (uid: 85) set John_Christopher\'s (uid: 85) helper level to 7'),
(266, '2023-10-10 21:16:17', 'Simon_Josh (uid: 1) set Simon_Josh\'s (uid: 1) warnings to 0'),
(267, '2023-10-10 21:16:41', 'Simon_Josh (uid: 1) set Tg_Charley\'s (uid: 176) warnings to 0'),
(268, '2023-10-11 22:24:22', 'Cruz_Annan (uid: 2) has made Raju_Annan (uid: 97) a faction moderator.'),
(269, '2023-10-15 22:38:27', 'Cruz_Annan (uid: 2) has used /givemoney to give $2500000 to Mr_Parunth_Vasu (uid: 101).'),
(270, '2023-10-15 22:39:49', 'Cruz_Annan (uid: 2) has given Mr_Parunth_Vasu (uid: 101) their own FBI Rancher.'),
(271, '2023-10-15 22:46:28', 'Cruz_Annan (uid: 2) has given Mr_Parunth_Vasu (uid: 101) their own Cheetah.'),
(272, '2023-10-15 23:30:49', 'Cruz_Annan (uid: 2) has made John_Christopher (uid: 85) a gang moderator.'),
(273, '2023-10-16 00:07:26', ' (uid: 97) whitelist Cruz_Annan1\'s account.'),
(274, '2023-10-16 00:07:26', ' (uid: 0) whitelist Cruz_Annan1\'s account.'),
(275, '2023-10-16 00:09:56', ' (uid: 85) whitelist Cruz_Annan2\'s account.'),
(276, '2023-10-16 00:09:56', ' (uid: 0) whitelist Cruz_Annan2\'s account.'),
(277, '2023-10-16 00:12:03', 'John_Christopher (uid: 85) whitelist Cruz_Annan3\'s account.'),
(278, '2023-10-16 00:12:03', ' (uid: 0) whitelist Cruz_Annan3\'s account.'),
(279, '2023-10-16 00:43:52', 'Cruz_Annan (uid: 2) has given Mr_Parunth_Vasu (uid: 101) their own Maverick.'),
(280, '2023-10-16 00:44:07', 'Cruz_Annan (uid: 2) has given Mr_Parunth_Vasu (uid: 101) their own Sandking.'),
(281, '2023-10-16 00:45:01', 'Cruz_Annan (uid: 2) set Mr_Parunth_Vasu\'s (uid: 101) boombox to 1'),
(282, '2023-10-16 00:45:20', 'Cruz_Annan (uid: 2) set Mr_Parunth_Vasu\'s (uid: 101) phone to 6666'),
(283, '2023-10-16 00:47:18', 'Cruz_Annan (uid: 2) has used /givemoney to give $200000 to Cruz_Annan (uid: 2).'),
(284, '2023-10-16 00:47:46', 'Cruz_Annan (uid: 2) has given John_Christopher (uid: 85) their own ZR-350.'),
(285, '2023-10-16 00:54:49', 'Cruz_Annan (uid: 2) has used /givemoney to give $2000000 to Cruz_Annan (uid: 2).'),
(286, '2023-10-17 11:01:32', 'John_Christopher (uid: 85) offline fined Pichathi_Shaji for $1000, reason: test');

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
(1, 93, '2023-09-08 14:22:48', 'Noxi_Op (IP: 152.58.218.150) was banned by Raju_Bhai, reason: Boss parnju'),
(2, 92, '2023-09-08 14:23:31', 'luttappi_gm (IP: 49.15.91.151) was banned by Raju_Bhai, reason: Boss parnju'),
(3, 92, '2023-09-08 14:23:40', 'Luttappi_Gm (IP: 49.15.91.151) was banned by Raju_Bhai, reason: Boss parnju'),
(4, 106, '2023-10-07 15:16:06', 'Suni_Mon (IP: 27.63.238.241) was banned by Simon_Josh, reason: toxic in ingame'),
(5, 106, '2023-10-07 15:16:06', 'Suni_Mon (IP: 27.63.238.241) was banned by Simon_Josh, reason: toxic in ingame'),
(6, 166, '2023-10-09 07:42:27', 'Ammukutty_Carlos (IP: 157.44.162.209) was banned by cruzgaming, reason: lefted');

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
(1, '2023-09-07 16:24:41', 'Raju_Bhai (uid: 77) possibly teleport hacked (distance: 118.2)'),
(2, '2023-09-07 16:24:53', 'Ml_Mathen (uid: 76) possibly teleport hacked (distance: 115.7)'),
(3, '2023-09-07 17:43:24', 'Sunny_Kuttan (uid: 78) possibly teleport hacked (distance: 122.1)'),
(4, '2023-09-07 17:46:08', 'Lsd_Saleo (uid: 79) possibly teleport hacked (distance: 113.6)'),
(5, '2023-09-08 04:19:44', 'Asg_Loki (uid: 83) possibly teleport hacked (distance: 118.2)'),
(6, '2023-09-08 04:19:48', 'Asg_Jokey (uid: 81) possibly teleport hacked (distance: 112.7)'),
(7, '2023-09-08 04:22:52', 'Tony_Kuttan (uid: 0) possibly teleport hacked (distance: 4065.3)'),
(8, '2023-09-08 05:42:44', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 114.1)'),
(9, '2023-09-08 05:46:59', 'Kotta_Damu (uid: 80) possibly teleport hacked (distance: 113.3)'),
(10, '2023-09-08 06:15:50', 'Henry_Fok (uid: 88) possibly teleport hacked (distance: 114.9)'),
(11, '2023-09-08 07:30:28', 'Chucha_Xxx (uid: 90) possibly teleport hacked (distance: 113.8)'),
(12, '2023-09-08 09:52:19', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 103.6)'),
(13, '2023-09-08 09:53:55', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 3478.7)'),
(14, '2023-09-08 11:36:54', 'Luttappi_Gm (uid: 92) possibly teleport hacked (distance: 113.7)'),
(15, '2023-09-08 12:07:31', 'Chekuthan_Lazar (uid: 91) possibly teleport hacked (distance: 115.6)'),
(16, '2023-09-08 13:27:26', 'Fafa_Zxz (uid: 94) possibly teleport hacked (distance: 113.8)'),
(17, '2023-09-09 05:05:21', 'Raju_Annan (uid: 97) possibly teleport hacked (distance: 117.6)'),
(18, '2023-09-09 05:20:14', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 751.6)'),
(19, '2023-09-09 05:37:53', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 669.1)'),
(20, '2023-09-09 06:33:18', 'Marshell_Menny (uid: 96) possibly teleport hacked (distance: 115.2)'),
(21, '2023-09-09 08:47:23', 'Appu_Kuttan (uid: 103) possibly teleport hacked (distance: 113.1)'),
(22, '2023-09-09 09:05:31', 'Sarak_Johny (uid: 104) possibly teleport hacked (distance: 115.4)'),
(23, '2023-09-09 09:13:25', 'Marshell_Menny (uid: 96) possibly used airbreak.'),
(24, '2023-09-09 09:15:15', 'Suni_Mon (uid: 106) possibly teleport hacked (distance: 119.0)'),
(25, '2023-09-09 09:27:01', 'Tony_Joseph (uid: 89) possibly teleport hacked (distance: 114.8)'),
(26, '2023-09-09 09:52:01', 'Parunth_Vasu (uid: 0) possibly teleport hacked (distance: 660.5)'),
(27, '2023-09-09 12:42:11', 'Jerry_Op (uid: 109) possibly teleport hacked (distance: 116.6)'),
(28, '2023-09-09 13:28:07', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(29, '2023-09-09 14:00:27', 'Mr_Mack (uid: 111) possibly teleport hacked (distance: 118.0)'),
(30, '2023-09-09 14:44:59', 'Mr_Max (uid: 112) possibly teleport hacked (distance: 115.7)'),
(31, '2023-09-09 16:05:33', 'Tommy_Shelby (uid: 114) possibly teleport hacked (distance: 118.3)'),
(32, '2023-09-09 17:10:46', 'Edwin_Moses (uid: 115) possibly teleport hacked (distance: 119.5)'),
(33, '2023-09-09 17:11:55', 'Edwin_Moses (uid: 115) possibly used airbreak.'),
(34, '2023-09-09 17:17:36', 'Edwin_Moses (uid: 115) possibly used airbreak.'),
(35, '2023-09-09 17:21:41', 'Edwin_Moses (uid: 115) possibly used airbreak.'),
(36, '2023-09-09 17:22:11', 'Edwin_Moses (uid: 115) possibly used airbreak.'),
(37, '2023-09-09 17:40:46', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 120.2)'),
(38, '2023-09-09 17:47:12', 'Sound_Toma (uid: 117) possibly teleport hacked (distance: 113.7)'),
(39, '2023-09-09 18:02:53', 'Odiyan_Manikya (uid: 105) possibly teleport hacked (distance: 115.9)'),
(40, '2023-09-09 18:09:12', 'Pothan_Vaava (uid: 116) possibly used airbreak.'),
(41, '2023-09-09 19:16:23', 'Parunth_Ak (uid: 118) possibly teleport hacked (distance: 119.6)'),
(42, '2023-09-10 11:46:26', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 690.5)'),
(43, '2023-09-10 11:56:04', 'Sound_Toma (uid: 0) possibly teleport hacked (distance: 724.7)'),
(44, '2023-09-10 13:19:52', 'Micheal_Rayyapan (uid: 110) possibly teleport hacked (distance: 112.5)'),
(45, '2023-09-10 14:39:39', 'Pokkiri_Thomas (uid: 0) possibly teleport hacked (distance: 4373.1)'),
(46, '2023-09-10 14:50:58', 'Pokkiri_Thomas (uid: 0) possibly teleport hacked (distance: 2069.1)'),
(47, '2023-09-10 15:26:20', 'Pothan_Vaava (uid: 116) possibly used airbreak.'),
(48, '2023-09-10 15:33:31', 'Pothan_Vaava (uid: 116) possibly teleport hacked (distance: 1050.3)'),
(49, '2023-09-10 15:47:20', 'Pothan_Vaava (uid: 116) possibly used airbreak.'),
(50, '2023-09-10 16:42:13', 'Starlord_Ak (uid: 123) possibly teleport hacked (distance: 118.0)'),
(51, '2023-09-10 16:49:19', 'Starlord_Ak (uid: 0) possibly teleport hacked (distance: 654.5)'),
(52, '2023-09-10 16:58:10', 'Jerry_Op (uid: 109) possibly teleport hacked (distance: 114.7)'),
(53, '2023-09-10 17:10:42', 'Jerry_Op (uid: 109) possibly teleport hacked (distance: 104.9)'),
(54, '2023-09-10 17:14:14', 'Jerry_Op (uid: 0) possibly teleport hacked (distance: 906.6)'),
(55, '2023-09-10 18:17:28', 'Dark_Devil (uid: 95) possibly teleport hacked (distance: 114.0)'),
(56, '2023-09-10 18:23:35', 'Robin_Tyson (uid: 125) possibly teleport hacked (distance: 117.7)'),
(57, '2023-09-10 18:45:15', 'Jerry_Op (uid: 0) possibly teleport hacked (distance: 525.6)'),
(58, '2023-09-10 18:47:55', 'Jerry_Op (uid: 109) possibly used airbreak.'),
(59, '2023-09-10 19:33:40', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 117.1)'),
(60, '2023-09-11 08:57:38', 'Parunth_Dude (uid: 126) possibly teleport hacked (distance: 113.9)'),
(61, '2023-09-11 13:30:35', 'Aibel_Bejoy (uid: 127) possibly teleport hacked (distance: 114.0)'),
(62, '2023-09-11 14:07:42', 'Sasuke_Uchiha (uid: 128) possibly teleport hacked (distance: 114.2)'),
(63, '2023-09-11 16:12:50', 'Sound_Toma (uid: 0) possibly teleport hacked (distance: 207.9)'),
(64, '2023-09-11 16:43:00', 'Asg_Tony (uid: 133) possibly teleport hacked (distance: 118.3)'),
(65, '2023-09-11 16:43:17', 'Asg_Chandru (uid: 131) possibly teleport hacked (distance: 116.1)'),
(66, '2023-09-11 16:44:52', 'Asg_Stalin (uid: 134) possibly teleport hacked (distance: 113.5)'),
(67, '2023-09-11 16:45:05', 'Asg_Usman (uid: 132) possibly teleport hacked (distance: 115.1)'),
(68, '2023-09-11 18:02:29', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 115.8)'),
(69, '2023-09-11 18:55:45', 'John_Christopher (uid: 85) possibly used airbreak.'),
(70, '2023-09-11 19:32:10', 'Chandra_Boss (uid: 107) possibly teleport hacked (distance: 408.0)'),
(71, '2023-09-12 06:37:37', 'Chandra_Boss (uid: 107) possibly teleport hacked (distance: 344.5)'),
(72, '2023-09-12 10:07:21', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 831.4)'),
(73, '2023-09-12 14:39:24', 'Sasuke_Uchiha (uid: 128) possibly teleport hacked (distance: 114.1)'),
(74, '2023-09-12 14:56:00', 'Derry_Annan (uid: 99) possibly used airbreak.'),
(75, '2023-09-12 18:23:54', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 116.7)'),
(76, '2023-09-13 14:07:41', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(77, '2023-09-13 14:23:37', 'Suni_Mon (uid: 106) possibly teleport hacked (distance: 901.5)'),
(78, '2023-09-13 15:27:52', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(79, '2023-09-13 15:31:48', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(80, '2023-09-13 16:33:37', 'Sarak_Johny (uid: 104) possibly used airbreak.'),
(81, '2023-09-13 17:27:33', 'Lei_Nardo (uid: 0) possibly teleport hacked (distance: 1101.1)'),
(82, '2023-09-13 17:52:04', 'Leo_Nardo (uid: 0) possibly teleport hacked (distance: 4255.3)'),
(83, '2023-09-13 17:54:07', 'Leo_Nardo (uid: 0) possibly teleport hacked (distance: 679.6)'),
(84, '2023-09-13 18:07:07', 'Jerry_Op (uid: 109) possibly teleport hacked (distance: 320.4)'),
(85, '2023-09-13 18:37:53', 'Leo_Nardo (uid: 0) possibly teleport hacked (distance: 592.6)'),
(86, '2023-09-14 06:27:39', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 106.2)'),
(87, '2023-09-14 06:48:59', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2055.6)'),
(88, '2023-09-14 11:53:27', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(89, '2023-09-14 11:53:34', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(90, '2023-09-14 11:54:05', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(91, '2023-09-14 11:54:33', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(92, '2023-09-14 12:07:09', 'Suni_Mon (uid: 106) possibly teleport hacked (distance: 104.8)'),
(93, '2023-09-14 12:15:14', 'Aibel_Bejoy (uid: 127) possibly teleport hacked (distance: 116.6)'),
(94, '2023-09-14 12:26:04', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(95, '2023-09-14 12:26:26', 'Sound_Toma (uid: 117) possibly teleport hacked (distance: 117.4)'),
(96, '2023-09-14 12:31:14', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(97, '2023-09-14 12:32:18', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(98, '2023-09-14 12:59:38', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(99, '2023-09-14 13:24:29', 'Cv_Aman (uid: 142) possibly teleport hacked (distance: 114.7)'),
(100, '2023-09-14 14:10:07', 'Sarakk_Annan (uid: 143) possibly teleport hacked (distance: 111.9)'),
(101, '2023-09-14 15:24:44', 'Chandra_Boss (uid: 107) possibly used airbreak.'),
(102, '2023-09-14 17:14:17', 'Jerry_Op (uid: 0) possibly teleport hacked (distance: 2785.1)'),
(103, '2023-09-14 18:10:38', 'Razz_Pq (uid: 147) possibly teleport hacked (distance: 116.8)'),
(104, '2023-09-15 06:59:40', 'Zx_Menny (uid: 137) possibly teleport hacked (distance: 117.2)'),
(105, '2023-09-15 10:55:38', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 110.0)'),
(106, '2023-09-15 11:20:21', 'Steve_Vava (uid: 149) possibly teleport hacked (distance: 117.4)'),
(107, '2023-09-15 13:14:27', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(108, '2023-09-15 13:26:02', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(109, '2023-09-15 14:28:43', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(110, '2023-09-15 16:15:58', 'Zx_Menny (uid: 137) possibly used airbreak.'),
(111, '2023-09-16 05:08:50', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 105.1)'),
(112, '2023-09-16 05:10:27', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2504.5)'),
(113, '2023-09-16 05:16:45', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2621.5)'),
(114, '2023-09-16 05:19:43', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2499.3)'),
(115, '2023-09-16 07:46:36', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(116, '2023-09-16 09:11:51', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(117, '2023-09-16 09:24:08', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(118, '2023-09-16 10:37:31', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(119, '2023-09-16 13:32:03', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 103.6)'),
(120, '2023-09-16 13:34:52', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2511.1)'),
(121, '2023-09-16 13:41:12', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2492.7)'),
(122, '2023-09-16 13:43:38', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2507.3)'),
(123, '2023-09-17 01:48:27', 'Chandra_Boss (uid: 107) possibly used airbreak.'),
(124, '2023-09-17 03:52:58', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 165.1)'),
(125, '2023-09-17 04:00:47', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 111.4)'),
(126, '2023-09-17 06:40:36', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(127, '2023-09-17 06:45:08', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(128, '2023-09-17 06:48:39', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(129, '2023-09-17 07:23:17', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(130, '2023-09-17 07:24:22', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(131, '2023-09-17 07:30:20', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(132, '2023-09-17 08:02:38', 'Suni_Mon (uid: 106) possibly teleport hacked (distance: 116.3)'),
(133, '2023-09-17 08:25:47', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 1558.0)'),
(134, '2023-09-17 16:28:34', 'Mr_Parunth_Vasu (uid: 101) possibly teleport hacked (distance: 289.9)'),
(135, '2023-09-17 16:35:35', 'Jake_Paul (uid: 139) possibly teleport hacked (distance: 118.9)'),
(136, '2023-09-17 16:40:29', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 613.9)'),
(137, '2023-09-17 18:54:22', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2524.2)'),
(138, '2023-09-17 19:00:35', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 3723.2)'),
(139, '2023-09-18 14:04:20', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2497.7)'),
(140, '2023-09-18 14:06:45', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2505.3)'),
(141, '2023-09-18 14:20:10', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2490.3)'),
(142, '2023-09-18 14:20:16', 'John_Christopher (uid: 0) possibly teleport hacked (distance: 3192.5)'),
(143, '2023-09-18 14:23:22', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2529.6)'),
(144, '2023-09-18 14:31:36', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2505.5)'),
(145, '2023-09-18 14:34:23', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2477.0)'),
(146, '2023-09-18 14:53:04', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2526.7)'),
(147, '2023-09-18 14:54:41', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 276.9)'),
(148, '2023-09-18 14:56:14', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 134.5)'),
(149, '2023-09-18 15:02:17', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2512.9)'),
(150, '2023-09-18 15:10:49', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2519.4)'),
(151, '2023-09-18 15:13:26', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2508.3)'),
(152, '2023-09-18 15:26:07', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 1657.2)'),
(153, '2023-09-18 15:28:50', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 3707.9)'),
(154, '2023-09-18 21:28:35', 'Sanju_Lal (uid: 156) possibly teleport hacked (distance: 112.0)'),
(155, '2023-09-18 22:04:18', 'John_Christopher (uid: 85) possibly used airbreak.'),
(156, '2023-09-18 22:30:46', 'Leo_Nardo (uid: 0) possibly teleport hacked (distance: 1593.6)'),
(157, '2023-09-18 22:36:26', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 654.2)'),
(158, '2023-09-19 21:49:09', 'Subhiksha_Miri (uid: 146) possibly teleport hacked (distance: 116.7)'),
(159, '2023-09-20 10:30:59', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 103.6)'),
(160, '2023-09-20 10:33:35', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2492.0)'),
(161, '2023-09-20 13:42:08', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 113.6)'),
(162, '2023-09-20 23:48:21', 'Devil_Dude (uid: 0) possibly teleport hacked (distance: 657.6)'),
(163, '2023-09-21 00:49:10', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2880.6)'),
(164, '2023-09-21 01:12:29', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 1900.3)'),
(165, '2023-09-21 01:17:24', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 111.3)'),
(166, '2023-09-21 11:06:53', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 2525.4)'),
(167, '2023-09-21 11:34:46', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 3697.5)'),
(168, '2023-09-21 17:48:05', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(169, '2023-09-21 19:03:02', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(170, '2023-09-21 19:05:41', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(171, '2023-09-21 19:07:56', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(172, '2023-09-21 19:08:01', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(173, '2023-09-21 20:56:42', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(174, '2023-09-21 23:43:42', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 102.9)'),
(175, '2023-09-22 09:16:59', 'Aibel_Bejoy (uid: 127) possibly speedhacked, speed: 316.3 km/h'),
(176, '2023-09-22 11:10:48', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 911.5)'),
(177, '2023-09-22 11:36:08', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(178, '2023-09-22 13:05:14', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 627.6)'),
(179, '2023-09-22 19:18:01', 'Mr_Dommy (uid: 160) possibly teleport hacked (distance: 115.2)'),
(180, '2023-09-23 23:19:50', 'Starlord_Ak (uid: 0) possibly teleport hacked (distance: 3156.4)'),
(181, '2023-09-23 23:41:26', 'John_Christopher (uid: 85) possibly used airbreak.'),
(182, '2023-09-24 11:57:57', 'Sarakk_Dany (uid: 162) possibly teleport hacked (distance: 119.0)'),
(183, '2023-09-24 16:02:28', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 741.1)'),
(184, '2023-09-25 09:46:31', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 1657.0)'),
(185, '2023-09-25 21:15:16', 'Tg_Wolf (uid: 168) possibly teleport hacked (distance: 119.9)'),
(186, '2023-09-25 21:29:02', 'Tg_David (uid: 167) possibly teleport hacked (distance: 122.6)'),
(187, '2023-09-25 21:53:51', 'Chekuttan_vasu (uid: 165) possibly teleport hacked (distance: 118.5)'),
(188, '2023-09-25 22:20:33', 'Tg_Sangi (uid: 169) possibly teleport hacked (distance: 115.2)'),
(189, '2023-09-25 22:36:28', 'Ammukutty_Carlos (uid: 166) possibly teleport hacked (distance: 115.2)'),
(190, '2023-09-25 23:50:40', 'Mr_Dinkan (uid: 0) possibly teleport hacked (distance: 773.7)'),
(191, '2023-09-26 09:26:20', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 113.4)'),
(192, '2023-09-26 10:30:20', 'Tg_David (uid: 167) possibly used airbreak.'),
(193, '2023-09-26 10:30:29', 'Tg_David (uid: 167) possibly used airbreak.'),
(194, '2023-09-26 12:20:01', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 1770.3)'),
(195, '2023-09-26 12:46:47', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 102.2)'),
(196, '2023-09-26 13:22:29', 'Pichathi_Shaji (uid: 170) possibly teleport hacked (distance: 116.8)'),
(197, '2023-09-26 17:34:06', 'Chekuthan_Lazer (uid: 164) possibly teleport hacked (distance: 114.3)'),
(198, '2023-09-26 20:18:57', 'Petter_Griffin (uid: 172) possibly teleport hacked (distance: 114.5)'),
(199, '2023-09-26 23:35:06', 'Subhiksha_Miri (uid: 0) possibly teleport hacked (distance: 932.2)'),
(200, '2023-09-27 14:59:35', 'Tg_David (uid: 167) possibly used airbreak.'),
(201, '2023-09-27 19:57:52', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(202, '2023-09-27 19:59:20', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(203, '2023-09-27 20:52:06', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(204, '2023-09-27 21:48:15', 'Suni_Mon (uid: 106) possibly used airbreak.'),
(205, '2023-09-27 23:28:22', 'Tg_Sanju (uid: 174) possibly teleport hacked (distance: 113.2)'),
(206, '2023-09-28 00:43:03', 'Tg_David (uid: 167) possibly teleport hacked (distance: 132.1)'),
(207, '2023-09-28 06:14:03', 'Chekuttan_vasu (uid: 0) possibly teleport hacked (distance: 971.5)'),
(208, '2023-09-28 06:18:14', 'Chekuttan_vasu (uid: 165) possibly used airbreak.'),
(209, '2023-09-28 06:20:59', 'Chekuttan_vasu (uid: 165) possibly teleport hacked (distance: 113.4)'),
(210, '2023-09-28 10:07:10', 'Devil_Dude (uid: 0) possibly teleport hacked (distance: 1551.9)'),
(211, '2023-09-28 10:18:53', 'Tg_Charley (uid: 176) possibly teleport hacked (distance: 116.7)'),
(212, '2023-09-28 11:32:15', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(213, '2023-09-28 14:11:34', 'Tg_Charley (uid: 176) possibly teleport hacked (distance: 168.1)'),
(214, '2023-09-28 14:12:27', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(215, '2023-09-28 14:41:36', 'Tg_Wolf (uid: 168) possibly used airbreak.'),
(216, '2023-09-28 14:41:43', 'Tg_Wolf (uid: 168) possibly used airbreak.'),
(217, '2023-09-28 14:44:57', 'Tg_David (uid: 167) possibly teleport hacked (distance: 162.2)'),
(218, '2023-09-28 15:06:51', 'Tg_David (uid: 167) possibly teleport hacked (distance: 222.9)'),
(219, '2023-09-28 15:11:00', 'Tg_David (uid: 167) possibly used airbreak.'),
(220, '2023-09-28 16:48:08', 'Chekuthan_Lazer (uid: 0) possibly teleport hacked (distance: 1410.2)'),
(221, '2023-09-28 16:48:10', 'Chekuttan_vasu (uid: 0) possibly teleport hacked (distance: 568.0)'),
(222, '2023-09-28 17:33:51', 'Chekuthan_Lazer (uid: 0) possibly teleport hacked (distance: 1369.3)'),
(223, '2023-09-28 17:34:14', 'Chekuthan_Lazer (uid: 0) possibly teleport hacked (distance: 1373.8)'),
(224, '2023-09-28 20:59:12', 'Tg_David (uid: 167) possibly teleport hacked (distance: 240.1)'),
(225, '2023-09-28 21:49:42', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(226, '2023-09-28 22:05:39', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(227, '2023-09-28 22:09:43', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(228, '2023-09-28 22:10:06', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(229, '2023-09-28 22:15:48', 'Tg_David (uid: 167) possibly teleport hacked (distance: 119.2)'),
(230, '2023-09-28 23:08:45', 'Tg_Charley (uid: 176) had a desynced Shotgun with 5 ammunition.'),
(231, '2023-09-28 23:08:47', 'Tg_Charley (uid: 176) had a desynced Shotgun with 5 ammunition.'),
(232, '2023-09-28 23:08:54', 'Tg_Charley (uid: 176) had a desynced Shotgun with 5 ammunition.'),
(233, '2023-09-28 23:08:59', 'Tg_Charley (uid: 176) had a desynced Shotgun with 5 ammunition.'),
(234, '2023-09-28 23:33:29', 'Tg_Charley (uid: 176) had a desynced Shotgun with 5 ammunition.'),
(235, '2023-09-28 23:37:37', 'Tg_Charley (uid: 176) had a desynced Shotgun with 5 ammunition.'),
(236, '2023-09-28 23:38:20', 'Tg_Charley (uid: 176) had a desynced Shotgun with 5 ammunition.'),
(237, '2023-09-28 23:42:15', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(238, '2023-09-28 23:42:32', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(239, '2023-09-28 23:43:22', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(240, '2023-09-28 23:44:18', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(241, '2023-09-28 23:44:27', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(242, '2023-09-28 23:44:29', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(243, '2023-09-28 23:44:58', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(244, '2023-09-28 23:45:50', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(245, '2023-09-28 23:52:03', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(246, '2023-09-28 23:52:51', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(247, '2023-09-28 23:54:04', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(248, '2023-09-28 23:54:38', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(249, '2023-09-28 23:54:50', 'Tg_Wolf (uid: 168) had a desynced Shotgun with 10 ammunition.'),
(250, '2023-09-29 01:17:21', 'John_Christopher (uid: 85) possibly used airbreak.'),
(251, '2023-09-29 12:08:53', 'Tg_Charley (uid: 176) possibly teleport hacked (distance: 117.9)'),
(252, '2023-09-29 12:08:53', 'Tg_Wolf (uid: 168) possibly teleport hacked (distance: 116.6)'),
(253, '2023-09-29 14:02:40', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(254, '2023-09-29 14:13:53', 'Tg_Wolf (uid: 168) possibly teleport hacked (distance: 227.1)'),
(255, '2023-09-29 14:16:21', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(256, '2023-09-29 14:23:58', 'John_Christopher (uid: 85) possibly used airbreak.'),
(257, '2023-09-29 16:36:08', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 1941.7)'),
(258, '2023-09-29 19:12:37', 'Tg_Wolf (uid: 168) possibly teleport hacked (distance: 120.7)'),
(259, '2023-09-29 19:33:47', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(260, '2023-09-29 21:05:32', 'Tg_David (uid: 167) possibly used airbreak.'),
(261, '2023-09-29 22:25:51', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 117.3)'),
(262, '2023-09-29 22:59:44', 'Stranger_5383 (uid: 168) possibly teleport hacked (distance: 1994.5)'),
(263, '2023-09-29 23:10:41', 'Tg_David (uid: 167) possibly used airbreak.'),
(264, '2023-09-29 23:36:13', 'Tg_David (uid: 167) possibly teleport hacked (distance: 170.3)'),
(265, '2023-09-29 23:45:08', 'Tg_Sanju (uid: 174) possibly teleport hacked (distance: 144.1)'),
(266, '2023-09-30 18:29:01', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 100.6)'),
(267, '2023-09-30 18:34:03', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 129.5)'),
(268, '2023-09-30 19:52:40', 'Speedy_Vro (uid: 179) possibly teleport hacked (distance: 121.2)'),
(269, '2023-09-30 20:28:45', 'Tg_David (uid: 167) possibly teleport hacked (distance: 159.3)'),
(270, '2023-09-30 23:37:44', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(271, '2023-10-01 07:15:17', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 4449.2)'),
(272, '2023-10-01 11:01:29', 'TG_Mikey (uid: 180) possibly teleport hacked (distance: 114.3)'),
(273, '2023-10-01 11:28:58', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(274, '2023-10-01 15:45:12', 'Dominic_Toretto (uid: 181) possibly teleport hacked (distance: 116.3)'),
(275, '2023-10-01 15:52:19', 'Damu_Pp (uid: 182) possibly teleport hacked (distance: 116.7)'),
(276, '2023-10-01 16:07:06', 'TG_Mikey (uid: 180) possibly teleport hacked (distance: 142.4)'),
(277, '2023-10-01 22:42:17', 'Tg_Wolf (uid: 168) possibly teleport hacked (distance: 119.5)'),
(278, '2023-10-02 00:55:50', 'John_Christopher (uid: 85) possibly used airbreak.'),
(279, '2023-10-02 01:14:19', 'John_Christopher (uid: 85) possibly used airbreak.'),
(280, '2023-10-02 01:16:59', 'John_Christopher (uid: 85) possibly used airbreak.'),
(281, '2023-10-02 22:45:57', 'Mufi_Annan (uid: 184) possibly teleport hacked (distance: 114.2)'),
(282, '2023-10-03 12:01:31', 'Tg_Mikey (uid: 180) possibly used airbreak.'),
(283, '2023-10-03 18:12:59', 'Noxi_Op (uid: 93) possibly used airbreak.'),
(284, '2023-10-03 20:49:42', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(285, '2023-10-03 20:57:48', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 301.5 km/h'),
(286, '2023-10-03 20:57:49', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 310.7 km/h'),
(287, '2023-10-03 20:57:50', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 317.6 km/h'),
(288, '2023-10-04 06:54:08', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 302.1 km/h'),
(289, '2023-10-04 06:54:09', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 313.5 km/h'),
(290, '2023-10-04 12:28:49', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(291, '2023-10-04 15:27:33', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(292, '2023-10-04 15:31:37', 'Tg_Charley (uid: 176) possibly teleport hacked (distance: 1860.8)'),
(293, '2023-10-04 15:42:38', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(294, '2023-10-04 16:35:50', 'Tg_Charley (uid: 176) possibly teleport hacked (distance: 115.4)'),
(295, '2023-10-04 16:54:02', 'Tg_Goku (uid: 178) possibly teleport hacked (distance: 118.9)'),
(296, '2023-10-04 17:02:57', 'Tg_David (uid: 167) possibly teleport hacked (distance: 221.6)'),
(297, '2023-10-04 19:43:04', 'Tg_David (uid: 167) possibly teleport hacked (distance: 135.3)'),
(298, '2023-10-04 20:09:13', 'Tg_David (uid: 167) possibly teleport hacked (distance: 115.2)'),
(299, '2023-10-04 21:52:02', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(300, '2023-10-04 21:53:50', 'Tva_Loki (uid: 186) possibly teleport hacked (distance: 117.0)'),
(301, '2023-10-04 22:06:28', 'Mr_Parunth_Vasu (uid: 101) possibly teleport hacked (distance: 1814.7)'),
(302, '2023-10-05 11:57:16', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(303, '2023-10-05 17:28:50', 'Mr_Lolu (uid: 187) possibly teleport hacked (distance: 120.1)'),
(304, '2023-10-05 17:33:15', 'Dj_Bhai (uid: 188) possibly teleport hacked (distance: 114.0)'),
(305, '2023-10-05 17:46:08', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 301.0 km/h'),
(306, '2023-10-05 17:46:09', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 322.2 km/h'),
(307, '2023-10-05 17:46:10', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 304.7 km/h'),
(308, '2023-10-05 17:47:21', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 312.7 km/h'),
(309, '2023-10-05 17:47:22', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 317.5 km/h'),
(310, '2023-10-05 17:47:30', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 309.3 km/h'),
(311, '2023-10-05 17:51:42', 'Tg_David (uid: 167) possibly teleport hacked (distance: 300.8)'),
(312, '2023-10-05 20:14:13', 'El_Jay (uid: 185) possibly teleport hacked (distance: 497.1)'),
(313, '2023-10-05 20:27:10', 'El_Jay (uid: 185) had a desynced Chainsaw with 9999 ammunition.'),
(314, '2023-10-05 20:27:11', 'El_Jay (uid: 185) had a desynced Deagle with 9999 ammunition.'),
(315, '2023-10-05 20:27:13', 'El_Jay (uid: 185) had a desynced Combat shotgun with 29997 ammunition.'),
(316, '2023-10-05 20:27:14', 'El_Jay (uid: 185) had a desynced Tec-9 with 29997 ammunition.'),
(317, '2023-10-05 20:27:14', 'El_Jay (uid: 185) had a desynced M4 with 19998 ammunition.'),
(318, '2023-10-05 20:27:14', 'El_Jay (uid: 185) had a desynced Sniper with 9999 ammunition.'),
(319, '2023-10-05 20:27:15', 'El_Jay (uid: 185) had a desynced Minigun with 9999 ammunition.'),
(320, '2023-10-05 20:27:15', 'El_Jay (uid: 185) had a desynced Satchel with 9999 ammunition.'),
(321, '2023-10-05 20:27:15', 'El_Jay (uid: 185) had a desynced Camera with 9999 ammunition.'),
(322, '2023-10-05 20:27:16', 'El_Jay (uid: 185) had a desynced Cane with 9999 ammunition.'),
(323, '2023-10-05 20:27:19', 'El_Jay (uid: 185) had a desynced Chainsaw with 9999 ammunition.'),
(324, '2023-10-05 20:27:19', 'El_Jay (uid: 185) had a desynced Deagle with 9999 ammunition.'),
(325, '2023-10-05 20:27:19', 'El_Jay (uid: 185) had a desynced Combat shotgun with 29997 ammunition.'),
(326, '2023-10-05 20:27:20', 'El_Jay (uid: 185) had a desynced Tec-9 with 29997 ammunition.'),
(327, '2023-10-05 20:27:20', 'El_Jay (uid: 185) had a desynced M4 with 19998 ammunition.'),
(328, '2023-10-05 20:27:20', 'El_Jay (uid: 185) had a desynced Sniper with 9999 ammunition.'),
(329, '2023-10-05 20:27:21', 'El_Jay (uid: 185) had a desynced Minigun with 9999 ammunition.'),
(330, '2023-10-05 20:27:43', 'El_Jay (uid: 0) possibly teleport hacked (distance: 300.6)'),
(331, '2023-10-05 20:30:10', 'El_Jay (uid: 0) possibly teleport hacked (distance: 3675.7)'),
(332, '2023-10-05 20:48:23', 'El_Jay (uid: 185) possibly teleport hacked (distance: 4165.1)'),
(333, '2023-10-06 14:08:49', 'Tg_Wolf (uid: 0) possibly teleport hacked (distance: 959.2)'),
(334, '2023-10-06 19:55:31', 'El_Jay (uid: 185) possibly teleport hacked (distance: 808.9)'),
(335, '2023-10-06 22:00:15', 'John_Christopher (uid: 85) possibly used airbreak.'),
(336, '2023-10-06 22:21:05', 'Itachi_Uchiha (uid: 193) possibly teleport hacked (distance: 117.3)'),
(337, '2023-10-06 22:24:41', 'Mr_Malik (uid: 191) possibly teleport hacked (distance: 114.8)'),
(338, '2023-10-06 22:34:53', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 301.6 km/h'),
(339, '2023-10-06 22:34:54', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 325.2 km/h'),
(340, '2023-10-06 22:34:55', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 347.2 km/h'),
(341, '2023-10-06 22:34:56', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 361.2 km/h'),
(342, '2023-10-06 22:34:57', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 338.9 km/h'),
(343, '2023-10-06 22:36:20', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 318.4 km/h'),
(344, '2023-10-06 22:36:21', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 330.8 km/h'),
(345, '2023-10-07 07:29:17', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 117.2)'),
(346, '2023-10-07 12:16:56', 'Itachi_Uchiha (uid: 193) possibly teleport hacked (distance: 114.5)'),
(347, '2023-10-07 13:35:45', 'Dagoja_Joel (uid: 194) possibly teleport hacked (distance: 114.5)'),
(348, '2023-10-07 14:28:38', 'Nozy_X (uid: 175) possibly teleport hacked (distance: 1050.3)'),
(349, '2023-10-07 17:18:07', 'Chekuttan_vasu (uid: 0) possibly teleport hacked (distance: 687.0)'),
(350, '2023-10-07 20:08:00', 'Simon_Josh (uid: 0) possibly teleport hacked (distance: 2216.3)'),
(351, '2023-10-07 21:38:21', 'Bilal_Ikka (uid: 196) possibly teleport hacked (distance: 115.0)'),
(352, '2023-10-07 22:24:53', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 300.0 km/h'),
(353, '2023-10-07 22:45:25', 'Dhamu_annan (uid: 197) possibly teleport hacked (distance: 115.3)'),
(354, '2023-10-07 22:46:28', 'Dhamu_annan (uid: 197) possibly used airbreak.'),
(355, '2023-10-07 22:47:58', 'Tg_Charley (uid: 176) possibly teleport hacked (distance: 112.8)'),
(356, '2023-10-07 22:54:59', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 310.0 km/h'),
(357, '2023-10-07 22:55:00', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 327.7 km/h'),
(358, '2023-10-07 22:58:38', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 306.4 km/h'),
(359, '2023-10-08 00:08:04', 'Tg_Wolf (uid: 0) possibly teleport hacked (distance: 680.9)'),
(360, '2023-10-08 00:25:17', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(361, '2023-10-08 08:44:55', 'John_Christopher (uid: 85) possibly teleport hacked (distance: 117.6)'),
(362, '2023-10-08 10:17:44', 'Itachi_Uchiha (uid: 193) possibly teleport hacked (distance: 116.6)'),
(363, '2023-10-08 11:41:22', 'Chandra_Boss (uid: 107) possibly teleport hacked (distance: 132.2)'),
(364, '2023-10-08 11:47:33', 'Chekuthan_Lazer (uid: 0) possibly teleport hacked (distance: 848.8)'),
(365, '2023-10-08 12:02:11', 'Chandra_Boss (uid: 107) possibly used airbreak.'),
(366, '2023-10-08 12:10:34', 'Chandra_Boss (uid: 107) possibly teleport hacked (distance: 481.8)'),
(367, '2023-10-08 12:59:57', 'Itachi_Uchiha (uid: 193) possibly teleport hacked (distance: 130.6)'),
(368, '2023-10-08 13:11:34', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 316.3 km/h'),
(369, '2023-10-08 13:11:35', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 338.5 km/h'),
(370, '2023-10-08 13:11:36', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 358.3 km/h'),
(371, '2023-10-08 13:11:37', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 336.5 km/h'),
(372, '2023-10-08 13:11:38', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 315.7 km/h'),
(373, '2023-10-08 13:11:39', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 314.6 km/h'),
(374, '2023-10-08 13:20:11', 'Itachi_Uchiha (uid: 193) possibly teleport hacked (distance: 114.7)'),
(375, '2023-10-08 14:02:50', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 301.3 km/h'),
(376, '2023-10-08 14:02:51', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 311.2 km/h'),
(377, '2023-10-08 14:29:42', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(378, '2023-10-08 15:34:24', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 313.5 km/h'),
(379, '2023-10-08 15:34:25', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 326.8 km/h'),
(380, '2023-10-08 15:34:26', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 336.7 km/h'),
(381, '2023-10-08 15:34:27', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 346.5 km/h'),
(382, '2023-10-08 15:34:28', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 361.0 km/h'),
(383, '2023-10-08 15:34:29', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 357.0 km/h'),
(384, '2023-10-08 15:35:09', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 307.6 km/h'),
(385, '2023-10-08 15:35:10', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 329.8 km/h'),
(386, '2023-10-08 15:35:11', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 351.0 km/h'),
(387, '2023-10-08 15:35:12', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 360.9 km/h'),
(388, '2023-10-08 15:35:13', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 361.7 km/h'),
(389, '2023-10-08 15:35:14', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 360.8 km/h'),
(390, '2023-10-08 15:35:15', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 361.4 km/h'),
(391, '2023-10-08 15:35:16', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 361.1 km/h'),
(392, '2023-10-08 15:35:17', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 360.9 km/h'),
(393, '2023-10-08 15:35:18', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 361.2 km/h'),
(394, '2023-10-08 15:35:19', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 362.0 km/h'),
(395, '2023-10-08 15:40:09', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 314.8 km/h'),
(396, '2023-10-08 15:40:10', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 335.5 km/h'),
(397, '2023-10-08 15:40:11', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 348.8 km/h'),
(398, '2023-10-08 15:40:12', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 310.7 km/h'),
(399, '2023-10-08 15:40:13', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 304.8 km/h'),
(400, '2023-10-08 15:48:51', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 309.7 km/h'),
(401, '2023-10-08 15:48:52', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 332.3 km/h'),
(402, '2023-10-08 15:48:53', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 354.3 km/h'),
(403, '2023-10-08 15:48:54', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 360.0 km/h'),
(404, '2023-10-08 18:33:32', 'Theeppori_Akku (uid: 198) possibly teleport hacked (distance: 116.8)'),
(405, '2023-10-08 20:23:12', 'Starlord_Ak (uid: 202) possibly teleport hacked (distance: 114.8)'),
(406, '2023-10-08 20:26:32', 'Tg_David (uid: 167) possibly teleport hacked (distance: 266.9)'),
(407, '2023-10-08 20:39:51', 'Starlord_Ak (uid: 0) possibly teleport hacked (distance: 4755.6)'),
(408, '2023-10-08 21:00:16', 'Itachi_Uchiha (uid: 193) possibly teleport hacked (distance: 119.0)'),
(409, '2023-10-08 21:42:15', 'Kunnummal_Babu (uid: 0) possibly teleport hacked (distance: 1672.0)'),
(410, '2023-10-08 21:47:03', 'Tg_Charley (uid: 176) possibly teleport hacked (distance: 134.3)'),
(411, '2023-10-09 08:51:43', 'Jamie_Fox (uid: 200) possibly teleport hacked (distance: 118.5)'),
(412, '2023-10-09 13:07:36', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 300.1 km/h'),
(413, '2023-10-09 18:57:56', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 328.8 km/h'),
(414, '2023-10-09 18:57:58', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 366.1 km/h'),
(415, '2023-10-09 21:03:47', 'Kunnummal_Babu (uid: 199) possibly teleport hacked (distance: 116.1)'),
(416, '2023-10-09 23:25:17', 'Tg_David (uid: 167) possibly teleport hacked (distance: 191.6)'),
(417, '2023-10-10 12:04:01', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 306.7 km/h'),
(418, '2023-10-10 12:04:02', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 336.1 km/h'),
(419, '2023-10-10 12:29:03', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 321.7 km/h'),
(420, '2023-10-10 12:29:04', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 336.8 km/h'),
(421, '2023-10-10 12:39:52', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 325.1 km/h'),
(422, '2023-10-10 12:39:53', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 365.7 km/h'),
(423, '2023-10-10 13:03:57', 'Churali_Thankan (uid: 204) possibly teleport hacked (distance: 115.0)'),
(424, '2023-10-10 16:43:21', 'Tg_Carlo (uid: 203) possibly teleport hacked (distance: 114.0)'),
(425, '2023-10-10 20:34:17', 'Tg_David (uid: 167) possibly teleport hacked (distance: 171.8)'),
(426, '2023-10-10 20:35:39', 'Kunnummal_Babu (uid: 199) possibly teleport hacked (distance: 107.5)'),
(427, '2023-10-10 21:36:55', 'Stranger_66400 (uid: 167) possibly teleport hacked (distance: 235.0)'),
(428, '2023-10-10 21:56:33', 'Scene_Britto (uid: 206) possibly teleport hacked (distance: 114.2)'),
(429, '2023-10-10 22:00:03', 'Tg_David (uid: 167) possibly teleport hacked (distance: 163.5)'),
(430, '2023-10-10 22:18:32', 'Itachi_Uchiha (uid: 193) possibly teleport hacked (distance: 116.4)'),
(431, '2023-10-10 22:24:07', 'Itachi_Uchiha (uid: 193) possibly teleport hacked (distance: 162.6)'),
(432, '2023-10-10 22:41:18', 'Itachi_Uchiha (uid: 193) possibly teleport hacked (distance: 119.6)'),
(433, '2023-10-11 17:24:31', 'Chekuttan_vasu (uid: 0) possibly teleport hacked (distance: 180.6)'),
(434, '2023-10-11 17:28:32', 'Chekuttan_vasu (uid: 0) possibly teleport hacked (distance: 505.1)'),
(435, '2023-10-11 17:31:12', 'Chekuttan_vasu (uid: 0) possibly teleport hacked (distance: 493.8)'),
(436, '2023-10-11 17:38:10', 'Chekuttan_vasu (uid: 0) possibly teleport hacked (distance: 1515.2)'),
(437, '2023-10-11 23:07:31', 'Stranger_83903 (uid: 176) possibly used airbreak.'),
(438, '2023-10-11 23:12:59', 'Tg_Wolf (uid: 0) possibly teleport hacked (distance: 633.0)'),
(439, '2023-10-12 16:15:54', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 341.0 km/h'),
(440, '2023-10-12 16:15:55', 'Tg_Charley (uid: 176) possibly speedhacked, speed: 341.9 km/h'),
(441, '2023-10-12 16:16:04', 'Itachi_Uchiha (uid: 193) possibly speedhacked, speed: 336.6 km/h'),
(442, '2023-10-12 17:29:13', 'Chekuttan_vasu (uid: 0) possibly teleport hacked (distance: 686.6)'),
(443, '2023-10-12 17:29:13', 'Chekuthan_Lazer (uid: 0) possibly teleport hacked (distance: 720.7)'),
(444, '2023-10-12 17:49:47', 'Chekuttan_vasu (uid: 165) possibly teleport hacked (distance: 114.9)'),
(445, '2023-10-12 18:04:36', 'Chekuthan_Lazer (uid: 164) possibly teleport hacked (distance: 117.9)'),
(446, '2023-10-12 18:32:52', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(447, '2023-10-12 20:00:20', 'Chekuttan_vasu (uid: 0) possibly teleport hacked (distance: 814.8)'),
(448, '2023-10-12 22:51:07', 'Devil_Dude (uid: 0) possibly teleport hacked (distance: 643.2)'),
(449, '2023-10-13 09:56:46', 'Tg_Carlo (uid: 203) possibly used airbreak.'),
(450, '2023-10-14 22:07:52', 'Tg_David (uid: 167) possibly teleport hacked (distance: 151.5)'),
(451, '2023-10-14 22:12:17', 'Kunnummal_Babu (uid: 199) possibly teleport hacked (distance: 131.7)'),
(452, '2023-10-14 22:23:42', 'Tg_David (uid: 167) possibly teleport hacked (distance: 175.0)'),
(453, '2023-10-16 00:08:26', 'Cruz_Annan1 (uid: 209) possibly teleport hacked (distance: 115.1)'),
(454, '2023-10-16 00:10:41', 'Cruz_Annan2 (uid: 210) possibly teleport hacked (distance: 114.8)'),
(455, '2023-10-16 00:12:45', 'Cruz_Annan3 (uid: 211) possibly teleport hacked (distance: 113.9)'),
(456, '2023-10-16 10:51:20', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 300.5 km/h'),
(457, '2023-10-16 10:51:41', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 314.6 km/h'),
(458, '2023-10-16 10:51:42', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 309.8 km/h'),
(459, '2023-10-16 10:52:01', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 312.4 km/h'),
(460, '2023-10-16 10:52:03', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 351.2 km/h'),
(461, '2023-10-16 10:52:04', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 379.3 km/h'),
(462, '2023-10-16 10:52:05', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 403.9 km/h'),
(463, '2023-10-16 10:52:06', 'Mr_Parunth_Vasu (uid: 101) possibly speedhacked, speed: 370.0 km/h'),
(464, '2023-10-16 19:00:50', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 315.7 km/h'),
(465, '2023-10-16 19:00:51', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 322.1 km/h'),
(466, '2023-10-16 19:00:52', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 318.4 km/h'),
(467, '2023-10-16 19:00:53', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 303.0 km/h'),
(468, '2023-10-16 19:01:32', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 314.4 km/h'),
(469, '2023-10-16 19:02:48', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 302.4 km/h'),
(470, '2023-10-16 19:02:49', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 322.7 km/h'),
(471, '2023-10-16 19:02:51', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 341.7 km/h'),
(472, '2023-10-16 19:02:52', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 357.6 km/h'),
(473, '2023-10-16 19:02:53', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 369.8 km/h'),
(474, '2023-10-16 19:02:54', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 333.5 km/h'),
(475, '2023-10-16 19:03:13', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 301.7 km/h'),
(476, '2023-10-16 19:03:14', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 318.5 km/h'),
(477, '2023-10-16 19:03:15', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 331.5 km/h'),
(478, '2023-10-16 19:03:16', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 326.4 km/h'),
(479, '2023-10-16 19:03:17', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 304.1 km/h'),
(480, '2023-10-16 19:28:16', 'Suni_Mon (uid: 106) possibly speedhacked, speed: 302.4 km/h'),
(481, '2023-10-16 20:25:20', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 306.4 km/h'),
(482, '2023-10-16 20:25:21', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 325.0 km/h'),
(483, '2023-10-16 20:25:22', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 344.2 km/h'),
(484, '2023-10-16 20:25:23', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 359.4 km/h'),
(485, '2023-10-16 20:25:24', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 373.0 km/h'),
(486, '2023-10-16 20:25:37', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 312.0 km/h'),
(487, '2023-10-16 20:25:38', 'Chandra_Boss (uid: 107) possibly speedhacked, speed: 304.0 km/h'),
(488, '2023-10-17 20:12:39', 'Derry_Annan (uid: 99) possibly speedhacked, speed: 314.1 km/h'),
(489, '2023-10-17 20:12:40', 'Derry_Annan (uid: 99) possibly speedhacked, speed: 332.8 km/h'),
(490, '2023-10-18 02:09:53', 'Mr_Dommy (uid: 160) possibly teleport hacked (distance: 120.1)'),
(491, '2023-10-19 22:50:55', 'Tg_Charley (uid: 176) possibly used airbreak.'),
(492, '2023-10-21 11:20:05', 'Mr_Michael (uid: 217) possibly teleport hacked (distance: 113.5)'),
(493, '2023-10-21 12:08:16', 'Mr_Michael (uid: 0) possibly teleport hacked (distance: 485.0)'),
(494, '2023-10-21 12:09:29', 'Mr_Michael (uid: 0) possibly teleport hacked (distance: 496.2)'),
(495, '2023-10-21 12:16:40', 'Mr_Michael (uid: 0) possibly teleport hacked (distance: 1998.4)'),
(496, '2023-10-21 22:52:57', 'Mr_Michael (uid: 217) possibly used airbreak.'),
(497, '2023-10-21 22:53:37', 'Mr_Michael (uid: 0) possibly teleport hacked (distance: 2987.9)'),
(498, '2023-10-21 22:57:00', 'Jerry_Op (uid: 0) possibly teleport hacked (distance: 2613.0)'),
(499, '2023-10-23 13:27:59', 'Itachi_Uchiha (uid: 193) possibly teleport hacked (distance: 111.1)'),
(500, '2023-10-23 19:10:32', 'Theeppori_Akku (uid: 198) possibly teleport hacked (distance: 120.3)'),
(501, '2023-10-23 19:12:53', 'Theeppori_Akku (uid: 198) possibly teleport hacked (distance: 116.4)'),
(502, '2023-10-25 19:47:17', 'Itachi_Uchiha (uid: 193) possibly used airbreak.');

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
(1, '2023-09-10 06:14:41', 'Raju_Bhai (uid: 77) kicked Raju_Bhai (uid: 77) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(2, '2023-09-10 16:18:03', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP MECHANIC SERVICE (id: 4) as rank Chief Mechanic (5).'),
(3, '2023-09-10 17:44:03', 'Sound_Toma (uid: 117) has invited Pokkiri_Thomas (uid: 122) to NCRP MEDICAL DEPARTMENT (id: 2).'),
(4, '2023-09-10 17:44:51', 'Sound_Toma (uid: 117) has set Pokkiri_Thomas\'s (uid: 122) rank in NCRP MEDICAL DEPARTMENT (id: 2) to HEAD DOCTOR (4).'),
(5, '2023-09-10 17:47:37', 'Sound_Toma (uid: 117) kicked Pokkiri_Thomas (uid: 122) from NCRP MEDICAL DEPARTMENT (id: 2) as rank HEAD DOCTOR (4).'),
(6, '2023-09-10 17:47:58', 'Sound_Toma (uid: 117) has invited Pokkiri_Thomas (uid: 122) to NCRP MEDICAL DEPARTMENT (id: 2).'),
(7, '2023-09-10 17:48:04', 'Sound_Toma (uid: 117) has set Pokkiri_Thomas\'s (uid: 122) rank in NCRP MEDICAL DEPARTMENT (id: 2) to HEAD DOCTOR (4).'),
(8, '2023-09-10 18:03:32', 'Sound_Toma (uid: 117) kicked Pokkiri_Thomas (uid: 122) from NCRP MEDICAL DEPARTMENT (id: 2) as rank HEAD DOCTOR (4).'),
(9, '2023-09-10 18:39:36', 'Cruz_Annan (uid: 2) has invited Pokkiri_Thomas (uid: 122) to NCRP POLICE DEPARTMENT (id: 1).'),
(10, '2023-09-12 15:27:18', 'John_Christopher (uid: 85) kicked Devil_Dude (uid: 87) from NCRP MECHANIC SERVICE (id: 4) as rank Senior Mechanic (4).'),
(11, '2023-09-14 17:03:21', 'Raju_Bhai (uid: 77) kicked Raju_Bhai (uid: 77) from NCRP POLICE DEPARTMENT (id: 1) as rank ADGP (5).'),
(12, '2023-09-16 14:02:13', 'John_Christopher (uid: 85) has invited Derry_Annan (uid: 99) to NCRP MECHANIC SERVICE (id: 4).'),
(13, '2023-09-16 14:07:01', 'Raju_Bhai (uid: 77) kicked Raju_Bhai (uid: 77) from NCRP MECHANIC SERVICE (id: 4) as rank C.E.O (5).'),
(14, '2023-09-16 17:34:58', 'John_Christopher (uid: 85) has invited Raju_Bhai (uid: 77) to NCRP MECHANIC SERVICE (id: 4).'),
(15, '2023-09-17 16:12:13', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP MECHANIC SERVICE (id: 4) as rank C.E.O (5).'),
(16, '2023-09-18 19:54:03', 'Raju_Bhai (uid: 77) kicked Raju_Bhai (uid: 77) from NCRP POLICE DEPARTMENT (id: 1) as rank ADGP (5).'),
(17, '2023-09-19 18:37:58', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP MECHANIC SERVICE (id: 4) as rank C.E.O (5).'),
(18, '2023-09-20 18:54:42', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(19, '2023-09-20 22:24:23', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from NCRP MECHANIC SERVICE (id: 4) as rank C.E.O (5).'),
(20, '2023-09-22 14:37:13', 'Simon_Josh (uid: 1) set the income tax rate to 20 percent.'),
(21, '2023-09-26 12:36:00', 'John_Christopher (uid: 85) offline kicked Derry_Annan (uid: 99) from NCRP MECHANIC SERVICE (id: 4) as rank Trainee Mechanic (0).'),
(22, '2023-09-27 13:22:42', 'John_Christopher (uid: 85) offline kicked Mr_Dinkan (uid: 77) from NCRP MECHANIC SERVICE (id: 4) as rank C.E.O (5).'),
(23, '2023-09-28 11:00:54', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP GOVERNMENT (id: 5) as rank Prime minister (5).'),
(24, '2023-09-28 22:57:29', 'Mr_Dinkan (uid: 77) kicked Mr_Dinkan (uid: 77) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(25, '2023-09-29 00:20:20', 'Cruz_Annan (uid: 2) has taken Tg_David\'s (uid: 167) dirty cash.'),
(26, '2023-09-29 00:20:30', 'Cruz_Annan (uid: 2) has taken Tg_David\'s (uid: 167) weapons.'),
(27, '2023-09-29 00:21:03', 'Raju_Annan (uid: 97) has taken Tg_Charley\'s (uid: 176) weapons.'),
(28, '2023-09-29 00:27:16', 'Cruz_Annan (uid: 2) kicked Tg_Wolf (uid: 168) from NCRP POLICE DEPARTMENT (id: 1) as rank CONSTABLE (1).'),
(29, '2023-09-29 18:08:36', 'Mr_Dinkan (uid: 77) kicked Mr_Dinkan (uid: 77) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(30, '2023-09-29 21:39:07', 'Cruz_Annan (uid: 2) has set Raju_Annan\'s (uid: 97) rank in NCRP POLICE DEPARTMENT (id: 1) to ADGP (5).'),
(31, '2023-09-29 22:39:27', 'Cruz_Annan (uid: 2) has invited Henry_Fok (uid: 88) to NCRP POLICE DEPARTMENT (id: 1).'),
(32, '2023-09-29 23:06:21', 'Henry_Fok (uid: 88) has charged Stranger_92621 (uid: 176) with 1'),
(33, '2023-09-29 23:21:11', 'Cruz_Annan (uid: 2) has taken Tg_Charley\'s (uid: 176) dirty cash.'),
(34, '2023-09-29 23:32:52', 'Cruz_Annan (uid: 2) withdraws 1000000 dirtycash from the faction stash.'),
(35, '2023-09-29 23:33:03', 'Cruz_Annan (uid: 2) withdraws 1000000 dirtycash from the faction stash.'),
(36, '2023-09-29 23:33:18', 'Cruz_Annan (uid: 2) withdraws 1000000 dirtycash from the faction stash.'),
(37, '2023-09-29 23:33:43', 'Cruz_Annan (uid: 2) withdraws 330000 dirtycash from the faction stash.'),
(38, '2023-09-29 23:40:04', 'Simon_Josh (uid: 1) has withdrawn $3300000 from the tax vault, reason: tax withdraw'),
(39, '2023-09-29 23:43:32', 'Simon_Josh (uid: 1) has deposited $10000000 in the tax vault.'),
(40, '2023-09-29 23:48:09', 'Simon_Josh (uid: 1) set the income tax rate to 13 percent.'),
(41, '2023-09-30 15:58:27', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP GOVERNMENT (id: 5) as rank Prime minister (5).'),
(42, '2023-09-30 22:49:49', 'Mr_Dinkan (uid: 77) offline kicked Henry_Fok (uid: 88) from NCRP POLICE DEPARTMENT (id: 1) as rank TRAINEE (0).'),
(43, '2023-09-30 22:50:03', 'Mr_Dinkan (uid: 77) offline kicked Pokkiri_Thomas (uid: 122) from NCRP POLICE DEPARTMENT (id: 1) as rank TRAINEE (0).'),
(44, '2023-09-30 22:50:22', 'Cruz_Annan (uid: 2) offline kicked Luttappi_Gm (uid: 92) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(45, '2023-09-30 22:50:39', 'Mr_Dinkan (uid: 77) offline kicked Noxi_Op (uid: 93) from NCRP POLICE DEPARTMENT (id: 1) as rank SI (4).'),
(46, '2023-10-01 17:00:37', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP MECHANIC SERVICE (id: 4) as rank C.E.O (5).'),
(47, '2023-10-02 23:31:07', 'Mr_Dinkan (uid: 77) kicked John_Christopher (uid: 85) from NCRP MECHANIC SERVICE (id: 4) as rank C.E.O (5).'),
(48, '2023-10-03 22:15:40', 'Cruz_Annan (uid: 2) has taken Stranger_22855\'s (uid: 176) weapons.'),
(49, '2023-10-03 22:16:47', 'Cruz_Annan (uid: 2) has taken Stranger_22855\'s (uid: 176) 0 grams of meth.'),
(50, '2023-10-03 22:17:11', 'Cruz_Annan (uid: 2) has taken Stranger_22855\'s (uid: 176) 0 grams of meth.'),
(51, '2023-10-03 22:34:18', 'Cruz_Annan (uid: 2) has taken Tg_Charley\'s (uid: 176) gun license.'),
(52, '2023-10-03 22:35:32', 'Cruz_Annan (uid: 2) has taken Tg_Charley\'s (uid: 176) 0 grams of meth.'),
(53, '2023-10-03 23:00:18', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(54, '2023-10-04 22:09:11', 'JOKER (uid: 97) has taken Mr_Parunth_Vasu\'s (uid: 101) weapons.'),
(55, '2023-10-04 22:48:09', 'Devil_Dude (uid: 87) kicked Devil_Dude (uid: 87) from NCRP MEDICAL DEPARTMENT (id: 2) as rank CHIEF DOCTOR (5).'),
(56, '2023-10-07 12:13:13', 'Raju_Annan (uid: 97) has taken Tg_Charley\'s (uid: 176) weapons.'),
(57, '2023-10-07 12:13:54', 'Raju_Annan (uid: 97) has taken Tg_Charley\'s (uid: 176) weapons.'),
(58, '2023-10-07 13:20:52', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(59, '2023-10-07 21:51:59', 'Cruz_Annan (uid: 2) has invited Henry_Fok (uid: 88) to NCRP POLICE DEPARTMENT (id: 1).'),
(60, '2023-10-07 22:32:12', 'Simon_Josh (uid: 1) has invited Mufi_Annan (uid: 184) to NCRP MECHANIC SERVICE (id: 4).'),
(61, '2023-10-07 23:37:19', 'Cruz_Annan (uid: 2) has invited Itachi_Uchiha (uid: 193) to NCRP POLICE DEPARTMENT (id: 1).'),
(62, '2023-10-08 00:02:21', 'Cruz_Annan (uid: 2) has taken Tg_Wolf\'s (uid: 168) dirty cash.'),
(63, '2023-10-08 00:02:33', 'Cruz_Annan (uid: 2) has taken Tg_Wolf\'s (uid: 168) weapons.'),
(64, '2023-10-08 00:02:50', 'Cruz_Annan (uid: 2) has taken Tg_Wolf\'s (uid: 168) 0 grams of pot.'),
(65, '2023-10-08 00:03:00', 'Simon_Josh (uid: 1) has deposited $5600000 in the tax vault.'),
(66, '2023-10-08 00:03:34', 'Cruz_Annan (uid: 2) has taken Tg_Wolf\'s (uid: 168) 4 grams of meth.'),
(67, '2023-10-08 00:05:03', 'Cruz_Annan (uid: 2) has taken Tg_Charley\'s (uid: 176) dirty cash.'),
(68, '2023-10-08 00:05:16', 'Cruz_Annan (uid: 2) has taken Tg_Charley\'s (uid: 176) weapons.'),
(69, '2023-10-08 00:05:25', 'Cruz_Annan (uid: 2) has taken Tg_Charley\'s (uid: 176) 0 grams of meth.'),
(70, '2023-10-08 22:51:55', 'Simon_Josh (uid: 1) kicked Cruz_Annan (uid: 2) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(71, '2023-10-08 22:52:20', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(72, '2023-10-08 23:02:47', 'Simon_Josh (uid: 1) has deposited $2900000 in the tax vault.'),
(73, '2023-10-08 23:32:49', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(74, '2023-10-09 00:09:42', 'Simon_Josh (uid: 1) deposited $101 in the faction stash.'),
(75, '2023-10-09 00:09:58', 'Simon_Josh (uid: 1) deposited 5000000 dirtycash in the faction stash.'),
(76, '2023-10-09 00:10:41', 'Simon_Josh (uid: 1) deposited 68159 dirtycash in the faction stash.'),
(77, '2023-10-10 17:04:32', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from NCRP GOVERNMENT (id: 5) as rank Prime minister (5).'),
(78, '2023-10-12 00:04:44', 'Churali_Thankan (uid: 204) has set Churali_Thankan\'s (uid: 204) rank in NCRP MEDICAL DEPARTMENT (id: 2) to CHIEF DOCTOR (5).'),
(79, '2023-10-12 22:28:43', 'Raju_Annan (uid: 97) has taken Tg_Charley\'s (uid: 176) weapons.'),
(80, '2023-10-12 22:29:47', 'Raju_Annan (uid: 97) has taken Tg_Charley\'s (uid: 176) gun license.'),
(81, '2023-10-12 22:30:36', 'Cruz_Annan (uid: 2) has taken Tg_David\'s (uid: 167) gun license.'),
(82, '2023-10-12 22:30:50', 'Cruz_Annan (uid: 2) has taken Tg_David\'s (uid: 167) weapons.'),
(83, '2023-10-12 22:35:00', 'Cruz_Annan (uid: 2) has taken Tg_David\'s (uid: 167) gun license.'),
(84, '2023-10-12 22:35:09', 'Cruz_Annan (uid: 2) has taken Tg_Charley\'s (uid: 176) gun license.'),
(85, '2023-10-13 23:12:23', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from NCRP POLICE DEPARTMENT (id: 1) as rank DGP (6).'),
(86, '2023-10-17 10:57:37', 'John_Christopher (uid: 85) offline kicked Mufi_Annan (uid: 184) from NCRP MECHANIC SERVICE (id: 4) as rank Trainee Mechanic (0).'),
(87, '2023-10-23 19:41:14', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from NCRP MEDICAL DEPARTMENT (id: 2) as rank CHIEF DOCTOR (5).'),
(88, '2023-10-23 19:57:06', 'Cruz_Annan (uid: 2) has started a live interview with Theeppori_Akku (uid: 198)'),
(89, '2023-10-23 20:21:36', 'Theeppori_Akku (uid: 198) has charged Cruz_Annan (uid: 2) with petti'),
(90, '2023-10-23 20:21:37', 'Theeppori_Akku (uid: 198) has charged Cruz_Annan (uid: 2) with petti'),
(91, '2023-10-23 20:21:38', 'Theeppori_Akku (uid: 198) has charged Cruz_Annan (uid: 2) with petti'),
(92, '2023-10-23 20:24:49', 'Raju_Annan (uid: 97) has taken Cruz_Annan\'s (uid: 2) weapons.');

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
(1, '2023-09-10 17:51:48', 'Mr_Parunth_Vasu (uid: 101) has invited Appu_Kuttan (uid: 103) to TVA (id: 1).'),
(2, '2023-09-10 17:52:06', 'Mr_Parunth_Vasu (uid: 101) has set Appu_Kuttan\'s (uid: 103) rank in TVA (id: 1) to Unspecified (5).'),
(3, '2023-09-10 17:52:25', 'Mr_Parunth_Vasu (uid: 101) has set Appu_Kuttan\'s (uid: 103) rank in TVA (id: 1) to Unspecified (6).'),
(4, '2023-09-10 17:55:55', 'Stranger_58394 (uid: 103) has set Stranger_58394\'s (uid: 103) rank in TVA (id: 1) to CO-LEADER (5).'),
(5, '2023-09-10 17:59:46', 'Mr_Parunth_Vasu (uid: 101) has set Appu_Kuttan\'s (uid: 103) rank in TVA (id: 1) to LEADER (6).'),
(6, '2023-09-10 18:07:02', 'Appu_Kuttan (uid: 103) has set Appu_Kuttan\'s (uid: 103) rank in TVA (id: 1) to CO-LEADER (5).'),
(7, '2023-09-11 18:57:09', 'Mr_Parunth_Vasu (uid: 101) has invited Chandra_Boss (uid: 107) to TVA (id: 1).'),
(8, '2023-09-11 19:10:43', 'Mr_Parunth_Vasu (uid: 101) has set Chandra_Boss\'s (uid: 107) rank in TVA (id: 1) to HITMAN (4).'),
(9, '2023-09-12 14:54:24', 'Mr_Parunth_Vasu (uid: 101) has invited Derry_Annan (uid: 99) to TVA (id: 1).'),
(10, '2023-09-12 15:32:35', 'Stranger_29773 (uid: 103) kicked Derry_Annan (uid: 99) from TVA (id: 1) as rank THARA (0).'),
(11, '2023-09-13 14:07:25', 'Mr_Parunth_Vasu (uid: 101) has invited Suni_Mon (uid: 106) to TVA (id: 1).'),
(12, '2023-09-13 14:08:09', 'Mr_Parunth_Vasu (uid: 101) has set Suni_Mon\'s (uid: 106) rank in TVA (id: 1) to FIGHTER (2).'),
(13, '2023-09-13 14:08:47', 'Mr_Parunth_Vasu (uid: 101) has invited Derry_Annan (uid: 99) to TVA (id: 1).'),
(14, '2023-09-13 14:10:43', 'Mr_Parunth_Vasu (uid: 101) has set Derry_Annan\'s (uid: 99) rank in TVA (id: 1) to HARDWORKER (3).'),
(15, '2023-09-13 20:33:26', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from TVA (id: 1) as rank LEADER (6).'),
(16, '2023-09-16 14:01:46', 'Mr_Parunth_Vasu (uid: 101) kicked Derry_Annan (uid: 99) from TVA (id: 1) as rank HARDWORKER (3).'),
(17, '2023-09-22 19:23:10', 'Mr_Parunth_Vasu (uid: 101) has invited Mr_Dommy (uid: 160) to TVA (id: 1).'),
(18, '2023-09-22 21:38:41', 'Mr_Parunth_Vasu (uid: 101) has invited Mr_Mack (uid: 111) to TVA (id: 1).'),
(19, '2023-09-22 21:40:44', 'Mr_Dinkan (uid: 77) kicked Mr_Dinkan (uid: 77) from TVA (id: 1) as rank LEADER (6).'),
(20, '2023-09-22 21:40:46', 'Mr_Parunth_Vasu (uid: 101) has set Mr_Mack\'s (uid: 111) rank in TVA (id: 1) to HITMAN (4).'),
(21, '2023-09-25 21:39:42', 'Mr_Dinkan (uid: 77) kicked Mr_Dinkan (uid: 77) from TVA (id: 1) as rank LEADER (6).'),
(22, '2023-09-28 00:13:31', 'Mr_Dinkan (uid: 77) has invited Tg_David (uid: 167) to TG (id: 2).'),
(23, '2023-09-28 00:14:48', 'Tg_David (uid: 167) has invited Tg_Wolf (uid: 168) to TG (id: 2).'),
(24, '2023-09-28 10:38:35', 'Tg_David (uid: 167) has invited Tg_Charley (uid: 176) to TG (id: 2).'),
(25, '2023-09-28 11:06:26', 'Tg_David (uid: 167) has set Tg_Charley\'s (uid: 176) rank in TG (id: 2) to co leader (5).'),
(26, '2023-09-28 11:06:40', 'Tg_David (uid: 167) has set Tg_Wolf\'s (uid: 168) rank in TG (id: 2) to co leader (5).'),
(27, '2023-09-28 13:25:42', 'Mr_Parunth_Vasu (uid: 101) has invited Derry_Annan (uid: 99) to TVA (id: 1).'),
(28, '2023-09-28 21:19:40', 'Tg_David (uid: 167) has invited Tg_Sanju (uid: 174) to TG (id: 2).'),
(29, '2023-09-28 22:54:24', 'Mr_Dinkan (uid: 77) kicked Mr_Dinkan (uid: 77) from TG (id: 2) as rank LEADER (6).'),
(30, '2023-09-29 15:39:50', 'Cruz_Annan (uid: 2) has invited Simon_Josh (uid: 1) to TVA (id: 1).'),
(31, '2023-09-29 15:45:18', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from TVA (id: 1) as rank CO-LEADER (5).'),
(32, '2023-09-29 18:08:28', 'Mr_Dinkan (uid: 77) kicked Mr_Dinkan (uid: 77) from TG (id: 2) as rank LEADER (6).'),
(33, '2023-09-29 21:11:54', 'Cruz_Annan (uid: 2) kicked Mr_Dinkan (uid: 77) from TG (id: 2) as rank LEADER (6).'),
(34, '2023-09-29 21:11:58', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from TG (id: 2) as rank LEADER (6).'),
(35, '2023-09-29 21:42:13', 'Tg_Charley (uid: 176) deposits 50 grams of pot in the gang stash.'),
(36, '2023-09-30 16:02:39', 'Tg_Charley (uid: 176) deposits 39 grams of meth in the gang stash.'),
(37, '2023-09-30 20:12:06', 'Tg_David (uid: 167) deposits 20 grams of pot in the gang stash.'),
(38, '2023-09-30 20:12:42', 'Tg_David (uid: 167) deposits 9 grams of pot in the gang stash.'),
(39, '2023-09-30 20:12:54', 'Tg_David (uid: 167) deposits 18 grams of meth in the gang stash.'),
(40, '2023-09-30 20:26:37', 'Tg_David (uid: 167) has invited Nozy_X (uid: 175) to TG (id: 2).'),
(41, '2023-09-30 21:10:08', 'Tg_David (uid: 167) has invited Speedy_Vro (uid: 179) to TG (id: 2).'),
(42, '2023-10-01 14:39:33', 'Tg_David (uid: 167) has invited TG_Mikey (uid: 180) to TG (id: 2).'),
(43, '2023-10-04 16:55:49', 'Tg_Wolf (uid: 168) has invited Tg_Goku (uid: 178) to TG (id: 2).'),
(44, '2023-10-04 16:57:44', 'Tg_Wolf (uid: 168) has set Tg_Goku\'s (uid: 178) rank in TG (id: 2) to Unspecified (4).'),
(45, '2023-10-04 17:06:41', 'Tg_David (uid: 167) has set Nozy_X\'s (uid: 175) rank in TG (id: 2) to Unspecified (4).'),
(46, '2023-10-04 17:07:02', 'Tg_Wolf (uid: 168) has set Tg_Wolf\'s (uid: 168) rank in TG (id: 2) to Unspecified (4).'),
(47, '2023-10-04 17:07:31', 'Tg_Wolf (uid: 168) has set Tg_Wolf\'s (uid: 168) rank in TG (id: 2) to Unspecified (3).'),
(48, '2023-10-04 17:07:36', 'Tg_David (uid: 167) has set Tg_Goku\'s (uid: 178) rank in TG (id: 2) to Unspecified (4).'),
(49, '2023-10-04 17:09:22', 'Tg_Goku (uid: 178) withdraws 25 grams of meth from the gang stash.'),
(50, '2023-10-04 17:09:30', 'Tg_Goku (uid: 178) withdraws 25 grams of pot from the gang stash.'),
(51, '2023-10-04 17:15:08', 'Nozy_X (uid: 175) withdraws 15 grams of pot from the gang stash.'),
(52, '2023-10-04 17:15:23', 'Nozy_X (uid: 175) withdraws 10 grams of meth from the gang stash.'),
(53, '2023-10-04 19:24:54', 'Tg_David (uid: 167) has invited Tg_Sangi (uid: 169) to TG (id: 2).'),
(54, '2023-10-04 20:05:22', 'Tg_Charley (uid: 176) deposits 49 grams of meth in the gang stash.'),
(55, '2023-10-04 20:05:51', 'Tg_Charley (uid: 176) deposits 29 grams of pot in the gang stash.'),
(56, '2023-10-04 21:47:24', 'Tg_Charley (uid: 176) withdraws 30 grams of pot from the gang stash.'),
(57, '2023-10-04 21:47:46', 'Tg_Charley (uid: 176) withdraws 20 grams of pot from the gang stash.'),
(58, '2023-10-04 21:54:11', 'Simon_Josh (uid: 1) kicked Suni_Mon (uid: 106) from TVA (id: 1) as rank FIGHTER (2).'),
(59, '2023-10-04 21:54:17', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from TVA (id: 1) as rank LEADER (6).'),
(60, '2023-10-04 21:54:29', 'Appu_Kuttan (uid: 103) has invited Tva_Loki (uid: 186) to TVA (id: 1).'),
(61, '2023-10-04 22:47:05', 'Devil_Dude (uid: 87) kicked Devil_Dude (uid: 87) from TVA (id: 1) as rank LEADER (6).'),
(62, '2023-10-05 19:28:44', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from TG (id: 2) as rank LEADER (6).'),
(63, '2023-10-06 22:29:52', 'Mr_Parunth_Vasu (uid: 101) has invited Mr_Malik (uid: 191) to TVA (id: 1).'),
(64, '2023-10-07 00:27:20', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from TG (id: 2) as rank LEADER (6).'),
(65, '2023-10-07 18:46:37', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from TVA (id: 1) as rank LEADER (6).'),
(66, '2023-10-07 20:05:59', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from TVA (id: 1) as rank LEADER (6).'),
(67, '2023-10-07 21:53:11', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from TVA (id: 1) as rank LEADER (6).'),
(68, '2023-10-07 22:21:41', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from TVA (id: 1) as rank LEADER (6).'),
(69, '2023-10-08 12:43:40', 'Mr_Parunth_Vasu (uid: 101) offline kicked Cruz_Annan (uid: 2) from TVA (id: 1) as rank LEADER (6).'),
(70, '2023-10-08 12:43:59', 'Mr_Parunth_Vasu (uid: 101) offline kicked Mr_Malik (uid: 191) from TVA (id: 1) as rank THARA (0).'),
(71, '2023-10-08 16:22:26', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from TG (id: 2) as rank LEADER (6).'),
(72, '2023-10-08 20:58:25', 'Tg_David (uid: 167) deposits 29 grams of pot in the gang stash.'),
(73, '2023-10-08 20:59:00', 'Tg_David (uid: 167) deposits 10 grams of meth in the gang stash.'),
(74, '2023-10-09 00:08:10', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1) from TG (id: 2) as rank LEADER (6).'),
(75, '2023-10-11 22:08:24', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from TVA (id: 1) as rank LEADER (6).'),
(76, '2023-10-15 22:13:52', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(77, '2023-10-15 22:14:23', 'Chandra_Boss (uid: 107) withdraws an M4 from the TVA (id: 1) gang stash.'),
(78, '2023-10-15 22:17:48', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(79, '2023-10-16 00:37:46', 'John_Christopher (uid: 85) kicked John_Christopher (uid: 85) from TVA (id: 1) as rank LEADER (6).'),
(80, '2023-10-16 01:38:07', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(81, '2023-10-16 01:41:55', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(82, '2023-10-16 01:49:40', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(83, '2023-10-16 01:54:46', 'Cruz_Annan (uid: 2) kicked Cruz_Annan (uid: 2) from TVA (id: 1) as rank LEADER (6).'),
(84, '2023-10-16 02:00:58', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(85, '2023-10-16 02:05:32', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(86, '2023-10-16 09:57:13', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(87, '2023-10-16 10:01:39', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(88, '2023-10-16 17:32:07', 'Mr_Parunth_Vasu (uid: 101) offline kicked Mr_Mack (uid: 111) from TVA (id: 1) as rank HITMAN (4).'),
(89, '2023-10-16 17:33:03', 'Mr_Parunth_Vasu (uid: 101) offline kicked Derry_Annan (uid: 99) from TVA (id: 1) as rank THARA (0).'),
(90, '2023-10-16 19:25:35', 'Mr_Parunth_Vasu (uid: 101) has set Suni_Mon\'s (uid: 106) rank in TVA (id: 1) to HITMAN (4).'),
(91, '2023-10-16 19:38:27', 'Mr_Parunth_Vasu (uid: 101) has set Micheal_Rayyapan\'s (uid: 110) rank in TVA (id: 1) to HITMAN (4).'),
(92, '2023-10-16 19:38:48', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(93, '2023-10-16 19:38:59', 'Micheal_Rayyapan (uid: 110) withdraws an M4 from the TVA (id: 1) gang stash.'),
(94, '2023-10-16 19:39:06', 'Mr_Parunth_Vasu (uid: 101) has set Micheal_Rayyapan\'s (uid: 110) rank in TVA (id: 1) to HITMAN (4).'),
(95, '2023-10-16 19:54:46', 'Micheal_Rayyapan (uid: 110) withdraws an M4 from the TVA (id: 1) gang stash.'),
(96, '2023-10-16 19:58:12', 'Mr_Parunth_Vasu (uid: 101) deposits an M4 in the TVA (id: 1) gang stash.'),
(97, '2023-10-16 22:05:45', 'John_Christopher (uid: 85) kicked John_Christopher (uid: 85) from TVA (id: 1) as rank LEADER (6).'),
(98, '2023-10-16 22:21:00', 'Mr_Parunth_Vasu (uid: 101) withdraws an M4 from the TVA (id: 1) gang stash.'),
(99, '2023-10-17 19:33:44', 'Appu_Kuttan (uid: 103) withdraws an M4 from the TVA (id: 1) gang stash.'),
(100, '2023-10-17 19:54:50', 'Appu_Kuttan (uid: 103) deposits an M4 in the TVA (id: 1) gang stash.'),
(101, '2023-10-17 19:55:05', 'Suni_Mon (uid: 106) withdraws an M4 from the TVA (id: 1) gang stash.'),
(102, '2023-10-17 19:58:55', 'Appu_Kuttan (uid: 103) has invited Derry_Annan (uid: 99) to TVA (id: 1).'),
(103, '2023-10-17 20:03:16', 'Suni_Mon (uid: 106) withdraws an M4 from the TVA (id: 1) gang stash.');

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
(1, '2023-09-09 09:46:15', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(2, '2023-09-09 09:46:18', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(3, '2023-09-09 09:46:25', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(4, '2023-09-09 09:46:29', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(5, '2023-09-09 09:46:32', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(6, '2023-09-09 09:46:35', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(7, '2023-09-09 09:46:38', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(8, '2023-09-09 09:46:41', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(9, '2023-09-09 09:46:45', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(10, '2023-09-09 09:46:49', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(11, '2023-09-09 09:46:52', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(12, '2023-09-09 09:46:56', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(13, '2023-09-09 09:46:59', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(14, '2023-09-09 09:47:02', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(15, '2023-09-09 09:47:06', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(16, '2023-09-09 09:47:09', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(17, '2023-09-09 09:47:23', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(18, '2023-09-09 09:47:26', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(19, '2023-09-09 09:47:32', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(20, '2023-09-09 09:47:36', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(21, '2023-09-09 09:47:39', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(22, '2023-09-09 09:47:43', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(23, '2023-09-09 09:47:49', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(24, '2023-09-09 09:47:53', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(25, '2023-09-09 09:47:55', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(26, '2023-09-09 09:47:58', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(27, '2023-09-09 09:48:01', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(28, '2023-09-09 09:48:04', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(29, '2023-09-09 09:48:09', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(30, '2023-09-09 09:48:12', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(31, '2023-09-09 09:48:15', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(32, '2023-09-09 09:48:18', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(33, '2023-09-09 09:48:23', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(34, '2023-09-09 09:48:26', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(35, '2023-09-09 09:48:29', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(36, '2023-09-09 09:48:32', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(37, '2023-09-09 09:48:35', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(38, '2023-09-09 09:48:39', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(39, '2023-09-09 09:48:42', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(40, '2023-09-09 09:48:48', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(41, '2023-09-09 09:48:51', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(42, '2023-09-09 09:48:54', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(43, '2023-09-09 09:48:59', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(44, '2023-09-09 09:49:01', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(45, '2023-09-09 09:49:05', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(46, '2023-09-09 09:49:11', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(47, '2023-09-09 09:49:14', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(48, '2023-09-09 09:49:17', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(49, '2023-09-09 09:49:21', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(50, '2023-09-09 09:49:25', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(51, '2023-09-09 09:49:30', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(52, '2023-09-09 09:49:33', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(53, '2023-09-09 09:49:36', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(54, '2023-09-09 09:49:39', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(55, '2023-09-09 09:49:43', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(56, '2023-09-09 09:49:46', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(57, '2023-09-09 09:49:49', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(58, '2023-09-09 09:49:52', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(59, '2023-09-09 09:49:55', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(60, '2023-09-09 09:49:58', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(61, '2023-09-09 09:50:01', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(62, '2023-09-09 09:50:04', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(63, '2023-09-09 09:50:07', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(64, '2023-09-09 09:50:10', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(65, '2023-09-09 09:50:13', 'Chandra_Boss (uid: 107) (IP: 157.44.223.30) gives $1000 to Suni_Mon (uid: 106) (IP: 27.63.200.144)'),
(66, '2023-09-09 14:18:21', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(67, '2023-09-09 14:18:25', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(68, '2023-09-09 14:18:29', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(69, '2023-09-09 14:18:35', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(70, '2023-09-09 14:23:32', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(71, '2023-09-09 14:23:35', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(72, '2023-09-09 14:23:38', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(73, '2023-09-09 14:23:41', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(74, '2023-09-09 14:23:48', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(75, '2023-09-09 14:23:54', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(76, '2023-09-09 14:23:57', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(77, '2023-09-09 14:24:00', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(78, '2023-09-09 14:24:06', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(79, '2023-09-09 14:24:10', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(80, '2023-09-09 14:24:15', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(81, '2023-09-09 14:24:19', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(82, '2023-09-09 14:24:22', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(83, '2023-09-09 14:24:26', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(84, '2023-09-09 14:24:32', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(85, '2023-09-09 14:24:37', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(86, '2023-09-09 14:24:42', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(87, '2023-09-09 14:24:45', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(88, '2023-09-09 14:24:49', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(89, '2023-09-09 14:24:53', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(90, '2023-09-09 14:24:57', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(91, '2023-09-09 14:25:03', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(92, '2023-09-09 14:25:06', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(93, '2023-09-09 14:25:09', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(94, '2023-09-09 14:25:13', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(95, '2023-09-09 14:25:16', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(96, '2023-09-09 14:25:19', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(97, '2023-09-09 14:25:23', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(98, '2023-09-09 14:25:27', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(99, '2023-09-09 14:25:30', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(100, '2023-09-09 14:25:33', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(101, '2023-09-09 14:25:36', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(102, '2023-09-09 14:25:41', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(103, '2023-09-09 14:26:58', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(104, '2023-09-09 14:27:02', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(105, '2023-09-09 14:27:09', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(106, '2023-09-09 14:27:12', 'Mr_Mack (uid: 111) (IP: 103.148.20.52) gives $1000 to Suni_Mon (uid: 106) (IP: 27.62.47.114)'),
(107, '2023-09-09 15:39:29', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(108, '2023-09-09 15:39:32', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(109, '2023-09-09 15:39:35', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(110, '2023-09-09 15:39:38', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(111, '2023-09-09 15:39:41', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(112, '2023-09-09 15:39:45', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(113, '2023-09-09 15:39:49', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(114, '2023-09-09 15:39:52', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(115, '2023-09-09 15:39:55', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(116, '2023-09-09 15:39:58', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(117, '2023-09-09 15:40:02', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(118, '2023-09-09 15:40:06', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(119, '2023-09-09 15:40:10', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(120, '2023-09-09 15:40:13', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(121, '2023-09-09 15:40:20', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(122, '2023-09-09 15:49:27', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(123, '2023-09-09 15:49:30', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(124, '2023-09-09 15:49:33', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(125, '2023-09-09 15:49:36', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(126, '2023-09-09 15:49:39', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Parunth_Vasu (uid: 101) (IP: 42.105.159.98)'),
(127, '2023-09-09 18:26:50', 'Parunth_Vasu (uid: 101) (IP: 42.105.159.84) gives $5000 to John_Christopher (uid: 85) (IP: 42.106.180.101)'),
(128, '2023-09-10 17:46:16', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.25)'),
(129, '2023-09-10 17:46:20', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.25)'),
(130, '2023-09-10 17:46:25', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $500 to John_Christopher (uid: 85) (IP: 42.106.180.25)'),
(131, '2023-09-10 17:46:44', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.25)'),
(132, '2023-09-12 18:16:40', 'Mr_Parunth_Vasu (uid: 101) (IP: 42.105.159.12) gives $100000 to John_Christopher (uid: 85) (IP: 42.106.180.214)'),
(133, '2023-09-13 18:14:12', 'Cruz_Annan (uid: 2) (IP: 103.179.230.14) gives $10000 to John_Christopher (uid: 85) (IP: 42.111.240.229)'),
(134, '2023-09-13 18:28:04', 'Stranger_72691 (uid: 101) (IP: 42.104.156.146) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.240.229)'),
(135, '2023-09-16 12:05:45', 'Mr_Parunth_Vasu (uid: 101) (IP: 42.104.156.157) gives $100000 to Raju_Bhai (uid: 77) (IP: 103.175.88.48)'),
(136, '2023-09-16 12:07:33', 'Chandra_Boss (uid: 107) (IP: 137.97.113.73) gives $50000 to Raju_Bhai (uid: 77) (IP: 103.175.88.48)'),
(137, '2023-09-17 07:01:31', 'Chandra_Boss (uid: 107) (IP: 137.97.77.189) gives $2000 to Suni_Mon (uid: 106) (IP: 223.227.62.235)'),
(138, '2023-09-17 07:01:34', 'Chandra_Boss (uid: 107) (IP: 137.97.77.189) gives $2000 to Suni_Mon (uid: 106) (IP: 223.227.62.235)'),
(139, '2023-09-17 07:36:21', 'Chandra_Boss (uid: 107) (IP: 137.97.77.189) gives $4000 to Suni_Mon (uid: 106) (IP: 223.227.62.235)'),
(140, '2023-09-17 08:12:15', 'Chandra_Boss (uid: 107) (IP: 137.97.77.189) gives $100000 to Suni_Mon (uid: 106) (IP: 223.227.62.235)'),
(141, '2023-09-17 15:20:42', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Derry_Annan (uid: 99) (IP: 223.239.7.179)'),
(142, '2023-09-17 15:20:48', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Derry_Annan (uid: 99) (IP: 223.239.7.179)'),
(143, '2023-09-17 15:20:52', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Derry_Annan (uid: 99) (IP: 223.239.7.179)'),
(144, '2023-09-17 15:21:04', 'Mr_Parunth_Vasu (uid: 101) (IP: 42.104.157.223) gives $10 to Derry_Annan (uid: 99) (IP: 223.239.7.179)'),
(145, '2023-09-17 15:21:38', 'Mr_Parunth_Vasu (uid: 101) (IP: 42.104.157.223) gives $10 to Derry_Annan (uid: 99) (IP: 223.239.7.179)'),
(146, '2023-09-17 15:39:11', 'Mr_Parunth_Vasu (uid: 101) (IP: 42.104.148.69) gives $17341 to Derry_Annan (uid: 99) (IP: 223.239.7.179)'),
(147, '2023-09-17 15:53:03', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.148.69)'),
(148, '2023-09-17 15:53:06', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.148.69)'),
(149, '2023-09-17 15:53:10', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.148.69)'),
(150, '2023-09-17 15:53:13', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.148.69)'),
(151, '2023-09-17 15:53:17', 'Appu_Kuttan (uid: 103) (IP: 202.83.56.29) gives $500 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.148.69)'),
(152, '2023-09-19 23:11:24', 'Appu_Kuttan (uid: 103) (IP: 111.92.124.236) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.157.95)'),
(153, '2023-09-19 23:11:59', 'Appu_Kuttan (uid: 103) (IP: 111.92.124.236) gives $4000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.157.95)'),
(154, '2023-09-19 23:12:06', 'Appu_Kuttan (uid: 103) (IP: 111.92.124.236) gives $1 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.157.95)'),
(155, '2023-09-22 09:36:27', 'Suni_Mon (uid: 106) (IP: 27.63.200.136) gives $70000 to John_Christopher (uid: 85) (IP: 42.106.181.219)'),
(156, '2023-09-23 23:24:07', 'Cruz_Annan (uid: 2) (IP: 103.149.159.19) gives $50000 to Mr_Dinkan (uid: 77) (IP: 103.175.136.203)'),
(157, '2023-09-27 01:55:03', 'Cruz_Annan (uid: 2) (IP: 103.155.223.41) gives $5000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.108.127.23)'),
(158, '2023-09-27 01:55:50', 'Cruz_Annan (uid: 2) (IP: 103.155.223.41) gives $5000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.108.127.23)'),
(159, '2023-09-27 21:41:15', 'Cruz_Annan (uid: 2) (IP: 103.155.222.47) gives $1 to Suni_Mon (uid: 106) (IP: 27.63.200.131)'),
(160, '2023-09-27 21:41:35', 'Suni_Mon (uid: 106) (IP: 27.63.200.131) gives $1 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.148.7)'),
(161, '2023-09-28 23:50:13', 'Cruz_Annan (uid: 2) (IP: 103.155.222.47) gives $5000 to Tg_Wolf (uid: 168) (IP: 59.95.77.43)'),
(162, '2023-09-28 23:50:36', 'Cruz_Annan (uid: 2) (IP: 103.155.222.47) gives $2500 to Tg_David (uid: 167) (IP: 137.97.89.242)'),
(163, '2023-09-29 21:18:30', 'Tg_Charley (uid: 176) (IP: 137.97.80.43) gives $50000 to Cruz_Annan (uid: 2) (IP: 103.155.222.47)'),
(164, '2023-09-29 21:48:42', 'Cruz_Annan (uid: 2) (IP: 103.155.222.47) gives $1500 to John_Christopher (uid: 85) (IP: 42.106.182.11)'),
(165, '2023-09-29 22:45:22', 'Cruz_Annan (uid: 2) (IP: 103.155.222.47) gives $20000 to John_Christopher (uid: 85) (IP: 42.106.182.11)'),
(166, '2023-09-29 23:22:35', 'Raju_Annan (uid: 97) (IP: 27.62.79.94) gives $5000 to Tg_David (uid: 167) (IP: 137.97.69.125)'),
(167, '2023-09-29 23:25:33', 'Cruz_Annan (uid: 2) (IP: 103.155.222.47) gives $5000 to Tg_Charley (uid: 176) (IP: 157.46.167.245)'),
(168, '2023-10-01 19:36:14', 'Tg_Charley (uid: 176) (IP: 137.97.68.52) gives $20000 to John_Christopher (uid: 85) (IP: 42.111.225.68)'),
(169, '2023-10-02 13:35:10', 'Tg_Charley (uid: 176) (IP: 137.97.126.122) gives $60000 to John_Christopher (uid: 85) (IP: 42.106.181.66)'),
(170, '2023-10-02 14:05:31', 'Stranger_92816 (uid: 176) (IP: 137.97.126.122) gives $100000 to Stranger_33892 (uid: 85) (IP: 42.106.181.66)'),
(171, '2023-10-02 14:05:36', 'Stranger_92816 (uid: 176) (IP: 137.97.126.122) gives $100000 to Stranger_33892 (uid: 85) (IP: 42.106.181.66)'),
(172, '2023-10-02 22:51:12', 'Tg_Charley (uid: 176) (IP: 137.97.75.7) gives $10000 to John_Christopher (uid: 85) (IP: 42.106.180.252)'),
(173, '2023-10-04 15:36:07', 'Tg_Charley (uid: 176) has sold their 1 diamonds to Tg_David (uid: 167) for $1.'),
(174, '2023-10-04 15:46:42', 'Tg_Charley (uid: 176) (IP: 157.46.152.216) gives $100000 to Tg_David (uid: 167) (IP: 157.44.167.14)'),
(175, '2023-10-04 15:46:45', 'Tg_Charley (uid: 176) (IP: 157.46.152.216) gives $100000 to Tg_David (uid: 167) (IP: 157.44.167.14)'),
(176, '2023-10-04 15:46:55', 'Tg_Charley (uid: 176) (IP: 157.46.152.216) gives $100000 to Tg_David (uid: 167) (IP: 157.44.167.14)'),
(177, '2023-10-04 15:47:01', 'Tg_Charley (uid: 176) (IP: 157.46.152.216) gives $100000 to Tg_David (uid: 167) (IP: 157.44.167.14)'),
(178, '2023-10-04 15:47:05', 'Tg_Charley (uid: 176) (IP: 157.46.152.216) gives $100000 to Tg_David (uid: 167) (IP: 157.44.167.14)'),
(179, '2023-10-04 15:47:10', 'Tg_Charley (uid: 176) (IP: 157.46.152.216) gives $100000 to Tg_David (uid: 167) (IP: 157.44.167.14)'),
(180, '2023-10-04 17:18:02', 'Chekuthan_Lazer (uid: 164) (IP: 103.203.73.151) gives $5000 to Noxi_Op (uid: 93) (IP: 152.58.200.0)'),
(181, '2023-10-04 19:41:13', 'Suni_Mon (uid: 106) (IP: 27.63.238.247) gives $1200 to Derry_Annan (uid: 99) (IP: 42.105.226.35)'),
(182, '2023-10-04 21:14:47', 'Subhiksha_Miri (uid: 146) (IP: 45.124.146.18) gives $1000 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(183, '2023-10-04 21:14:50', 'Subhiksha_Miri (uid: 146) (IP: 45.124.146.18) gives $1000 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(184, '2023-10-04 21:14:56', 'Subhiksha_Miri (uid: 146) (IP: 45.124.146.18) gives $1000 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(185, '2023-10-04 21:26:24', 'Mufi_Annan (uid: 184) (IP: 103.175.89.55) gives $1000 to Subhiksha_Miri (uid: 146) (IP: 45.124.146.18)'),
(186, '2023-10-04 21:26:29', 'Mufi_Annan (uid: 184) (IP: 103.175.89.55) gives $1000 to Subhiksha_Miri (uid: 146) (IP: 45.124.146.18)'),
(187, '2023-10-04 21:28:35', 'Mufi_Annan (uid: 184) (IP: 103.175.89.55) gives $1000 to Subhiksha_Miri (uid: 146) (IP: 45.124.146.18)'),
(188, '2023-10-04 21:28:39', 'Mufi_Annan (uid: 184) (IP: 103.175.89.55) gives $1000 to Subhiksha_Miri (uid: 146) (IP: 45.124.146.18)'),
(189, '2023-10-04 21:28:44', 'Mufi_Annan (uid: 184) (IP: 103.175.89.55) gives $1000 to Subhiksha_Miri (uid: 146) (IP: 45.124.146.18)'),
(190, '2023-10-04 21:28:47', 'Mufi_Annan (uid: 184) (IP: 103.175.89.55) gives $1000 to Subhiksha_Miri (uid: 146) (IP: 45.124.146.18)'),
(191, '2023-10-04 21:29:31', 'Subhiksha_Miri (uid: 146) (IP: 45.124.146.18) gives $1000 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(192, '2023-10-04 21:29:35', 'Subhiksha_Miri (uid: 146) (IP: 45.124.146.18) gives $1000 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(193, '2023-10-04 21:29:38', 'Subhiksha_Miri (uid: 146) (IP: 45.124.146.18) gives $1000 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(194, '2023-10-04 21:29:43', 'Subhiksha_Miri (uid: 146) (IP: 45.124.146.18) gives $373 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(195, '2023-10-04 21:29:48', 'Subhiksha_Miri (uid: 146) (IP: 45.124.146.18) gives $3 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(196, '2023-10-05 00:31:29', 'Mr_Parunth_Vasu (uid: 101) (IP: 42.105.158.56) gives $66000 to John_Christopher (uid: 85) (IP: 42.106.180.49)'),
(197, '2023-10-05 00:34:45', 'Tg_Charley (uid: 176) (IP: 137.97.127.120) gives $10000 to John_Christopher (uid: 85) (IP: 42.106.180.49)'),
(198, '2023-10-05 01:08:52', 'Mr_Parunth_Vasu (uid: 101) (IP: 42.105.158.56) gives $100000 to John_Christopher (uid: 85) (IP: 42.106.180.49)'),
(199, '2023-10-05 22:01:49', 'Cruz_Annan (uid: 2) (IP: 103.149.159.6) gives $3 to John_Christopher (uid: 85) (IP: 42.106.180.38)'),
(200, '2023-10-06 10:36:18', 'Tg_Charley (uid: 176) (IP: 157.44.215.142) gives $50000 to Tg_Wolf (uid: 168) (IP: 117.215.196.39)'),
(201, '2023-10-06 19:16:13', 'Tg_Charley (uid: 176) (IP: 157.44.142.210) gives $30000 to John_Christopher (uid: 85) (IP: 42.106.182.70)'),
(202, '2023-10-06 20:05:02', 'Stranger_42504 (uid: 176) (IP: 157.44.142.210) gives $100000 to Stranger_45339 (uid: 85) (IP: 42.111.224.218)'),
(203, '2023-10-06 20:05:12', 'Stranger_42504 (uid: 176) (IP: 157.44.142.210) gives $75000 to Stranger_45339 (uid: 85) (IP: 42.111.224.218)'),
(204, '2023-10-06 22:41:52', 'Mr_Parunth_Vasu (uid: 101) (IP: 42.105.158.114) gives $100000 to John_Christopher (uid: 85) (IP: 42.106.182.63)'),
(205, '2023-10-06 22:42:07', 'Mr_Parunth_Vasu (uid: 101) (IP: 42.105.158.114) gives $16000 to John_Christopher (uid: 85) (IP: 42.106.182.63)'),
(206, '2023-10-07 12:18:04', 'Tg_Charley (uid: 176) (IP: 157.44.137.99) gives $50000 to Raju_Annan (uid: 97) (IP: 223.228.146.177)'),
(207, '2023-10-07 14:40:42', 'Zx_Menny (uid: 137) (IP: 152.58.218.66) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.156.189)'),
(208, '2023-10-07 14:40:47', 'Zx_Menny (uid: 137) (IP: 152.58.218.66) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.156.189)'),
(209, '2023-10-07 14:40:51', 'Zx_Menny (uid: 137) (IP: 152.58.218.66) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.156.189)'),
(210, '2023-10-07 14:40:54', 'Zx_Menny (uid: 137) (IP: 152.58.218.66) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.156.189)'),
(211, '2023-10-07 14:40:57', 'Zx_Menny (uid: 137) (IP: 152.58.218.66) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.156.189)'),
(212, '2023-10-07 14:41:00', 'Zx_Menny (uid: 137) (IP: 152.58.218.66) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.156.189)'),
(213, '2023-10-07 14:41:03', 'Zx_Menny (uid: 137) (IP: 152.58.218.66) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.156.189)'),
(214, '2023-10-07 14:41:06', 'Zx_Menny (uid: 137) (IP: 152.58.218.66) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.156.189)'),
(215, '2023-10-07 14:41:25', 'Zx_Menny (uid: 137) (IP: 152.58.218.66) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.156.189)'),
(216, '2023-10-07 15:13:48', 'Derry_Annan (uid: 99) (IP: 42.104.146.34) gives $30000 to Suni_Mon (uid: 106) (IP: 27.63.238.241)'),
(217, '2023-10-07 19:43:25', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(218, '2023-10-07 19:43:28', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(219, '2023-10-07 19:43:31', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(220, '2023-10-07 19:43:35', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(221, '2023-10-07 19:43:39', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(222, '2023-10-07 19:43:42', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(223, '2023-10-07 19:43:46', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(224, '2023-10-07 19:43:53', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(225, '2023-10-07 19:43:57', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(226, '2023-10-07 19:44:01', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(227, '2023-10-07 19:44:08', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(228, '2023-10-07 19:44:12', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(229, '2023-10-07 19:44:16', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(230, '2023-10-07 19:44:20', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(231, '2023-10-07 19:44:23', 'Zx_Menny (uid: 137) (IP: 152.58.202.11) gives $1000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.147.122)'),
(232, '2023-10-07 20:01:42', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(233, '2023-10-07 20:01:45', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(234, '2023-10-07 20:01:48', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(235, '2023-10-07 20:01:52', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(236, '2023-10-07 20:01:56', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(237, '2023-10-07 20:02:00', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(238, '2023-10-07 20:02:03', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(239, '2023-10-07 20:02:07', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(240, '2023-10-07 20:02:11', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(241, '2023-10-07 20:02:14', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(242, '2023-10-07 20:02:17', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(243, '2023-10-07 20:02:20', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(244, '2023-10-07 20:02:26', 'Mr_Dommy (uid: 160) (IP: 42.107.193.97) gives $1000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(245, '2023-10-07 20:53:37', 'Tg_Charley (uid: 176) (IP: 157.44.130.175) gives $40000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(246, '2023-10-07 20:54:52', 'Tg_Charley (uid: 176) (IP: 157.44.130.175) gives $10000 to John_Christopher (uid: 85) (IP: 42.111.224.219)'),
(247, '2023-10-07 22:02:53', 'Tg_Charley (uid: 176) (IP: 157.44.130.175) gives $50000 to Nozy_X (uid: 175) (IP: 103.175.88.191)'),
(248, '2023-10-08 12:22:01', 'Bilal_Ikka (uid: 196) (IP: 106.206.223.177) gives $1000 to Itachi_Uchiha (uid: 193) (IP: 27.59.215.158)'),
(249, '2023-10-08 12:22:08', 'Bilal_Ikka (uid: 196) (IP: 106.206.223.177) gives $1000 to Itachi_Uchiha (uid: 193) (IP: 27.59.215.158)'),
(250, '2023-10-08 12:22:14', 'Bilal_Ikka (uid: 196) (IP: 106.206.223.177) gives $1000 to Itachi_Uchiha (uid: 193) (IP: 27.59.215.158)'),
(251, '2023-10-08 12:54:04', 'Tg_Charley (uid: 176) (IP: 137.97.95.7) gives $50000 to Itachi_Uchiha (uid: 193) (IP: 27.59.215.158)'),
(252, '2023-10-08 20:10:59', 'Tg_Charley (uid: 176) (IP: 137.97.93.186) gives $10000 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(253, '2023-10-08 20:12:59', 'Cruz_Annan (uid: 2) (IP: 103.149.159.30) gives $5000 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(254, '2023-10-08 21:56:19', 'Cruz_Annan (uid: 2) (IP: 103.149.159.30) gives $100000 to Tg_Charley (uid: 176) (IP: 157.44.204.3)'),
(255, '2023-10-09 08:26:13', 'Tg_Charley (uid: 176) (IP: 157.44.203.230) gives $35000 to John_Christopher (uid: 85) (IP: 42.106.181.77)'),
(256, '2023-10-09 08:45:54', 'Tg_Charley (uid: 176) (IP: 157.44.203.230) gives $100000 to John_Christopher (uid: 85) (IP: 42.106.181.77)'),
(257, '2023-10-09 08:46:01', 'Tg_Charley (uid: 176) (IP: 157.44.203.230) gives $50000 to John_Christopher (uid: 85) (IP: 42.106.181.77)'),
(258, '2023-10-09 22:47:56', 'Cruz_Annan (uid: 2) (IP: 103.179.230.58) gives $100000 to John_Christopher (uid: 85) (IP: 42.111.241.103)'),
(259, '2023-10-09 22:48:01', 'Cruz_Annan (uid: 2) (IP: 103.179.230.58) gives $100000 to John_Christopher (uid: 85) (IP: 42.111.241.103)'),
(260, '2023-10-10 16:36:52', 'Churali_Thankan (uid: 204) (IP: 152.58.203.104) gives $1000 to Itachi_Uchiha (uid: 193) (IP: 137.97.120.220)'),
(261, '2023-10-10 22:08:06', 'Churali_Thankan (uid: 204) (IP: 152.58.201.67) gives $1750 to John_Christopher (uid: 85) (IP: 42.106.180.50)'),
(262, '2023-10-11 20:01:16', 'Scene_Britto (uid: 206) (IP: 103.42.197.31) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.13)'),
(263, '2023-10-11 20:01:27', 'Scene_Britto (uid: 206) (IP: 103.42.197.31) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.13)'),
(264, '2023-10-11 20:01:52', 'Scene_Britto (uid: 206) (IP: 103.42.197.31) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.13)'),
(265, '2023-10-11 20:02:02', 'Scene_Britto (uid: 206) (IP: 103.42.197.31) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.13)'),
(266, '2023-10-11 20:02:08', 'Scene_Britto (uid: 206) (IP: 103.42.197.31) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.13)'),
(267, '2023-10-11 20:02:17', 'Scene_Britto (uid: 206) (IP: 103.42.197.31) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.13)'),
(268, '2023-10-11 20:02:30', 'Scene_Britto (uid: 206) (IP: 103.42.197.31) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.13)'),
(269, '2023-10-11 20:02:34', 'Scene_Britto (uid: 206) (IP: 103.42.197.31) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.13)'),
(270, '2023-10-11 20:02:43', 'Scene_Britto (uid: 206) (IP: 103.42.197.31) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.13)'),
(271, '2023-10-11 20:03:01', 'Scene_Britto (uid: 206) (IP: 103.42.197.31) gives $1000 to John_Christopher (uid: 85) (IP: 42.106.180.13)'),
(272, '2023-10-11 22:26:28', 'Tg_Charley (uid: 176) (IP: 137.97.106.67) gives $100000 to Itachi_Uchiha (uid: 193) (IP: 223.227.127.54)'),
(273, '2023-10-11 22:26:33', 'Tg_Charley (uid: 176) (IP: 137.97.106.67) gives $100000 to Itachi_Uchiha (uid: 193) (IP: 223.227.127.54)'),
(274, '2023-10-11 22:26:36', 'Tg_Charley (uid: 176) (IP: 137.97.106.67) gives $100000 to Itachi_Uchiha (uid: 193) (IP: 223.227.127.54)'),
(275, '2023-10-11 22:26:41', 'Tg_Charley (uid: 176) (IP: 137.97.106.67) gives $100000 to Itachi_Uchiha (uid: 193) (IP: 223.227.127.54)'),
(276, '2023-10-11 22:26:46', 'Tg_Charley (uid: 176) (IP: 137.97.106.67) gives $100000 to Itachi_Uchiha (uid: 193) (IP: 223.227.127.54)'),
(277, '2023-10-11 22:26:51', 'Tg_Charley (uid: 176) (IP: 137.97.106.67) gives $100000 to Itachi_Uchiha (uid: 193) (IP: 223.227.127.54)'),
(278, '2023-10-11 23:17:21', 'Tg_Charley (uid: 176) (IP: 137.97.106.67) gives $10000 to Churali_Thankan (uid: 204) (IP: 152.58.202.178)'),
(279, '2023-10-12 15:39:56', 'Tg_Charley (uid: 176) (IP: 137.97.95.191) gives $10000 to John_Christopher (uid: 85) (IP: 42.106.181.75)'),
(280, '2023-10-12 15:44:40', 'Tg_Charley (uid: 176) (IP: 137.97.95.191) gives $10000 to John_Christopher (uid: 85) (IP: 42.106.181.75)'),
(281, '2023-10-12 19:43:12', 'Tg_Charley (uid: 176) (IP: 137.97.78.185) gives $10000 to John_Christopher (uid: 85) (IP: 42.106.181.66)'),
(282, '2023-10-12 22:15:31', 'Raju_Annan (uid: 97) (IP: 106.216.135.72) gives $10000 to Cruz_Annan (uid: 2) (IP: 103.178.204.47)'),
(283, '2023-10-12 23:01:43', 'Churali_Thankan (uid: 204) (IP: 152.58.200.219) gives $1099 to Devil_Dude (uid: 87) (IP: 1.39.115.67)'),
(284, '2023-10-13 22:56:05', 'Cruz_Annan (uid: 2) gives their M4 to Raju_Annan (uid: 97)'),
(285, '2023-10-13 23:12:36', 'Cruz_Annan (uid: 2) gives their M4 to Jerry_Op (uid: 109)'),
(286, '2023-10-13 23:15:09', 'Jerry_Op (uid: 109) gives their M4 to Cruz_Annan (uid: 2)'),
(287, '2023-10-13 23:15:25', 'Cruz_Annan (uid: 2) gives their M4 to Jerry_Op (uid: 109)'),
(288, '2023-10-13 23:15:36', 'Jerry_Op (uid: 109) gives their M4 to Cruz_Annan (uid: 2)'),
(289, '2023-10-13 23:15:52', 'Cruz_Annan (uid: 2) gives their M4 to Jerry_Op (uid: 109)'),
(290, '2023-10-15 22:10:59', 'Chandra_Boss (uid: 107) (IP: 42.104.149.169) gives $10000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.145.43)'),
(291, '2023-10-15 22:11:06', 'Chandra_Boss (uid: 107) (IP: 42.104.149.169) gives $100000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.145.43)'),
(292, '2023-10-15 22:11:46', 'Chandra_Boss (uid: 107) (IP: 42.104.149.169) gives $90000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.145.43)'),
(293, '2023-10-16 10:11:00', 'Mr_Parunth_Vasu (uid: 101) (IP: 42.105.159.126) gives $50000 to John_Christopher (uid: 85) (IP: 42.106.180.40)'),
(294, '2023-10-17 19:50:30', 'Appu_Kuttan (uid: 103) (IP: 202.164.131.86) gives $15000 to Mr_Parunth_Vasu (uid: 101) (IP: 42.104.149.11)'),
(295, '2023-10-17 20:07:09', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(296, '2023-10-17 20:07:14', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(297, '2023-10-17 20:07:17', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(298, '2023-10-17 20:07:22', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(299, '2023-10-17 20:07:26', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(300, '2023-10-17 20:07:30', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(301, '2023-10-17 20:07:33', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(302, '2023-10-17 20:07:37', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(303, '2023-10-17 20:07:42', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(304, '2023-10-17 20:07:45', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(305, '2023-10-17 20:07:50', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(306, '2023-10-17 20:07:53', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(307, '2023-10-17 20:07:56', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(308, '2023-10-17 20:08:00', 'Derry_Annan (uid: 99) (IP: 42.104.150.5) gives $20000 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(309, '2023-10-17 20:15:50', 'Suni_Mon (uid: 106) (IP: 223.227.126.255) gives $3500 to Appu_Kuttan (uid: 103) (IP: 202.164.131.86)'),
(310, '2023-10-17 21:19:18', 'Raju_Annan (uid: 97) (IP: 27.62.94.133) gives $57612 to Cruz_Annan (uid: 2) (IP: 103.155.223.33)'),
(311, '2023-10-17 21:20:57', 'Cruz_Annan (uid: 2) (IP: 103.155.223.33) gives $57612 to Raju_Annan (uid: 97) (IP: 27.62.94.133)'),
(312, '2023-10-19 22:23:42', 'Stranger_3215 (uid: 176) (IP: 157.44.163.13) gives $100000 to Stranger_65528 (uid: 85) (IP: 42.111.241.120)'),
(313, '2023-10-19 22:23:45', 'Stranger_3215 (uid: 176) (IP: 157.44.163.13) gives $100000 to Stranger_65528 (uid: 85) (IP: 42.111.241.120)'),
(314, '2023-10-20 22:10:38', 'Tg_Charley (uid: 176) (IP: 157.44.204.122) gives $100000 to John_Christopher (uid: 85) (IP: 42.111.241.116)'),
(315, '2023-10-20 22:34:14', 'Tg_Charley (uid: 176) (IP: 157.44.204.122) gives $10000 to John_Christopher (uid: 85) (IP: 42.111.241.116)'),
(316, '2023-10-20 22:35:44', 'Tg_Charley (uid: 176) (IP: 157.44.204.122) gives $10000 to John_Christopher (uid: 85) (IP: 42.111.241.116)'),
(317, '2023-10-23 20:25:27', 'Cruz_Annan (uid: 2) (IP: 103.178.204.29) gives $5000 to Theeppori_Akku (uid: 198) (IP: 111.92.17.87)');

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
(1, '2023-09-10 17:03:04', 'Cruz_Annan (uid: 2) accepted Parunth_Vasu\'s (uid: 101) free namechange to Mr_Parunth_Vasu.'),
(2, '2023-09-18 22:08:43', 'Sanju_Lal (uid: 156) accepted Raju_Bhai\'s (uid: 77) free namechange to Mr_Dinkan.');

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
(1, '2023-09-08 09:28:57', 'John_Christopher (uid: 85) purchased a Mountain Bike for $1800.'),
(2, '2023-09-09 05:13:06', 'Raju_Annan (uid: 97) purchased Apartment (id: 2) for $20000.'),
(3, '2023-09-09 09:20:13', 'Suni_Mon (uid: 106) purchased a Bike for $12000.'),
(4, '2023-09-09 09:24:12', 'Sarak_Johny (uid: 104) claimed a Elegy for FREE.'),
(5, '2023-09-09 09:24:39', 'Noxi_Op (uid: 93) claimed a Elegy for FREE.'),
(6, '2023-09-09 10:41:23', 'Chekuthan_Lazar (uid: 91) claimed a Elegy for FREE.'),
(7, '2023-09-09 13:45:58', 'John_Christopher (uid: 85) claimed a Elegy for FREE.'),
(8, '2023-09-09 13:55:21', 'John_Christopher (uid: 85) purchased white neon for their Elegy (id: 117)'),
(9, '2023-09-09 14:07:37', 'Mr_Mack (uid: 111) purchased House (id: 3) for $22000.'),
(10, '2023-09-09 18:11:44', 'Pothan_Vaava (uid: 116) purchased a Mountain Bike for $1800.'),
(11, '2023-09-09 18:11:47', 'John_Christopher (uid: 85) upgraded the stash of their Elegy (id: 117) to level 1/3.'),
(12, '2023-09-09 18:11:49', 'John_Christopher (uid: 85) upgraded the stash of their Elegy (id: 117) to level 2/3.'),
(13, '2023-09-09 18:11:50', 'John_Christopher (uid: 85) upgraded the stash of their Elegy (id: 117) to level 3/3.'),
(14, '2023-09-09 18:11:55', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their Elegy (id: 117) to 1.'),
(15, '2023-09-09 18:12:19', 'John_Christopher (uid: 85) upgraded the lock of their Elegy (id: 117).'),
(16, '2023-09-09 18:15:21', 'Sound_Toma (uid: 117) purchased a Mountain Bike for $1800.'),
(17, '2023-09-09 18:19:27', 'John_Christopher (uid: 85) upgraded the GPS of their Elegy (id: 117).'),
(18, '2023-09-10 04:58:16', 'Jerry_Op (uid: 109) purchased a Mountain Bike for $1800.'),
(19, '2023-09-10 16:06:52', 'Simon_Josh (uid: 1) purchased a Euros for $700000.'),
(20, '2023-09-10 16:24:24', 'Simon_Josh (uid: 1) upgraded the stash of their Euros (id: 138) to level 1/3.'),
(21, '2023-09-10 16:24:26', 'Simon_Josh (uid: 1) upgraded the stash of their Euros (id: 138) to level 2/3.'),
(22, '2023-09-10 16:24:29', 'Simon_Josh (uid: 1) upgraded the stash of their Euros (id: 138) to level 3/3.'),
(23, '2023-09-10 16:24:46', 'Simon_Josh (uid: 1) purchased green neon for their Euros (id: 138)'),
(24, '2023-09-10 16:25:07', 'Simon_Josh (uid: 1) paid $20000 to set the license plate of their Euros (id: 138) to RJRYT.'),
(25, '2023-09-10 16:25:23', 'Simon_Josh (uid: 1) upgraded the GPS of their Euros (id: 138).'),
(26, '2023-09-10 16:25:33', 'Simon_Josh (uid: 1) upgraded the lock of their Euros (id: 138).'),
(27, '2023-09-10 18:15:33', 'John_Christopher (uid: 85) purchased yellow neon for their Sultan (id: 139)'),
(28, '2023-09-10 18:15:41', 'John_Christopher (uid: 85) upgraded the GPS of their Sultan (id: 139).'),
(29, '2023-09-10 18:15:48', 'John_Christopher (uid: 85) upgraded the lock of their Sultan (id: 139).'),
(30, '2023-09-10 18:15:58', 'John_Christopher (uid: 85) upgraded the stash of their Sultan (id: 139) to level 1/3.'),
(31, '2023-09-10 18:16:00', 'John_Christopher (uid: 85) upgraded the stash of their Sultan (id: 139) to level 2/3.'),
(32, '2023-09-10 18:16:01', 'John_Christopher (uid: 85) upgraded the stash of their Sultan (id: 139) to level 3/3.'),
(33, '2023-09-10 18:19:37', 'John_Christopher (uid: 85) upgraded the stash of their Infernus (id: 140) to level 1/3.'),
(34, '2023-09-10 18:19:38', 'John_Christopher (uid: 85) upgraded the stash of their Infernus (id: 140) to level 2/3.'),
(35, '2023-09-10 18:19:39', 'John_Christopher (uid: 85) upgraded the stash of their Infernus (id: 140) to level 3/3.'),
(36, '2023-09-10 18:19:45', 'John_Christopher (uid: 85) upgraded the GPS of their Infernus (id: 140).'),
(37, '2023-09-10 18:19:51', 'John_Christopher (uid: 85) purchased white neon for their Infernus (id: 140)'),
(38, '2023-09-10 18:19:58', 'John_Christopher (uid: 85) upgraded the lock of their Infernus (id: 140).'),
(39, '2023-09-10 19:23:02', 'John_Christopher (uid: 85) purchased a Greenwood for $310000.'),
(40, '2023-09-10 19:31:50', 'John_Christopher (uid: 85) upgraded the stash of their Greenwood (id: 141) to level 1/3.'),
(41, '2023-09-10 19:31:53', 'John_Christopher (uid: 85) upgraded the stash of their Greenwood (id: 141) to level 2/3.'),
(42, '2023-09-10 19:31:55', 'John_Christopher (uid: 85) upgraded the stash of their Greenwood (id: 141) to level 3/3.'),
(43, '2023-09-10 19:32:01', 'John_Christopher (uid: 85) upgraded the lock of their Greenwood (id: 141).'),
(44, '2023-09-10 19:32:07', 'John_Christopher (uid: 85) purchased white neon for their Greenwood (id: 141)'),
(45, '2023-09-10 19:32:50', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their Greenwood (id: 141) to 2255.'),
(46, '2023-09-12 17:52:53', 'John_Christopher (uid: 85) purchased House (id: 4) for $23000.'),
(47, '2023-09-14 13:48:25', 'Cv_Aman (uid: 142) claimed a Huntley for FREE.'),
(48, '2023-09-14 15:24:56', 'John_Christopher (uid: 85) claimed a Flash for FREE.'),
(49, '2023-09-14 15:38:53', 'John_Christopher (uid: 85) upgraded the stash of their Flash (id: 155) to level 1/3.'),
(50, '2023-09-14 15:38:55', 'John_Christopher (uid: 85) upgraded the stash of their Flash (id: 155) to level 2/3.'),
(51, '2023-09-14 15:38:56', 'John_Christopher (uid: 85) upgraded the stash of their Flash (id: 155) to level 3/3.'),
(52, '2023-09-14 15:39:05', 'John_Christopher (uid: 85) upgraded the lock of their Flash (id: 155).'),
(53, '2023-09-14 15:39:12', 'John_Christopher (uid: 85) purchased white neon for their Flash (id: 155)'),
(54, '2023-09-14 15:40:01', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their Flash (id: 155) to 7.'),
(55, '2023-09-16 12:15:45', 'Chandra_Boss (uid: 107) purchased a BMX for $10000.'),
(56, '2023-09-16 14:22:26', 'Mr_Parunth_Vasu (uid: 101) purchased House (id: 5) for $24000.'),
(57, '2023-09-17 08:15:59', 'Suni_Mon (uid: 106) purchased a Mesa for $1210000.'),
(58, '2023-09-17 14:55:21', 'Derry_Annan (uid: 99) purchased red neon for their Mesa (id: 162)'),
(59, '2023-09-17 14:56:05', 'Derry_Annan (uid: 99) upgraded the stash of their Mesa (id: 162) to level 1/3.'),
(60, '2023-09-17 14:56:05', 'Derry_Annan (uid: 99) upgraded the stash of their Mesa (id: 162) to level 2/3.'),
(61, '2023-09-17 14:56:07', 'Derry_Annan (uid: 99) upgraded the stash of their Mesa (id: 162) to level 3/3.'),
(62, '2023-09-17 15:08:39', 'Simon_Josh (uid: 1) purchased Resturant (id: 76) for $20000000.'),
(63, '2023-09-17 15:25:55', 'Mr_Parunth_Vasu (uid: 101) purchased a Freeway for $180000.'),
(64, '2023-09-17 15:34:16', 'Aibel_Bejoy (uid: 127) purchased a Flash for $1800000.'),
(65, '2023-09-17 15:59:19', 'Derry_Annan (uid: 99) purchased blue neon for their Flash (id: 164)'),
(66, '2023-09-17 15:59:23', 'Derry_Annan (uid: 99) purchased blue neon for their Flash (id: 164)'),
(67, '2023-09-17 15:59:31', 'Derry_Annan (uid: 99) purchased blue neon for their Flash (id: 164)'),
(68, '2023-09-17 16:04:29', 'Derry_Annan (uid: 99) upgraded the stash of their Flash (id: 164) to level 1/3.'),
(69, '2023-09-17 16:04:30', 'Derry_Annan (uid: 99) upgraded the stash of their Flash (id: 164) to level 2/3.'),
(70, '2023-09-17 16:04:31', 'Derry_Annan (uid: 99) upgraded the stash of their Flash (id: 164) to level 3/3.'),
(71, '2023-09-17 16:11:45', 'Simon_Josh (uid: 1) purchased white neon for their Flash (id: 164)'),
(72, '2023-09-17 16:17:09', 'Simon_Josh (uid: 1) upgraded the lock of their Flash (id: 164).'),
(73, '2023-09-19 12:03:58', 'Simon_Josh (uid: 1) purchased green neon for their Euros (id: 138)'),
(74, '2023-09-19 12:04:11', 'Simon_Josh (uid: 1) paid $2000 to set the license plate of their Euros (id: 138) to rjryt.'),
(75, '2023-09-19 16:50:31', 'John_Christopher (uid: 85) purchased Tool Shop (id: 127) for $5000000.'),
(76, '2023-09-19 21:58:22', 'Mr_Parunth_Vasu (uid: 101) purchased a Yosemite for $650000.'),
(77, '2023-09-19 23:22:54', 'Pothan_Vaava (uid: 116) purchased a Pony for $480000.'),
(78, '2023-09-20 15:54:13', 'John_Christopher (uid: 85) sold their Tool Shop business (id: 127) to the state for $3750000'),
(79, '2023-09-20 15:57:39', 'Cruz_Annan (uid: 2) sold their Tool Shop business (id: 127) to the state for $3750000'),
(80, '2023-09-20 16:05:39', 'Cruz_Annan (uid: 2) sold their Tool Shop business (id: 125) to the state for $3750000'),
(81, '2023-09-20 16:48:15', 'John_Christopher (uid: 85) sold their Mountain Bike (id: 13) to the dealership for $1350'),
(82, '2023-09-20 18:59:11', 'Simon_Josh (uid: 1) sold their Resturant business (id: 103) to the state for $3750000'),
(83, '2023-09-22 09:25:12', 'John_Christopher (uid: 85) upgraded the lock of their Mesa (id: 162).'),
(84, '2023-09-22 09:25:23', 'John_Christopher (uid: 85) upgraded the GPS of their Mesa (id: 162).'),
(85, '2023-09-22 22:26:30', 'Simon_Josh (uid: 1) paid $2000 to set the license plate of their Euros (id: 138) to rjryt.'),
(86, '2023-09-24 21:11:05', 'Mr_Dinkan (uid: 77) upgraded the GPS of their Euros (id: 174).'),
(87, '2023-09-24 21:12:58', 'Mr_Dinkan (uid: 77) upgraded the GPS of their Euros (id: 175).'),
(88, '2023-09-25 22:58:10', 'John_Christopher (uid: 85) upgraded the lock of their Euros (id: 175).'),
(89, '2023-09-25 23:03:35', 'John_Christopher (uid: 85) upgraded the lock of their Euros (id: 174).'),
(90, '2023-09-26 12:56:47', 'John_Christopher (uid: 85) sold their FCR-900 (id: 7) to the dealership for $0'),
(91, '2023-09-26 13:28:03', 'John_Christopher (uid: 85) purchased a Glendale for $300000.'),
(92, '2023-09-26 13:28:21', 'John_Christopher (uid: 85) sold their Glendale (id: 181) to the dealership for $225000'),
(93, '2023-09-26 13:28:35', 'John_Christopher (uid: 85) purchased a Glendale for $300000.'),
(94, '2023-09-26 13:28:51', 'John_Christopher (uid: 85) purchased a Sanchez for $150000.'),
(95, '2023-09-26 13:35:55', 'John_Christopher (uid: 85) upgraded the stash of their Glendale (id: 182) to level 1/3.'),
(96, '2023-09-26 13:35:56', 'John_Christopher (uid: 85) upgraded the stash of their Glendale (id: 182) to level 2/3.'),
(97, '2023-09-26 13:35:57', 'John_Christopher (uid: 85) upgraded the stash of their Glendale (id: 182) to level 3/3.'),
(98, '2023-09-26 13:36:03', 'John_Christopher (uid: 85) upgraded the lock of their Glendale (id: 182).'),
(99, '2023-09-26 13:43:01', 'John_Christopher (uid: 85) purchased white neon for their Glendale (id: 182)'),
(100, '2023-09-26 23:32:51', 'Cruz_Annan (uid: 2) purchased a Manana for $320000.'),
(101, '2023-09-26 23:34:03', 'Cruz_Annan (uid: 2) (IP: 103.155.223.41) sold their Manana (id: 187) for $1 to Subhiksha_Miri (uid: 146) (IP: 103.137.174.150)'),
(102, '2023-09-27 11:42:29', 'Tg_Wolf (uid: 168) purchased a Quad for $320000.'),
(103, '2023-09-28 11:07:43', 'Simon_Josh (uid: 1) purchased House (id: 8) for $820000.'),
(104, '2023-09-28 11:09:10', 'Simon_Josh (uid: 1) purchased House (id: 8) for $820000.'),
(105, '2023-09-28 11:12:47', 'Simon_Josh (uid: 1) upgraded their house (id: 8) to level 1 for $25000.'),
(106, '2023-09-28 11:13:03', 'Simon_Josh (uid: 1) upgraded their house (id: 8) to level 2 for $50000.'),
(107, '2023-09-28 11:13:11', 'Simon_Josh (uid: 1) upgraded their house (id: 8) to level 3 for $75000.'),
(108, '2023-09-28 11:13:20', 'Simon_Josh (uid: 1) upgraded their house (id: 8) to level 4 for $100000.'),
(109, '2023-09-28 11:13:32', 'Simon_Josh (uid: 1) upgraded their house (id: 8) to level 5 for $125000.'),
(110, '2023-09-28 15:20:29', 'Tg_Charley (uid: 176) purchased a Solair for $420000.'),
(111, '2023-09-29 13:49:18', 'Tg_Charley (uid: 176) purchased a Pony for $480000.'),
(112, '2023-09-29 14:39:42', 'Tg_Charley (uid: 176) purchased pink neon for their Solair (id: 192)'),
(113, '2023-09-29 23:10:19', 'John_Christopher (uid: 85) sold their Tool Shop business (id: 130) to the state for $3750000'),
(114, '2023-10-01 12:52:22', 'Simon_Josh (uid: 1) claimed a Flash for FREE.'),
(115, '2023-10-01 13:53:02', 'Tg_Charley (uid: 176) purchased a Fortune for $300000.'),
(116, '2023-10-01 13:57:48', 'Tg_Charley (uid: 176) purchased a Burrito for $500000.'),
(117, '2023-10-01 14:08:17', 'Tg_Charley (uid: 176) purchased red neon for their Fortune (id: 217)'),
(118, '2023-10-01 14:11:23', 'Tg_Charley (uid: 176) purchased yellow neon for their Burrito (id: 218)'),
(119, '2023-10-01 14:11:27', 'TG_Mikey (uid: 180) upgraded the stash of their Uranus (id: 214) to level 1/3.'),
(120, '2023-10-01 14:11:42', 'TG_Mikey (uid: 180) purchased white neon for their Uranus (id: 214)'),
(121, '2023-10-01 14:12:02', 'TG_Mikey (uid: 180) upgraded the lock of their Uranus (id: 214).'),
(122, '2023-10-01 14:12:17', 'TG_Mikey (uid: 180) upgraded the GPS of their Uranus (id: 214).'),
(123, '2023-10-01 15:19:26', 'TG_Mikey (uid: 180) upgraded the stash of their Hotknife (id: 216) to level 1/3.'),
(124, '2023-10-01 15:19:45', 'TG_Mikey (uid: 180) upgraded the stash of their Hotknife (id: 216) to level 2/3.'),
(125, '2023-10-01 15:20:18', 'TG_Mikey (uid: 180) upgraded the stash of their Hotknife (id: 216) to level 3/3.'),
(126, '2023-10-01 15:20:31', 'TG_Mikey (uid: 180) purchased white neon for their Hotknife (id: 216)'),
(127, '2023-10-01 15:20:47', 'TG_Mikey (uid: 180) upgraded the lock of their Hotknife (id: 216).'),
(128, '2023-10-01 15:20:56', 'TG_Mikey (uid: 180) upgraded the GPS of their Hotknife (id: 216).'),
(129, '2023-10-01 15:21:44', 'TG_Mikey (uid: 180) paid $2000 to set the license plate of their Hotknife (id: 216) to MIKEY.'),
(130, '2023-10-01 15:42:01', 'TG_Mikey (uid: 180) upgraded the stash of their Uranus (id: 214) to level 2/3.'),
(131, '2023-10-01 15:42:10', 'TG_Mikey (uid: 180) upgraded the stash of their Uranus (id: 214) to level 3/3.'),
(132, '2023-10-01 15:42:51', 'TG_Mikey (uid: 180) paid $2000 to set the license plate of their Uranus (id: 214) to MIKEY.'),
(133, '2023-10-01 16:02:39', 'TG_Mikey (uid: 180) paid $2000 to set the license plate of their NRG-500 (id: 215) to MIKEY.'),
(134, '2023-10-01 16:09:11', 'Simon_Josh (uid: 1) upgraded the stash of their Flash (id: 213) to level 1/3.'),
(135, '2023-10-01 16:09:13', 'Simon_Josh (uid: 1) upgraded the stash of their Flash (id: 213) to level 2/3.'),
(136, '2023-10-01 16:09:14', 'Simon_Josh (uid: 1) upgraded the stash of their Flash (id: 213) to level 3/3.'),
(137, '2023-10-01 16:09:23', 'Simon_Josh (uid: 1) upgraded the GPS of their Flash (id: 213).'),
(138, '2023-10-01 16:09:28', 'Simon_Josh (uid: 1) upgraded the lock of their Flash (id: 213).'),
(139, '2023-10-01 16:09:36', 'Simon_Josh (uid: 1) purchased white neon for their Flash (id: 213)'),
(140, '2023-10-01 16:09:44', 'Simon_Josh (uid: 1) paid $20000 to set the license plate of their Flash (id: 213) to rjryt.'),
(141, '2023-10-01 16:24:01', 'Chekuthan_Lazer (uid: 164) purchased a BMX for $10000.'),
(142, '2023-10-01 16:48:38', 'Simon_Josh (uid: 1) purchased pink neon for their Flash (id: 213)'),
(143, '2023-10-01 19:41:48', 'John_Christopher (uid: 85) upgraded the stash of their Sultan (id: 222) to level 1/3.'),
(144, '2023-10-01 19:41:50', 'John_Christopher (uid: 85) upgraded the stash of their Sultan (id: 222) to level 2/3.'),
(145, '2023-10-01 19:41:51', 'John_Christopher (uid: 85) upgraded the stash of their Sultan (id: 222) to level 3/3.'),
(146, '2023-10-01 19:42:05', 'John_Christopher (uid: 85) upgraded the GPS of their Sultan (id: 222).'),
(147, '2023-10-01 19:42:28', 'John_Christopher (uid: 85) upgraded the lock of their Sultan (id: 222).'),
(148, '2023-10-01 19:48:54', 'John_Christopher (uid: 85) purchased yellow neon for their Sultan (id: 222)'),
(149, '2023-10-01 22:41:21', 'Tg_Charley (uid: 176) sold their FCR-900 (id: 191) to the dealership for $0'),
(150, '2023-10-01 23:06:39', 'Tg_Charley (uid: 176) purchased a Euros for $700000.'),
(151, '2023-10-02 01:07:37', 'TG_Mikey (uid: 180) claimed a Elegy for FREE.'),
(152, '2023-10-02 01:27:33', 'Tg_Mikey (uid: 180) claimed a Flash for FREE.'),
(153, '2023-10-02 01:44:38', 'Tg_Mikey (uid: 180) claimed a Stratum for FREE.'),
(154, '2023-10-02 01:52:23', 'Tg_Mikey (uid: 180) upgraded the stash of their Stratum (id: 228) to level 1/3.'),
(155, '2023-10-02 01:52:33', 'Tg_Mikey (uid: 180) upgraded the stash of their Stratum (id: 228) to level 2/3.'),
(156, '2023-10-02 01:52:43', 'Tg_Mikey (uid: 180) upgraded the stash of their Stratum (id: 228) to level 3/3.'),
(157, '2023-10-02 01:53:11', 'Tg_Mikey (uid: 180) purchased yellow neon for their Stratum (id: 228)'),
(158, '2023-10-02 01:53:23', 'Tg_Mikey (uid: 180) upgraded the lock of their Stratum (id: 228).'),
(159, '2023-10-02 01:53:35', 'Tg_Mikey (uid: 180) upgraded the GPS of their Stratum (id: 228).'),
(160, '2023-10-02 01:59:12', 'Tg_Mikey (uid: 180) upgraded the stash of their Elegy (id: 226) to level 1/3.'),
(161, '2023-10-02 01:59:21', 'Tg_Mikey (uid: 180) upgraded the stash of their Elegy (id: 226) to level 2/3.'),
(162, '2023-10-02 01:59:30', 'Tg_Mikey (uid: 180) upgraded the stash of their Elegy (id: 226) to level 3/3.'),
(163, '2023-10-02 02:00:09', 'Tg_Mikey (uid: 180) purchased white neon for their Elegy (id: 226)'),
(164, '2023-10-02 02:00:20', 'Tg_Mikey (uid: 180) upgraded the GPS of their Elegy (id: 226).'),
(165, '2023-10-02 02:00:32', 'Tg_Mikey (uid: 180) upgraded the lock of their Elegy (id: 226).'),
(166, '2023-10-02 02:01:10', 'Tg_Mikey (uid: 180) purchased green neon for their Elegy (id: 226)'),
(167, '2023-10-02 02:02:09', 'Tg_Mikey (uid: 180) purchased red neon for their Elegy (id: 226)'),
(168, '2023-10-02 02:10:50', 'Tg_Mikey (uid: 180) upgraded the stash of their Flash (id: 227) to level 1/3.'),
(169, '2023-10-02 02:10:58', 'Tg_Mikey (uid: 180) upgraded the stash of their Flash (id: 227) to level 2/3.'),
(170, '2023-10-02 02:11:05', 'Tg_Mikey (uid: 180) upgraded the stash of their Flash (id: 227) to level 3/3.'),
(171, '2023-10-02 02:12:16', 'Tg_Mikey (uid: 180) purchased white neon for their Flash (id: 227)'),
(172, '2023-10-02 02:12:29', 'Tg_Mikey (uid: 180) purchased yellow neon for their Flash (id: 227)'),
(173, '2023-10-02 02:12:41', 'Tg_Mikey (uid: 180) purchased white neon for their Flash (id: 227)'),
(174, '2023-10-02 02:12:57', 'Tg_Mikey (uid: 180) upgraded the lock of their Flash (id: 227).'),
(175, '2023-10-02 02:13:04', 'Tg_Mikey (uid: 180) upgraded the GPS of their Flash (id: 227).'),
(176, '2023-10-02 11:20:13', 'Noxi_Op (uid: 93) purchased green neon for their Elegy (id: 113)'),
(177, '2023-10-02 11:20:42', 'Noxi_Op (uid: 93) upgraded the stash of their Elegy (id: 113) to level 1/3.'),
(178, '2023-10-02 11:20:47', 'Noxi_Op (uid: 93) upgraded the stash of their Elegy (id: 113) to level 2/3.'),
(179, '2023-10-02 11:20:47', 'Noxi_Op (uid: 93) upgraded the stash of their Elegy (id: 113) to level 3/3.'),
(180, '2023-10-02 13:33:57', 'John_Christopher (uid: 85) upgraded the lock of their Euros (id: 225).'),
(181, '2023-10-02 13:34:36', 'John_Christopher (uid: 85) upgraded the stash of their Euros (id: 225) to level 1/3.'),
(182, '2023-10-02 13:34:38', 'John_Christopher (uid: 85) upgraded the stash of their Euros (id: 225) to level 2/3.'),
(183, '2023-10-02 13:34:39', 'John_Christopher (uid: 85) upgraded the stash of their Euros (id: 225) to level 3/3.'),
(184, '2023-10-02 21:54:33', 'Tg_Charley (uid: 176) sold their Solair (id: 192) to the dealership for $315000'),
(185, '2023-10-02 21:55:05', 'Tg_Charley (uid: 176) purchased a Sentinel for $320000.'),
(186, '2023-10-02 22:13:57', 'Tg_Charley (uid: 176) sold their Fortune (id: 217) to the dealership for $225000'),
(187, '2023-10-02 22:14:45', 'Tg_Charley (uid: 176) purchased a Sabre for $320000.'),
(188, '2023-10-02 22:15:07', 'Tg_Charley (uid: 176) sold their Sabre (id: 230) to the dealership for $240000'),
(189, '2023-10-02 22:15:52', 'Tg_Charley (uid: 176) purchased a Tornado for $260000.'),
(190, '2023-10-02 22:17:18', 'Tg_Charley (uid: 176) sold their Tornado (id: 231) to the dealership for $195000'),
(191, '2023-10-02 22:18:02', 'Tg_Charley (uid: 176) purchased a Sabre for $320000.'),
(192, '2023-10-02 22:18:16', 'Tg_Charley (uid: 176) sold their Sabre (id: 232) to the dealership for $240000'),
(193, '2023-10-02 22:18:32', 'Tg_Charley (uid: 176) purchased a Sabre for $320000.'),
(194, '2023-10-02 22:19:49', 'Tg_Charley (uid: 176) sold their Sabre (id: 233) to the dealership for $240000'),
(195, '2023-10-03 14:35:18', 'Tg_Charley (uid: 176) purchased a Tahoma for $230000.'),
(196, '2023-10-03 21:20:03', 'Devil_Dude (uid: 87) purchased a Pony for $480000.'),
(197, '2023-10-04 15:28:44', 'Tg_David (uid: 167) sold their FCR-900 (id: 176) to the dealership for $0'),
(198, '2023-10-04 15:47:26', 'Tg_David (uid: 167) purchased a Pony for $480000.'),
(199, '2023-10-05 00:11:10', 'Tg_Charley (uid: 176) sold their Tahoma (id: 234) to the dealership for $172500'),
(200, '2023-10-05 00:12:55', 'Tg_Charley (uid: 176) purchased a Voodoo for $310000.'),
(201, '2023-10-05 00:28:48', 'John_Christopher (uid: 85) purchased yellow neon for their Yosemite (id: 170)'),
(202, '2023-10-05 00:29:00', 'John_Christopher (uid: 85) upgraded the stash of their Yosemite (id: 170) to level 1/3.'),
(203, '2023-10-05 00:29:01', 'John_Christopher (uid: 85) upgraded the stash of their Yosemite (id: 170) to level 2/3.'),
(204, '2023-10-05 00:29:30', 'John_Christopher (uid: 85) upgraded the stash of their Yosemite (id: 170) to level 3/3.'),
(205, '2023-10-05 00:29:42', 'John_Christopher (uid: 85) upgraded the lock of their Yosemite (id: 170).'),
(206, '2023-10-05 00:29:50', 'John_Christopher (uid: 85) upgraded the GPS of their Yosemite (id: 170).'),
(207, '2023-10-05 10:03:58', 'Tg_Charley (uid: 176) upgraded the stash of their Voodoo (id: 241) to level 1/3.'),
(208, '2023-10-05 10:04:00', 'Tg_Charley (uid: 176) upgraded the stash of their Voodoo (id: 241) to level 2/3.'),
(209, '2023-10-05 10:04:03', 'Tg_Charley (uid: 176) upgraded the stash of their Voodoo (id: 241) to level 3/3.'),
(210, '2023-10-05 20:23:29', 'El_Jay (uid: 185) purchased a Mountain Bike for $1800.'),
(211, '2023-10-05 23:17:51', 'Cruz_Annan (uid: 2) purchased a Sentinel for $320000.'),
(212, '2023-10-05 23:25:58', 'John_Christopher (uid: 85) upgraded the stash of their Sentinel (id: 244) to level 1/3.'),
(213, '2023-10-05 23:25:59', 'John_Christopher (uid: 85) upgraded the stash of their Sentinel (id: 244) to level 2/3.'),
(214, '2023-10-05 23:26:00', 'John_Christopher (uid: 85) upgraded the stash of their Sentinel (id: 244) to level 3/3.'),
(215, '2023-10-05 23:26:07', 'John_Christopher (uid: 85) upgraded the GPS of their Sentinel (id: 244).'),
(216, '2023-10-05 23:26:14', 'John_Christopher (uid: 85) upgraded the lock of their Sentinel (id: 244).'),
(217, '2023-10-06 00:22:33', 'Cruz_Annan (uid: 2) purchased House (id: 13) for $800000.'),
(218, '2023-10-06 00:25:22', 'Cruz_Annan (uid: 2) purchased a Stratum for $1250000.'),
(219, '2023-10-06 00:35:39', 'John_Christopher (uid: 85) purchased pink neon for their Stratum (id: 245)'),
(220, '2023-10-06 00:35:45', 'John_Christopher (uid: 85) upgraded the stash of their Stratum (id: 245) to level 1/3.'),
(221, '2023-10-06 00:35:46', 'John_Christopher (uid: 85) upgraded the stash of their Stratum (id: 245) to level 2/3.'),
(222, '2023-10-06 00:35:48', 'John_Christopher (uid: 85) upgraded the stash of their Stratum (id: 245) to level 3/3.'),
(223, '2023-10-06 00:35:56', 'John_Christopher (uid: 85) upgraded the GPS of their Stratum (id: 245).'),
(224, '2023-10-06 00:36:05', 'John_Christopher (uid: 85) upgraded the lock of their Stratum (id: 245).'),
(225, '2023-10-06 00:36:33', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their Stratum (id: 245) to BOSS.'),
(226, '2023-10-06 01:04:09', 'Tg_Charley (uid: 176) purchased Tool Shop (id: 130) for $5000000.'),
(227, '2023-10-06 02:18:16', 'Tg_Charley (uid: 176) purchased Club/Bar (id: 133) for $2000000.'),
(228, '2023-10-06 13:52:59', 'Tg_Charley (uid: 176) sold their Sentinel (id: 229) to the dealership for $240000'),
(229, '2023-10-06 13:56:55', 'Tg_Charley (uid: 176) purchased a Tornado for $260000.'),
(230, '2023-10-06 13:58:44', 'Tg_Charley (uid: 176) sold their Voodoo (id: 241) to the dealership for $232500'),
(231, '2023-10-06 14:03:03', 'Tg_Charley (uid: 176) purchased a Willard for $300000.'),
(232, '2023-10-06 14:04:23', 'Tg_Charley (uid: 176) sold their Willard (id: 247) to the dealership for $225000'),
(233, '2023-10-06 14:07:42', 'Tg_Charley (uid: 176) purchased a Blista Compact for $930000.'),
(234, '2023-10-06 14:13:05', 'Tg_Charley (uid: 176) upgraded the stash of their Blista Compact (id: 248) to level 1/3.'),
(235, '2023-10-06 19:53:13', 'Tg_Charley (uid: 176) sold their Blista Compact (id: 248) to the dealership for $697500'),
(236, '2023-10-06 19:57:51', 'Tg_Charley (uid: 176) purchased a FCR-900 for $220000.'),
(237, '2023-10-06 22:53:45', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their Elegy (id: 117) to 1.'),
(238, '2023-10-07 00:41:54', 'Tg_Charley (uid: 176) purchased a Freeway for $180000.'),
(239, '2023-10-07 08:09:30', 'John_Christopher (uid: 85) purchased Resturant (id: 146) for $3000000.'),
(240, '2023-10-07 10:04:46', 'Tg_Charley (uid: 176) purchased a Mesa for $1210000.'),
(241, '2023-10-07 10:10:35', 'Tg_Charley (uid: 176) purchased Resturant (id: 107) for $15000000.'),
(242, '2023-10-07 19:11:53', 'Itachi_Uchiha (uid: 193) purchased a Bike for $12000.'),
(243, '2023-10-07 21:11:25', 'John_Christopher (uid: 85) upgraded the GPS of their Bloodring Banger (id: 208).'),
(244, '2023-10-07 21:11:33', 'John_Christopher (uid: 85) purchased red neon for their Bloodring Banger (id: 208)'),
(245, '2023-10-07 21:11:42', 'John_Christopher (uid: 85) upgraded the stash of their Bloodring Banger (id: 208) to level 1/3.'),
(246, '2023-10-07 21:11:43', 'John_Christopher (uid: 85) upgraded the stash of their Bloodring Banger (id: 208) to level 2/3.'),
(247, '2023-10-07 21:11:44', 'John_Christopher (uid: 85) upgraded the stash of their Bloodring Banger (id: 208) to level 3/3.'),
(248, '2023-10-07 21:11:50', 'John_Christopher (uid: 85) upgraded the lock of their Bloodring Banger (id: 208).'),
(249, '2023-10-07 21:20:01', 'John_Christopher (uid: 85) purchased blue neon for their Uranus (id: 211)'),
(250, '2023-10-08 11:06:56', 'Tg_Charley (uid: 176) purchased a Flash for $1800000.'),
(251, '2023-10-08 12:29:37', 'Itachi_Uchiha (uid: 193) purchased a Premier for $420000.'),
(252, '2023-10-08 12:31:34', 'Tg_Charley (uid: 176) purchased a Premier for $420000.'),
(253, '2023-10-08 13:01:33', 'Tg_Charley (uid: 176) purchased a Yosemite for $650000.'),
(254, '2023-10-08 16:24:17', 'Simon_Josh (uid: 1) paid $2000 to set the license plate of their Euros (id: 138) to RJRYT.'),
(255, '2023-10-08 20:12:07', 'Mufi_Annan (uid: 184) upgraded the lock of their Sultan (id: 264).'),
(256, '2023-10-08 22:17:51', 'Tg_Charley (uid: 176) sold their Freeway (id: 252) to the dealership for $135000'),
(257, '2023-10-08 22:36:49', 'Simon_Josh (uid: 1) sold their Sultan (id: 261) to the dealership for $0'),
(258, '2023-10-09 08:31:08', 'John_Christopher (uid: 85) upgraded the stash of their Alpha (id: 223) to level 1/3.'),
(259, '2023-10-09 08:31:10', 'John_Christopher (uid: 85) upgraded the stash of their Alpha (id: 223) to level 2/3.'),
(260, '2023-10-09 08:31:11', 'John_Christopher (uid: 85) upgraded the stash of their Alpha (id: 223) to level 3/3.'),
(261, '2023-10-09 08:31:18', 'John_Christopher (uid: 85) upgraded the GPS of their Alpha (id: 223).'),
(262, '2023-10-09 08:31:28', 'John_Christopher (uid: 85) upgraded the lock of their Alpha (id: 223).'),
(263, '2023-10-09 08:32:52', 'Tg_Charley (uid: 176) sold their Club/Bar business (id: 133) to the state for $1500000'),
(264, '2023-10-09 08:33:52', 'Tg_Charley (uid: 176) purchased a Stratum for $1250000.'),
(265, '2023-10-09 08:37:10', 'John_Christopher (uid: 85) purchased red neon for their Alpha (id: 223)'),
(266, '2023-10-09 08:43:35', 'John_Christopher (uid: 85) upgraded the stash of their Stratum (id: 267) to level 1/3.'),
(267, '2023-10-09 08:43:37', 'John_Christopher (uid: 85) upgraded the stash of their Stratum (id: 267) to level 2/3.'),
(268, '2023-10-09 08:43:38', 'John_Christopher (uid: 85) upgraded the stash of their Stratum (id: 267) to level 3/3.'),
(269, '2023-10-09 08:44:02', 'John_Christopher (uid: 85) upgraded the lock of their Stratum (id: 267).'),
(270, '2023-10-09 08:44:17', 'John_Christopher (uid: 85) upgraded the GPS of their Stratum (id: 267).'),
(271, '2023-10-09 08:44:24', 'John_Christopher (uid: 85) purchased white neon for their Stratum (id: 267)'),
(272, '2023-10-09 22:44:18', 'John_Christopher (uid: 85) upgraded the stash of their Sultan (id: 264) to level 1/3.'),
(273, '2023-10-09 22:44:22', 'John_Christopher (uid: 85) upgraded the stash of their Sultan (id: 264) to level 2/3.'),
(274, '2023-10-09 22:44:23', 'John_Christopher (uid: 85) upgraded the stash of their Sultan (id: 264) to level 3/3.'),
(275, '2023-10-09 22:44:45', 'John_Christopher (uid: 85) upgraded the GPS of their Sultan (id: 264).'),
(276, '2023-10-09 22:46:01', 'John_Christopher (uid: 85) purchased white neon for their Sultan (id: 264)'),
(277, '2023-10-09 23:06:08', 'Tg_David (uid: 167) (IP: 137.97.116.160) sold their Sultan (id: 270) for $1 to Mufi_Annan (uid: 184) (IP: 103.175.89.55)'),
(278, '2023-10-10 20:38:32', 'Chekuttan_vasu (uid: 165) purchased a Mountain Bike for $1800.'),
(279, '2023-10-11 20:05:26', 'John_Christopher (uid: 85) purchased pink neon for their Flash (id: 164)'),
(280, '2023-10-11 22:21:30', 'Tg_Charley (uid: 176) sold their Resturant business (id: 107) to the state for $11250000'),
(281, '2023-10-12 15:02:45', 'Churali_Thankan (uid: 204) purchased a Sabre for $320000.'),
(282, '2023-10-12 15:06:21', 'John_Christopher (uid: 85) sold their Sanchez (id: 183) to the dealership for $112500'),
(283, '2023-10-12 15:06:37', 'John_Christopher (uid: 85) purchased a Pony for $480000.'),
(284, '2023-10-12 15:19:59', 'John_Christopher (uid: 85) (IP: 42.106.181.75) sold their Pony (id: 276) for $1 to Tg_Charley (uid: 176) (IP: 137.97.95.191)'),
(285, '2023-10-12 15:20:11', 'John_Christopher (uid: 85) purchased a Sanchez for $150000.'),
(286, '2023-10-12 15:20:46', 'John_Christopher (uid: 85) (IP: 42.106.181.75) sold their Sanchez (id: 277) for $1 to Tg_Charley (uid: 176) (IP: 137.97.95.191)'),
(287, '2023-10-12 15:20:58', 'John_Christopher (uid: 85) purchased a Huntley for $910000.'),
(288, '2023-10-12 15:21:50', 'Tg_Charley (uid: 176) (IP: 137.97.95.191) sold their Pony (id: 276) for $1 to John_Christopher (uid: 85) (IP: 42.106.181.75)'),
(289, '2023-10-12 15:21:58', 'Tg_Charley (uid: 176) (IP: 137.97.95.191) sold their Sanchez (id: 277) for $1 to John_Christopher (uid: 85) (IP: 42.106.181.75)'),
(290, '2023-10-12 15:23:50', 'Tg_Charley (uid: 176) (IP: 137.97.95.191) sold their FCR-900 (id: 249) for $1 to John_Christopher (uid: 85) (IP: 42.106.181.75)'),
(291, '2023-10-12 15:24:13', 'Tg_Charley (uid: 176) purchased a Admiral for $310000.'),
(292, '2023-10-12 15:24:39', 'John_Christopher (uid: 85) (IP: 42.106.181.75) sold their FCR-900 (id: 249) for $1 to Tg_Charley (uid: 176) (IP: 137.97.95.191)'),
(293, '2023-10-12 15:34:25', 'John_Christopher (uid: 85) sold their Resturant business (id: 146) to the state for $2250000'),
(294, '2023-10-12 15:50:12', 'John_Christopher (uid: 85) purchased white neon for their Huntley (id: 278)'),
(295, '2023-10-12 15:50:19', 'John_Christopher (uid: 85) upgraded the lock of their Huntley (id: 278).'),
(296, '2023-10-12 15:50:24', 'John_Christopher (uid: 85) upgraded the stash of their Huntley (id: 278) to level 1/3.'),
(297, '2023-10-12 15:50:25', 'John_Christopher (uid: 85) upgraded the stash of their Huntley (id: 278) to level 2/3.'),
(298, '2023-10-12 15:50:27', 'John_Christopher (uid: 85) upgraded the stash of their Huntley (id: 278) to level 3/3.'),
(299, '2023-10-12 15:51:00', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their Huntley (id: 278) to 8055.'),
(300, '2023-10-12 15:51:32', 'John_Christopher (uid: 85) upgraded the GPS of their Huntley (id: 278).'),
(301, '2023-10-12 15:54:48', 'John_Christopher (uid: 85) upgraded the lock of their Pony (id: 276).'),
(302, '2023-10-12 15:56:08', 'John_Christopher (uid: 85) upgraded the stash of their Pony (id: 276) to level 1/3.'),
(303, '2023-10-12 15:56:10', 'John_Christopher (uid: 85) upgraded the stash of their Pony (id: 276) to level 2/3.'),
(304, '2023-10-12 15:56:11', 'John_Christopher (uid: 85) upgraded the stash of their Pony (id: 276) to level 3/3.'),
(305, '2023-10-12 16:19:02', 'Tg_Charley (uid: 176) sold their Admiral (id: 279) to the dealership for $232500'),
(306, '2023-10-12 16:19:43', 'Tg_Charley (uid: 176) (IP: 137.97.95.191) sold their FCR-900 (id: 249) for $1 to Itachi_Uchiha (uid: 193) (IP: 106.200.79.145)'),
(307, '2023-10-12 16:19:54', 'Tg_Charley (uid: 176) purchased a Tampa for $500000.'),
(308, '2023-10-12 16:21:07', 'Itachi_Uchiha (uid: 193) (IP: 106.200.79.145) sold their FCR-900 (id: 249) for $1 to Tg_Charley (uid: 176) (IP: 137.97.95.191)'),
(309, '2023-10-12 16:22:34', 'Itachi_Uchiha (uid: 193) purchased a Euros for $700000.'),
(310, '2023-10-12 16:34:44', 'Tg_Charley (uid: 176) purchased red neon for their Tampa (id: 280)'),
(311, '2023-10-13 00:37:49', 'Churali_Thankan (uid: 204) upgraded the lock of their Sabre (id: 275).'),
(312, '2023-10-13 00:37:58', 'Churali_Thankan (uid: 204) upgraded the stash of their Sabre (id: 275) to level 1/3.'),
(313, '2023-10-13 00:38:00', 'Churali_Thankan (uid: 204) upgraded the stash of their Sabre (id: 275) to level 2/3.'),
(314, '2023-10-13 00:38:02', 'Churali_Thankan (uid: 204) upgraded the stash of their Sabre (id: 275) to level 3/3.'),
(315, '2023-10-13 00:40:43', 'Churali_Thankan (uid: 204) upgraded the GPS of their Sabre (id: 275).'),
(316, '2023-10-13 00:41:34', 'Churali_Thankan (uid: 204) purchased white neon for their Sabre (id: 275)'),
(317, '2023-10-13 21:52:29', 'Raju_Annan (uid: 97) paid $20000 to set the license plate of their Bullet (id: 190) to JOKER.'),
(318, '2023-10-13 21:52:56', 'Raju_Annan (uid: 97) purchased white neon for their Bullet (id: 190)'),
(319, '2023-10-13 21:53:17', 'Raju_Annan (uid: 97) purchased yellow neon for their Bullet (id: 190)'),
(320, '2023-10-15 13:00:39', 'Chekuthan_Lazer (uid: 164) purchased a Bike for $12000.'),
(321, '2023-10-16 00:11:46', 'John_Christopher (uid: 85) purchased a ZR-350 for $30000000.'),
(322, '2023-10-16 00:15:55', 'John_Christopher (uid: 85) upgraded the stash of their ZR-350 (id: 286) to level 1/3.'),
(323, '2023-10-16 00:15:58', 'John_Christopher (uid: 85) upgraded the stash of their ZR-350 (id: 286) to level 2/3.'),
(324, '2023-10-16 00:16:00', 'John_Christopher (uid: 85) upgraded the stash of their ZR-350 (id: 286) to level 3/3.'),
(325, '2023-10-16 00:16:18', 'John_Christopher (uid: 85) purchased white neon for their ZR-350 (id: 286)'),
(326, '2023-10-16 00:16:36', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their ZR-350 (id: 286) to 8055.'),
(327, '2023-10-16 00:16:43', 'John_Christopher (uid: 85) upgraded the GPS of their ZR-350 (id: 286).'),
(328, '2023-10-16 00:16:52', 'John_Christopher (uid: 85) upgraded the lock of their ZR-350 (id: 286).'),
(329, '2023-10-16 00:40:32', 'Mr_Parunth_Vasu (uid: 101) claimed a Elegy for FREE.'),
(330, '2023-10-16 00:42:10', 'Mr_Parunth_Vasu (uid: 101) claimed a Stratum for FREE.'),
(331, '2023-10-16 00:42:50', 'Mr_Parunth_Vasu (uid: 101) claimed a Mesa for FREE.'),
(332, '2023-10-16 00:49:49', 'John_Christopher (uid: 85) upgraded the stash of their ZR-350 (id: 292) to level 1/3.'),
(333, '2023-10-16 00:49:51', 'John_Christopher (uid: 85) upgraded the stash of their ZR-350 (id: 292) to level 2/3.'),
(334, '2023-10-16 00:49:53', 'John_Christopher (uid: 85) upgraded the stash of their ZR-350 (id: 292) to level 3/3.'),
(335, '2023-10-16 00:49:59', 'John_Christopher (uid: 85) upgraded the lock of their ZR-350 (id: 292).'),
(336, '2023-10-16 00:50:04', 'John_Christopher (uid: 85) upgraded the GPS of their ZR-350 (id: 292).'),
(337, '2023-10-16 00:50:11', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their ZR-350 (id: 292) to 8055.'),
(338, '2023-10-16 00:50:18', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their ZR-350 (id: 292) to BOSS.'),
(339, '2023-10-16 00:51:01', 'John_Christopher (uid: 85) purchased white neon for their ZR-350 (id: 292)'),
(340, '2023-10-16 10:25:49', 'John_Christopher (uid: 85) purchased yellow neon for their Cheetah (id: 285)'),
(341, '2023-10-16 10:25:56', 'John_Christopher (uid: 85) upgraded the GPS of their Cheetah (id: 285).'),
(342, '2023-10-16 10:26:00', 'John_Christopher (uid: 85) upgraded the lock of their Cheetah (id: 285).'),
(343, '2023-10-16 10:26:08', 'John_Christopher (uid: 85) upgraded the stash of their Cheetah (id: 285) to level 1/3.'),
(344, '2023-10-16 10:26:09', 'John_Christopher (uid: 85) upgraded the stash of their Cheetah (id: 285) to level 2/3.'),
(345, '2023-10-16 10:26:10', 'John_Christopher (uid: 85) upgraded the stash of their Cheetah (id: 285) to level 3/3.'),
(346, '2023-10-16 10:27:38', 'John_Christopher (uid: 85) purchased red neon for their Cheetah (id: 285)'),
(347, '2023-10-16 10:30:51', 'John_Christopher (uid: 85) purchased red neon for their Stratum (id: 288)'),
(348, '2023-10-16 10:30:56', 'John_Christopher (uid: 85) upgraded the stash of their Stratum (id: 288) to level 1/3.'),
(349, '2023-10-16 10:30:57', 'John_Christopher (uid: 85) upgraded the stash of their Stratum (id: 288) to level 2/3.'),
(350, '2023-10-16 10:30:58', 'John_Christopher (uid: 85) upgraded the stash of their Stratum (id: 288) to level 3/3.'),
(351, '2023-10-16 10:31:05', 'John_Christopher (uid: 85) upgraded the lock of their Stratum (id: 288).'),
(352, '2023-10-16 10:31:10', 'John_Christopher (uid: 85) upgraded the GPS of their Stratum (id: 288).'),
(353, '2023-10-16 10:37:56', 'John_Christopher (uid: 85) purchased blue neon for their Elegy (id: 287)'),
(354, '2023-10-16 10:38:03', 'John_Christopher (uid: 85) upgraded the stash of their Elegy (id: 287) to level 1/3.'),
(355, '2023-10-16 10:38:04', 'John_Christopher (uid: 85) upgraded the stash of their Elegy (id: 287) to level 2/3.'),
(356, '2023-10-16 10:38:05', 'John_Christopher (uid: 85) upgraded the stash of their Elegy (id: 287) to level 3/3.'),
(357, '2023-10-16 10:38:18', 'John_Christopher (uid: 85) upgraded the lock of their Elegy (id: 287).'),
(358, '2023-10-16 10:38:23', 'John_Christopher (uid: 85) upgraded the GPS of their Elegy (id: 287).'),
(359, '2023-10-16 10:40:46', 'John_Christopher (uid: 85) purchased green neon for their Mesa (id: 289)'),
(360, '2023-10-16 10:40:55', 'John_Christopher (uid: 85) upgraded the stash of their Mesa (id: 289) to level 1/3.'),
(361, '2023-10-16 10:40:56', 'John_Christopher (uid: 85) upgraded the stash of their Mesa (id: 289) to level 2/3.'),
(362, '2023-10-16 10:40:57', 'John_Christopher (uid: 85) upgraded the stash of their Mesa (id: 289) to level 3/3.'),
(363, '2023-10-16 10:41:03', 'John_Christopher (uid: 85) upgraded the GPS of their Mesa (id: 289).'),
(364, '2023-10-16 10:41:07', 'John_Christopher (uid: 85) upgraded the lock of their Mesa (id: 289).'),
(365, '2023-10-16 10:42:23', 'John_Christopher (uid: 85) purchased red neon for their Mesa (id: 289)'),
(366, '2023-10-16 10:44:12', 'John_Christopher (uid: 85) purchased green neon for their Cheetah (id: 285)'),
(367, '2023-10-16 10:44:18', 'John_Christopher (uid: 85) purchased yellow neon for their Cheetah (id: 285)'),
(368, '2023-10-16 10:46:59', 'John_Christopher (uid: 85) purchased green neon for their Sandking (id: 291)'),
(369, '2023-10-16 10:47:28', 'John_Christopher (uid: 85) upgraded the stash of their Sandking (id: 291) to level 1/3.'),
(370, '2023-10-16 10:47:29', 'John_Christopher (uid: 85) upgraded the stash of their Sandking (id: 291) to level 2/3.'),
(371, '2023-10-16 10:47:30', 'John_Christopher (uid: 85) upgraded the stash of their Sandking (id: 291) to level 3/3.'),
(372, '2023-10-16 10:48:07', 'John_Christopher (uid: 85) upgraded the lock of their Sandking (id: 291).'),
(373, '2023-10-16 10:48:12', 'John_Christopher (uid: 85) upgraded the GPS of their Sandking (id: 291).'),
(374, '2023-10-17 20:11:36', 'Suni_Mon (uid: 106) purchased a Euros for $700000.'),
(375, '2023-10-17 20:15:53', 'Suni_Mon (uid: 106) (IP: 223.227.126.255) sold their FCR-900 (id: 108) for $10 to Appu_Kuttan (uid: 103) (IP: 202.164.131.86)'),
(376, '2023-10-17 20:15:59', 'Suni_Mon (uid: 106) purchased a Voodoo for $310000.'),
(377, '2023-10-17 20:17:03', 'Suni_Mon (uid: 106) (IP: 223.227.126.255) sold their Voodoo (id: 298) for $100 to Appu_Kuttan (uid: 103) (IP: 202.164.131.86)'),
(378, '2023-10-17 20:17:33', 'Appu_Kuttan (uid: 103) (IP: 202.164.131.86) sold their FCR-900 (id: 108) for $1 to Suni_Mon (uid: 106) (IP: 223.227.126.255)'),
(379, '2023-10-18 23:51:18', 'Tg_Charley (uid: 176) sold their Flash (id: 257) to the dealership for $1350000'),
(380, '2023-10-19 22:31:02', 'Stranger_21142 (uid: 85) (IP: 42.111.241.120) sold their house (id: 4) for $1 to Stranger_3215 (uid: 176) (IP: 157.44.163.13)'),
(381, '2023-10-19 22:33:08', 'Stranger_3215 (uid: 176) (IP: 157.44.163.13) sold their house (id: 4) for $1 to Stranger_21142 (uid: 85) (IP: 42.111.241.120)'),
(382, '2023-10-19 23:04:52', 'John_Christopher (uid: 85) upgraded their house (id: 4) to level 2 for $50000.'),
(383, '2023-10-19 23:05:17', 'John_Christopher (uid: 85) upgraded their house (id: 4) to level 3 for $75000.'),
(384, '2023-10-20 21:52:31', 'Tg_Charley (uid: 176) sold their FCR-900 (id: 249) to the dealership for $165000'),
(385, '2023-10-20 21:53:21', 'Tg_Charley (uid: 176) purchased a Sunrise for $310000.'),
(386, '2023-10-20 22:03:30', 'John_Christopher (uid: 85) upgraded the stash of their Sunrise (id: 300) to level 1/3.'),
(387, '2023-10-20 22:03:32', 'John_Christopher (uid: 85) upgraded the stash of their Sunrise (id: 300) to level 2/3.'),
(388, '2023-10-20 22:03:33', 'John_Christopher (uid: 85) upgraded the stash of their Sunrise (id: 300) to level 3/3.'),
(389, '2023-10-20 22:04:13', 'John_Christopher (uid: 85) upgraded the lock of their Sunrise (id: 300).'),
(390, '2023-10-20 22:04:18', 'John_Christopher (uid: 85) upgraded the GPS of their Sunrise (id: 300).'),
(391, '2023-10-20 22:26:09', 'Tg_Charley (uid: 176) (IP: 157.44.204.122) sold their Yosemite (id: 260) for $1 to John_Christopher (uid: 85) (IP: 42.111.241.116)'),
(392, '2023-10-20 22:27:27', 'Tg_Charley (uid: 176) purchased a Regina for $370000.'),
(393, '2023-10-20 22:27:46', 'John_Christopher (uid: 85) (IP: 42.111.241.116) sold their Yosemite (id: 260) for $1 to Tg_Charley (uid: 176) (IP: 157.44.204.122)'),
(394, '2023-10-21 08:39:01', 'John_Christopher (uid: 85) purchased a Burrito for $500000.'),
(395, '2023-10-21 08:44:05', 'John_Christopher (uid: 85) upgraded the stash of their Burrito (id: 302) to level 1/3.'),
(396, '2023-10-21 08:44:07', 'John_Christopher (uid: 85) upgraded the stash of their Burrito (id: 302) to level 2/3.'),
(397, '2023-10-21 08:44:09', 'John_Christopher (uid: 85) upgraded the stash of their Burrito (id: 302) to level 3/3.'),
(398, '2023-10-21 08:44:14', 'John_Christopher (uid: 85) upgraded the lock of their Burrito (id: 302).'),
(399, '2023-10-21 08:44:18', 'John_Christopher (uid: 85) upgraded the GPS of their Burrito (id: 302).'),
(400, '2023-10-22 14:03:29', 'John_Christopher (uid: 85) upgraded the GPS of their Glendale (id: 182).'),
(401, '2023-10-22 14:06:28', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their Burrito (id: 302) to 123.'),
(402, '2023-11-01 11:59:25', 'John_Christopher (uid: 85) purchased a Hermes for $310000.'),
(403, '2023-11-01 12:02:43', 'John_Christopher (uid: 85) purchased white neon for their Hermes (id: 304)'),
(404, '2023-11-01 12:02:48', 'John_Christopher (uid: 85) paid $2000 to set the license plate of their Hermes (id: 304) to 001.'),
(405, '2023-11-01 12:03:10', 'John_Christopher (uid: 85) upgraded the GPS of their Hermes (id: 304).'),
(406, '2023-11-01 12:03:14', 'John_Christopher (uid: 85) upgraded the lock of their Hermes (id: 304).'),
(407, '2023-11-01 12:03:20', 'John_Christopher (uid: 85) upgraded the stash of their Hermes (id: 304) to level 1/3.'),
(408, '2023-11-01 12:03:21', 'John_Christopher (uid: 85) upgraded the stash of their Hermes (id: 304) to level 2/3.'),
(409, '2023-11-01 12:03:22', 'John_Christopher (uid: 85) upgraded the stash of their Hermes (id: 304) to level 3/3.');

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
(1, '2023-09-07 16:34:00', 'Cruz_Annan (uid: 2) prisoned Simon_Josh (uid: 1) for 5 minutes, reason: DM [/dm]'),
(2, '2023-09-08 14:22:48', 'Raju_Bhai (uid: 77) offline banned Noxi_Op, reason: Boss parnju'),
(3, '2023-09-08 14:23:31', 'Raju_Bhai (uid: 77) offline banned luttappi_gm, reason: Boss parnju'),
(4, '2023-09-08 14:23:40', 'Raju_Bhai (uid: 77) offline banned Luttappi_Gm, reason: Boss parnju'),
(5, '2023-09-08 17:00:24', 'Raju_Bhai (uid: 77) kicked John_Christopher (uid: 85), reason: AFK'),
(6, '2023-09-09 14:48:23', 'Cruz_Annan (uid: 2) has been prisoned for 10 minutes, reason: failing to change their name.'),
(7, '2023-09-09 19:29:23', 'Parunth_Vasu (uid: 101) has been prisoned for 10 minutes, reason: failing to change their name.'),
(8, '2023-09-10 15:02:53', 'Cruz_Annan (uid: 2) prisoned Pokkiri_Thomas (uid: 122) for 1 minutes, reason: 1'),
(9, '2023-09-10 15:21:16', 'Cruz_Annan (uid: 2) prisoned Sound_Toma (uid: 117) for 5 minutes, reason: hitiing'),
(10, '2023-09-10 17:27:25', 'Cruz_Annan (uid: 2) prisoned Raju_Bhai (uid: 77) for 2 minutes, reason: bug_nok'),
(11, '2023-09-12 15:17:23', 'Devil_Dude (uid: 87) prisoned Devil_Dude (uid: 87) for 5 minutes, reason: DM [/dm]'),
(12, '2023-09-14 17:41:17', 'Raju_Bhai (uid: 77) prisoned Raju_Bhai (uid: 77) for 5 minutes, reason: DM [/dm]'),
(13, '2023-09-16 13:50:21', 'Raju_Bhai (uid: 77) silently kicked Aibel_Bejoy (uid: 127), reason: AFK'),
(14, '2023-09-16 17:40:46', 'Raju_Bhai (uid: 77) prisoned Pothan_Vaava (uid: 116) for 1 minutes, reason: Bug Exploit'),
(15, '2023-09-19 21:50:12', 'Mr_Dinkan (uid: 77) kicked Subhiksha_Miri (uid: 146), reason: po'),
(16, '2023-09-20 18:51:58', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1), reason: s'),
(17, '2023-09-22 18:56:08', 'Mr_Dinkan (uid: 77) kicked John_Christopher (uid: 85), reason: AFK'),
(18, '2023-09-22 19:14:22', 'Mr_Dinkan (uid: 77) kicked John_Christopher (uid: 85), reason: AFK'),
(19, '2023-09-23 23:15:14', 'Cruz_Annan (uid: 2) kicked Starlord_Ak (uid: 123), reason: D'),
(20, '2023-09-29 00:29:02', 'Raju_Annan (uid: 97) prisoned Tg_Wolf (uid: 168) for 1 minutes, reason: chumma'),
(21, '2023-09-29 00:29:29', 'Raju_Annan (uid: 97) prisoned Tg_David (uid: 167) for 2 minutes, reason: chuma'),
(22, '2023-10-02 23:37:48', 'Cruz_Annan (uid: 2) prisoned John_Christopher (uid: 85) for 3 minutes, reason: provoking fbi officer'),
(23, '2023-10-04 18:18:25', 'SERVER prisoned Chekuthan_Lazer (uid: 164) for 15 minutes, reason: quitting during arrest'),
(24, '2023-10-04 18:18:47', 'SERVER prisoned Chekuttan_vasu (uid: 165) for 15 minutes, reason: quitting during arrest'),
(25, '2023-10-05 23:09:11', 'SERVER prisoned John_Christopher (uid: 85) for 15 minutes, reason: quitting during arrest'),
(26, '2023-10-06 00:02:02', 'Cruz_Annan (uid: 2) kicked Starlord_Ak (uid: 123), reason: POYIT VAQA'),
(27, '2023-10-06 00:03:24', 'Cruz_Annan (uid: 2) kicked Starlord_Ak (uid: 123), reason: POYIT VAQA'),
(28, '2023-10-06 00:07:48', 'Cruz_Annan (uid: 2) prisoned Starlord_Ak (uid: 123) for 10 minutes, reason: .'),
(29, '2023-10-07 10:14:27', 'Simon_Josh (uid: 1) kicked Simon_Josh (uid: 1), reason: afk'),
(30, '2023-10-07 10:16:08', 'Simon_Josh (uid: 1) kicked John_Christopher (uid: 85), reason: afk'),
(31, '2023-10-07 14:00:25', 'Simon_Josh (uid: 1) prisoned Itachi_Uchiha (uid: 193) for 1 minutes, reason: bug'),
(32, '2023-10-07 15:16:06', 'Simon_Josh (uid: 1) banned Suni_Mon (uid: 106), reason: toxic in ingame'),
(33, '2023-10-08 10:52:08', 'Cruz_Annan (uid: 2) offline prisoned TG_CHARLEY for 1 minutes, reason: 32'),
(34, '2023-10-09 07:42:27', 'cruzgaming offline banned Ammukutty_Carlos from discord, reason: lefted'),
(35, '2023-10-10 17:19:29', 'Simon_Josh (uid: 1) warned Tg_Charley (uid: 176), reason: bro dont ooc (1/3)'),
(36, '2023-10-12 15:12:14', 'John_Christopher (uid: 85) kicked Tg_Charley (uid: 176), reason: Afk'),
(37, '2023-10-13 18:30:03', 'SERVER prisoned Dagoja_Joel (uid: 194) for 15 minutes, reason: quitting during arrest');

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
(1, '2023-09-07 16:34:32', 'Cruz_Annan (uid: 2) has given Cruz_Annan (uid: 2) a {E5E4E2}Platinum{FFFFFF} Donator package for 365 days.'),
(2, '2023-09-16 04:47:50', '{800080}Bronze{FFFFFF} Donator Zx_Menny (uid: 137) has given John_Christopher (uid: 85) a temporary one hour package.'),
(3, '2023-09-16 17:50:02', '{800080}Bronze{FFFFFF} Donator Pothan_Vaava (uid: 116) has given John_Christopher (uid: 85) a temporary one hour package.'),
(4, '2023-09-18 13:28:16', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) a {800080}Bronze{FFFFFF} Donator package for 1 days.'),
(5, '2023-09-19 16:45:46', '{800080}Bronze{FFFFFF} Donator Blind_Kuttappan (uid: 157) has given John_Christopher (uid: 85) a temporary one hour package.'),
(6, '2023-09-26 13:24:59', '{800080}Bronze{FFFFFF} Donator Pichathi_Shaji (uid: 170) has given John_Christopher (uid: 85) a temporary one hour package.'),
(7, '2023-09-28 09:12:18', '{800080}Bronze{FFFFFF} Donator Pichathi_Shaji (uid: 170) has given John_Christopher (uid: 85) a temporary one hour package.'),
(8, '2023-09-29 16:17:57', '{800080}Bronze{FFFFFF} Donator Pichathi_Shaji (uid: 170) has given John_Christopher (uid: 85) a temporary one hour package.'),
(9, '2023-09-30 13:03:02', 'Simon_Josh (uid: 1) has given Simon_Josh (uid: 1) a {800080}Bronze{FFFFFF} Donator package for 1 days.'),
(10, '2023-10-01 11:43:42', 'Cruz_Annan (uid: 2) has given TG_Mikey (uid: 180) a {E5E4E2}Platinum{FFFFFF} Donator package for 365 days.'),
(11, '2023-10-07 19:30:59', 'Simon_Josh (uid: 1) has given Mr_Parunth_Vasu (uid: 101) a {E5E4E2}Platinum{FFFFFF} Donator package for 365 days.'),
(12, '2023-10-07 19:42:40', '{E5E4E2}Platinum{FFFFFF} Donator Mr_Parunth_Vasu (uid: 101) has given Zx_Menny (uid: 137) a temporary one hour package.'),
(13, '2023-10-12 14:59:46', '{800080}Bronze{FFFFFF} Donator Churali_Thankan (uid: 204) has given John_Christopher (uid: 85) a temporary one hour package.'),
(14, '2023-10-15 23:51:44', '{E5E4E2}Platinum{FFFFFF} Donator Cruz_Annan (uid: 2) has given John_Christopher (uid: 85) a temporary one hour package.'),
(15, '2023-10-16 10:53:33', '{E5E4E2}Platinum{FFFFFF} Donator Mr_Parunth_Vasu (uid: 101) has given John_Christopher (uid: 85) a temporary one hour package.'),
(16, '2023-10-26 09:58:35', 'John_Christopher (uid: 85) has given John_Christopher (uid: 85) a {800080}Bronze{FFFFFF} Donator package for 1 days.');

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
(4, 'XA-ARTEL', '2023-09-07', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 2),
(5, 'JK-MYJIO', '2023-09-07', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 1),
(6, 'JK-MYJIO', '2023-09-07', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 79),
(7, 'JK-MYJIO', '2023-09-08', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 81),
(8, 'XA-ARTEL', '2023-09-08', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 83),
(9, 'MA-IDEA', '2023-09-08', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 85),
(10, 'JK-MYJIO', '2023-09-08', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 87),
(11, 'XA-ARTEL', '2023-09-08', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 82),
(12, 'JK-MYJIO', '2023-09-08', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 88),
(14, 'XA-ARTEL', '2023-09-08', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 85),
(15, 'JK-MYJIO', '2023-09-08', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 85),
(16, 'XA-ARTEL', '2023-09-08', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 91),
(17, 'JK-MYJIO', '2023-09-08', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 94),
(18, 'JK-MYJIO', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 96),
(19, 'JK-MYJIO', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 103),
(20, 'JK-MYJIO', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 103),
(21, 'MA-IDEA', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 101),
(22, 'JL-IDEA', '2023-09-09', 'Your call last for 0 minutes and 5 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 101),
(23, 'XA-ARTEL', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 104),
(24, 'JK-MYJIO', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 107),
(25, 'XA-ARTEL', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 106),
(26, 'JL-ARTEL', '2023-09-09', 'Your call last for 0 minutes and 43 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 106),
(27, 'MA-IDEA', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 99),
(28, 'JL-IDEA', '2023-09-09', 'Your call last for 0 minutes and 12 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 101),
(29, 'JL-IDEA', '2023-09-09', 'Your call last for 0 minutes and 21 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 101),
(30, 'JL-IDEA', '2023-09-09', 'Your call last for 0 minutes and 24 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 101),
(31, 'JK-MYJIO', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 109),
(32, 'JL-JIOPAY', '2023-09-09', 'Your call last for 0 minutes and 5 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 109),
(33, 'XA-ARTEL', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 111),
(34, 'JK-MYJIO', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 112),
(35, 'JL-JIOPAY', '2023-09-09', 'Your call last for 0 minutes and 11 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 112),
(36, 'JK-MYJIO', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 115),
(37, 'XA-ARTEL', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 117),
(38, 'JL-ARTEL', '2023-09-09', 'Your call last for 0 minutes and 8 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 111),
(40, 'JL-ARTEL', '2023-09-09', 'Your call last for 0 minutes and 5 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 2),
(41, 'XA-ARTEL', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 116),
(42, 'JK-MYJIO', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 105),
(43, 'JL-JIOPAY', '2023-09-09', 'Your call last for 0 minutes and 22 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85),
(45, 'JK-MYJIO', '2023-09-09', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 118),
(46, 'JK-MYJIO', '2023-09-10', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 110),
(47, 'XA-ARTEL', '2023-09-10', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 122),
(48, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 18 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(49, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 25 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(50, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 15 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 116),
(51, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 15 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(52, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 18 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(54, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 11 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(55, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 15 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 2),
(56, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 24 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(57, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 23 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(58, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 24 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(59, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 12 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 117),
(60, 'XA-ARTEL', '2023-09-10', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 114),
(61, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 3 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(62, 'JL-ARTEL', '2023-09-10', 'Your call last for 2 minutes and 27 seconds. Call Rate: 1$/m You have charged $2~n~To view your current balance and more open the app Sim manager.', 122),
(63, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 51 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 117),
(64, 'JL-JIOPAY', '2023-09-10', 'Your call last for 0 minutes and 6 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 103),
(65, 'JK-MYJIO', '2023-09-10', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 95),
(66, 'JK-MYJIO', '2023-09-10', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 125),
(67, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 8 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(68, 'XA-ARTEL', '2023-09-10', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 107),
(69, 'JL-ARTEL', '2023-09-10', 'Your call last for 0 minutes and 24 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 122),
(70, 'JK-MYJIO', '2023-09-11', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 128),
(72, 'JK-MYJIO', '2023-09-11', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 78),
(73, 'XA-ARTEL', '2023-09-11', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 131),
(74, 'XA-ARTEL', '2023-09-11', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 134),
(76, 'XA-ARTEL', '2023-09-11', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 132),
(77, 'JK-MYJIO', '2023-09-11', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 132),
(78, 'XA-ARTEL', '2023-09-11', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 133),
(79, 'JK-MYJIO', '2023-09-11', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 126),
(80, 'XA-ARTEL', '2023-09-12', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 127),
(81, 'JK-MYJIO', '2023-09-12', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 93),
(82, 'JL-ARTEL', '2023-09-12', 'Your call last for 0 minutes and 5 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 127),
(83, 'JL-ARTEL', '2023-09-12', 'Your call last for 0 minutes and 18 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 127),
(86, 'XA-ARTEL', '2023-09-12', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 97),
(87, 'JL-JIOPAY', '2023-09-12', 'Your call last for 1 minutes and 35 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85),
(88, 'XA-ARTEL', '2023-09-13', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 138),
(89, 'JK-MYJIO', '2023-09-14', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 142),
(90, 'XA-ARTEL', '2023-09-14', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 143),
(91, 'MA-IDEA', '2023-09-14', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 123),
(92, 'JK-MYJIO', '2023-09-14', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 147),
(93, 'JL-JIOPAY', '2023-09-14', 'Your call last for 0 minutes and 7 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 147),
(94, 'JK-MYJIO', '2023-09-15', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 137),
(95, 'MA-IDEA', '2023-09-15', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 150),
(96, 'AX-GPAY', '2023-09-16', 'GPay Pin Recovery system. Your 4 digit reset pin: 6113. Dont share this pin with anyone.', 107),
(97, 'AX-GPAY', '2023-09-16', 'GPay Pin Recovery system. Your 4 digit reset pin: 6744. Dont share this pin with anyone.', 107),
(98, 'AX-GPAY', '2023-09-16', 'GPay Pin Recovery system. Your 4 digit reset pin: 9227. Dont share this pin with anyone.', 107),
(99, 'JL-ARTEL', '2023-09-16', 'Your call last for 0 minutes and 21 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 116),
(101, 'JK-MYJIO', '2023-09-17', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 139),
(102, 'AX-GPAY', '2023-09-17', 'GPay Pin Recovery system. Your 4 digit reset pin: 1614. Dont share this pin with anyone.', 127),
(103, 'XA-ARTEL', '2023-09-18', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 156),
(104, 'JL-ARTEL', '2023-09-18', 'Your call last for 0 minutes and 7 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 156),
(105, 'AX-GPAY', '2023-09-18', 'GPay Pin Recovery system. Your 4 digit reset pin: 6938. Dont share this pin with anyone.', 156),
(106, 'AX-GPAY', '2023-09-18', 'GPay Pin Recovery system. Your 4 digit reset pin: 2179. Dont share this pin with anyone.', 156),
(107, 'AX-GPAY', '2023-09-18', 'GPay Pin Recovery system. Your 4 digit reset pin: 4901. Dont share this pin with anyone.', 1),
(108, 'JK-MYJIO', '2023-09-19', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 157),
(110, 'JK-MYJIO', '2023-09-22', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 160),
(111, 'JK-MYJIO', '2023-09-25', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 167),
(112, 'JL-JIOPAY', '2023-09-25', 'Your call last for 0 minutes and 21 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 146),
(113, 'JL-JIOPAY', '2023-09-25', 'Your call last for 0 minutes and 30 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 146),
(114, 'JL-JIOPAY', '2023-09-25', 'Your call last for 0 minutes and 51 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85),
(115, 'JK-MYJIO', '2023-09-25', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 169),
(117, 'JL-JIOPAY', '2023-09-26', 'Your call last for 0 minutes and 9 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 146),
(118, 'JL-JIOPAY', '2023-09-26', 'Your call last for 0 minutes and 10 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 146),
(119, 'JL-JIOPAY', '2023-09-27', 'Your call last for 0 minutes and 49 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 167),
(120, 'JL-IDEA', '2023-09-27', 'Your call last for 0 minutes and 45 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 101),
(121, 'MA-IDEA', '2023-09-27', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 170),
(122, 'JK-MYJIO', '2023-09-27', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 166),
(123, 'JL-JIOPAY', '2023-09-27', 'Your call last for 1 minutes and 11 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 167),
(124, 'JL-JIOPAY', '2023-09-27', 'Your call last for 0 minutes and 18 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 166),
(125, 'MA-IDEA', '2023-09-27', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 173),
(127, 'JK-MYJIO', '2023-09-28', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 174),
(128, 'JL-JIOPAY', '2023-09-29', 'Your call last for 0 minutes and 5 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 147),
(129, 'JL-JIOPAY', '2023-09-29', 'Your call last for 1 minutes and 36 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85),
(130, 'JK-MYJIO', '2023-09-30', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 175),
(131, 'XA-ARTEL', '2023-10-01', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 180),
(132, 'JL-ARTEL', '2023-10-01', 'Your call last for 0 minutes and 25 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 180),
(133, 'JL-ARTEL', '2023-10-01', 'Your call last for 0 minutes and 12 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 180),
(134, 'XA-ARTEL', '2023-10-01', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 181),
(135, 'JK-MYJIO', '2023-10-01', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 164),
(136, 'MA-IDEA', '2023-10-01', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 165),
(137, 'JL-JIOPAY', '2023-10-02', 'Your call last for 3 minutes and 43 seconds. Call Rate: 1$/m You have charged $3~n~To view your current balance and more open the app Sim manager.', 85),
(138, 'XA-ARTEL', '2023-10-03', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 184),
(139, 'JL-JIOPAY', '2023-10-03', 'Your call last for 0 minutes and 3 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 164),
(140, 'JL-JIOPAY', '2023-10-03', 'Your call last for 0 minutes and 13 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 164),
(141, 'JL-IDEA', '2023-10-03', 'Your call last for 0 minutes and 10 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 165),
(142, 'JL-JIOPAY', '2023-10-03', 'Your call last for 0 minutes and 14 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85),
(143, 'JL-JIOPAY', '2023-10-04', 'Your call last for 1 minutes and 21 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 164),
(144, 'JL-JIOPAY', '2023-10-04', 'Your call last for 1 minutes and 17 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85),
(145, 'AX-GPAY', '2023-10-04', 'GPay Pin Recovery system. Your 4 digit reset pin: 3420. Dont share this pin with anyone.', 87),
(146, 'JL-IDEA', '2023-10-05', 'Your call last for 0 minutes and 25 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 101),
(148, 'XA-ARTEL', '2023-10-05', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 185),
(149, 'XA-ARTEL', '2023-10-05', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 185),
(150, 'JL-JIOPAY', '2023-10-05', 'Your call last for 0 minutes and 59 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85),
(151, 'MA-IDEA', '2023-10-06', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 85),
(152, 'JK-MYJIO', '2023-10-06', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 85),
(153, 'JL-JIOPAY', '2023-10-06', 'Your call last for 1 minutes and 29 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85),
(154, 'JK-MYJIO', '2023-10-06', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 191),
(155, 'XA-ARTEL', '2023-10-06', 'Hello user, Thanks for registering your number to our telecom company(Artel). To acivate your sim please recharge with a valid plan.', 193),
(156, 'JK-MYJIO', '2023-10-07', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 194),
(157, 'JK-MYJIO', '2023-10-07', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 103),
(158, 'JK-MYJIO', '2023-10-07', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 196),
(159, 'JL-JIOPAY', '2023-10-08', 'Your call last for 0 minutes and 7 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 164),
(160, 'JL-JIOPAY', '2023-10-08', 'Your call last for 0 minutes and 15 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 164),
(162, 'JK-MYJIO', '2023-10-08', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 201),
(163, 'JK-MYJIO', '2023-10-08', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 199),
(164, 'JL-ARTEL', '2023-10-08', 'Your call last for 0 minutes and 52 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 193),
(165, 'JK-MYJIO', '2023-10-10', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 204),
(167, 'JK-MYJIO', '2023-10-10', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 206),
(168, 'JL-JIOPAY', '2023-10-10', 'Your call last for 1 minutes and 1 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85),
(169, 'JL-ARTEL', '2023-10-10', 'Your call last for 0 minutes and 43 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 2),
(170, 'JL-IDEA', '2023-10-11', 'Your call last for 0 minutes and 13 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 165),
(171, 'JL-IDEA', '2023-10-11', 'Your call last for 0 minutes and 4 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 165),
(172, 'JL-IDEA', '2023-10-11', 'Your call last for 0 minutes and 12 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 165),
(173, 'JL-ARTEL', '2023-10-11', 'Your call last for 0 minutes and 29 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 127),
(174, 'JL-ARTEL', '2023-10-11', 'Your call last for 0 minutes and 53 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 127),
(175, 'JL-JIOPAY', '2023-10-12', 'Your call last for 0 minutes and 4 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 203),
(176, 'JL-JIOPAY', '2023-10-12', 'Your call last for 1 minutes and 54 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85),
(177, 'JL-ARTEL', '2023-10-12', 'Your call last for 0 minutes and 55 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 127),
(178, 'JL-ARTEL', '2023-10-12', 'Your call last for 0 minutes and 17 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 127),
(179, 'JL-JIOPAY', '2023-10-14', 'Your call last for 0 minutes and 17 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 203),
(180, 'JL-JIOPAY', '2023-10-14', 'Your call last for 0 minutes and 11 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 203),
(181, 'JL-JIOPAY', '2023-10-15', 'Your call last for 0 minutes and 9 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 199),
(182, 'JL-ARTEL', '2023-10-15', 'Your call last for 0 minutes and 14 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 127),
(183, 'JL-JIOPAY', '2023-10-19', 'Your call last for 3 minutes and 1 seconds. Call Rate: 1$/m You have charged $3~n~To view your current balance and more open the app Sim manager.', 85),
(184, 'MA-IDEA', '2023-10-23', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 198);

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
(21, 2616, 9, 0, 74.7589, 1340.51, 1089.8, -1.6999, -0.2, 89.2208),
(29, 19074, 0, 0, 1557.72, -2541.43, 15.1268, -0.1999, 0, -0.2108),
(34, 18857, 0, 0, 1618.75, -2563.57, 15.1868, 0, 0, 14.0139);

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
(3, 85, 'John Christopher', 'Driving License For Sale ( Price - 25000 )', 'Driving License', 25000, 0, '2023-09-08'),
(4, 103, 'Appu Kuttan', 'THIS IS AN OBJECT USED TO CHORI AND FREE KILLING ', 'THIS PRODUCT NAMED SUNIMON HE IS A GUN EXPERT AND GREATEST CHORIPIDIKAL OF ALL TIME IF YOU WANT COME CONTACT ME ', 1000, 0, '2023-09-09'),
(9, 85, 'John Christopher', 'Flash Full moded for sale ds price', 'Full moded Flash For sale For Dealership price', 1800000, 0, '2023-10-09'),
(11, 85, 'John Christopher', 'Payashi Raja Yude kathi for Sale', 'Payashi Raja Yude kathi for Sale', 25000, 0, '2023-10-10'),
(12, 85, 'John Christopher', 'Mudhu Martanda Varma Vaal For Sale', 'Mudhu Martanda Varma Vaal For Sale', 20000, 0, '2023-10-10'),
(13, 97, 'Raju Annan', 'House sale', 'House for sale', 100000, 0, '2023-10-11'),
(14, 97, 'Raju Annan', 'House for sale', 'House for sale', 10000, 0, '2023-10-11'),
(15, 97, 'Raju Annan', 'House for sale', 'House for sale', 100000, 0, '2023-10-12'),
(16, 97, 'Raju Annan', 'House for sale', 'House for sale ', 100000, 0, '2023-10-13');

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
(1, 2, -1439484929, 16711935, 1, 255, 258640383, -1439484929, -65281, 1, 1, 1, 1, 0, 1, 3, 1, 225522, 1, 0, 28, 319, 6885, 79, 50, 1703789809, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(2, 77, 591330047, -1974616577, 1, 255, -1633375233, 1783656447, -1, 1, 1, 1, 1, 1, 1, 2, 1, 863429, 1, 62000, 16, 379, 5328, 76, 50, 1701361980, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 76, 2147472639, -140024833, 10, -1439484929, -1633375233, 8421631, -65281, 2, 1, 1, 0, 0, 0, 3, 0, 0, 1, 0, 28, 319, 6577, 80, 50, 1701362289, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 1, 591330047, -328552705, 2, 591330047, 16711935, -1439484929, -855638017, 2, 1, 1, 1, 1, 0, 1, 1, 225522, 1, 361, 4, 279, 6938, 80, 50, 1705324643, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 78, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 7000, 80, 50, 1701703065, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6, 79, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 7000, 80, 50, 1701366864, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 82, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 4, 1, 0, 0, 1, 3, 0, 0, 0, 0, 27, 249, 4940, 100, 60, 1697782324, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 83, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 3, 0, 0, 0, 0, 28, 319, 6743, 80, 50, 1701404895, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(9, 81, -1, 119, 1, 591330047, 16711935, 1296911871, -1347440641, 1, 1, 1, 1, 1, 1, 1, 1, 567400, 0, 0, 4, 279, 6531, 80, 50, 1701404581, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, 85, -1, 119, 1, -1439484929, -1633375233, 1296911871, -1347440641, 2, 3, 1, 1, 0, 0, 1, 1, 225500, 1, 100000, 16, 379, 4877, 75, 62, 1701409895, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(11, 80, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, 87, -1, 119, 1, 255, 1090519039, 1296911871, -1347440641, 1, 1, 1, 1, 0, 1, 1, 1, 964559, 1, 0, 4, 279, 6251, 80, 50, 1701410510, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(13, 88, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6835, 80, 50, 1701411614, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 90, -1, 119, 1, 591330047, -1, 1296911871, -1347440641, 2, 1, 1, 1, 1, 1, 1, 1, 197169, 0, 0, 0, 149, 2433, 80, 50, 1696577677, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, 92, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(16, 93, -1, 119, 1, 591330047, 1090519039, 1296911871, -1347440641, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 0, 4, 279, 0, 0, 0, 1701781309, 1, 1, 1, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(17, 91, -1, 119, 1, -1439484929, 16711935, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 3, 0, 0, 0, 0, 28, 319, 6553, 80, 50, 1701432723, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(18, 94, 2147472639, -328552705, 1, -1439484929, -140024833, -1439484929, -1, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 4, 279, 6572, 80, 50, 1701437483, 1, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(19, 97, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 3, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(20, 96, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6989, 80, 50, 1701499169, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(21, 99, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 2, 0, 0, 0, 0, 16, 379, 6387, 80, 50, 1701514699, 1, 1, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(22, 101, 2147472639, -1523963137, 1, 255, -140024833, -1439484929, -1, 1, 1, 1, 1, 1, 1, 2, 1, 333666, 1, 16000, 16, 379, 6776, 100, 0, 1701508143, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(23, 103, -1, 119, 1, 255, -140024833, 1296911871, -65281, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(24, 104, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 3, 0, 0, 0, 0, 28, 319, 7000, 80, 50, 1701509425, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(25, 106, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 3, 1, 999777, 0, 0, 28, 319, 6490, 80, 50, 1701526902, 1, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(26, 107, -1439484929, -140024833, 5, -1439484929, 258640383, -1439484929, -1077886209, 1, 4, 1, 0, 0, 1, 3, 1, 858113, 0, 0, 4, 279, 6576, 80, 50, 1701511973, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(27, 89, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(28, 109, -1, 119, 2, 255, -1, 1296911871, -1347440641, 2, 3, 1, 1, 1, 0, 1, 0, 0, 0, 0, 4, 279, 6649, 79, 45, 1701521218, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(29, 111, 591330047, -1523963137, 1, 591330047, -1633375233, 393549823, -65281, 2, 3, 1, 1, 1, 0, 3, 1, 463618, 0, 0, 28, 319, 13396, 179, 50, 1701525838, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(30, 112, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 3, 219, 4996, 99, 60, 1697899645, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(31, 114, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 3, 0, 0, 0, 0, 28, 319, 6626, 80, 50, 1701624359, 1, 1, 1, 0, 0, 1, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(32, 86, -1, 119, 6, 255, 16711935, 1296911871, -1347440641, 1, 3, 1, 0, 0, 1, 1, 0, 0, 0, 0, 4, 279, 6758, 80, 50, 1701708516, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(33, 115, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 149, 3000, 80, 50, 1696699103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(34, 117, -1, 119, 7, 255, -1, 1296911871, -1347440641, 2, 1, 1, 0, 0, 0, 3, 0, 0, 0, 0, 28, 319, 6247, 78, 50, 1701539410, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(35, 116, 852308735, -1523963137, 1, 255, 1090519039, 8421631, -1, 1, 1, 1, 1, 0, 0, 3, 1, 361236, 1, 0, 27, 249, 4236, 98, 60, 1697911485, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(36, 105, -1, 119, 2, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 149, 2350, 80, 50, 1696702435, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(37, 118, -1, 119, 10, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 4, 279, 13759, 80, 50, 1701545634, 1, 0, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(38, 110, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, -1, 0, -4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(39, 122, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 3, 1, 699996, 0, 0, 28, 319, 6806, 67, 50, 1701615555, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40, 123, -1, 119, 1, 255, -1, 1296911871, -1347440641, 2, 1, 1, 1, 0, 0, 2, 0, 0, 0, 0, 16, 379, 6560, 80, 27, 1701971235, 1, 1, 1, 0, 1, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(41, 95, -1, 119, 1, 591330047, -1633375233, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 1, 1, 777777, 0, 0, 4, 279, 6660, 80, 50, 1701628032, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(42, 125, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 155, 2669, 80, 50, 1696962452, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(43, 126, -1, 119, 3, 255, 1090519039, 1296911871, -1347440641, 1, 4, 1, 1, 1, 1, 1, 0, 0, 1, 1000, 4, 279, 6243, 80, 50, 1701722855, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 1, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(44, 127, 2147472639, -1974616577, 1, 255, -1633375233, -1439484929, -1077886209, 1, 1, 1, 1, 1, 0, 3, 1, 302007, 1, 69930, 28, 319, 4791, -5, 0, 1701781043, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(45, 128, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 149, 2649, 80, 50, 1696860633, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(46, 133, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 3, 0, 0, 0, 0, 25, 185, 2999, 80, 50, 1697043024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(47, 131, -1, 119, 7, 255, -1, 1296911871, -1347440641, 2, 1, 1, 0, 0, 0, 3, 0, 0, 0, 0, 28, 319, 6927, 80, 50, 1701708327, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(48, 134, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 1, 1, 3, 0, 0, 0, 0, 28, 319, 6909, 80, 50, 1701708491, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(49, 132, -1, 119, 1, 255, -1, 1296911871, -1347440641, 2, 3, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6987, 80, 50, 1701708524, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(50, 138, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 3, 0, 0, 0, 0, 25, 185, 3000, 80, 50, 1697220669, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(51, 142, 2147472639, -1974616577, 2, 591330047, 1090519039, 393549823, -855638017, 2, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6705, 80, 50, 1701955689, 1, 0, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(52, 143, -1, 119, 1, 255, -1, 1296911871, -1347440641, 2, 4, 0, 0, 0, 0, 3, 0, 0, 0, 0, 28, 319, 6999, 80, 50, 1701958594, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(53, 147, -1439484929, 16711935, 4, -1439484929, -1633375233, 1783656447, -65281, 2, 2, 1, 1, 1, 0, 1, 1, 184300, 1, 200, 4, 279, 5961, 78, 50, 1701972747, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(54, 137, -1, 119, 1, 255, 1090519039, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6769, 80, 50, 1702018991, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(55, 149, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(56, 150, 2147472639, 119, 1, -1439484929, 1090519039, 1296911871, -1347440641, 1, 2, 1, 1, 0, 0, 2, 0, 0, 0, 0, 16, 379, 6647, 80, 50, 1702043757, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(57, 146, -1, 119, 3, 255, -1633375233, 1296911871, -1, 1, 2, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 149, 2760, 80, 50, 1701586138, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(58, 139, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6821, 80, 50, 1702206560, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(59, 156, -1439484929, -328552705, 1, 591330047, 1090519039, -1439484929, -1, 1, 1, 1, 1, 0, 0, 3, 1, 225522, 1, 900, 24, 199, 2403, 79, 49, 1697476986, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(60, 157, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 3, 219, 4788, 100, 60, 1698750390, 1, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(61, 160, -1, 119, 1, 255, -1, 1296911871, -1347440641, 2, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 3, 219, 4997, 100, 60, 1699021947, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(62, 162, -1, 119, 1, -1439484929, 16711935, 2147472639, -855638017, 1, 4, 1, 1, 0, 1, 1, 0, 0, 1, 0, 4, 279, 6450, 80, 50, 1704032941, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(63, 168, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 2, 1, 1, 0, 0, 1, 1, 246618, 1, 0, 0, 149, -3, 0, 0, 1698133688, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(64, 167, 591330047, -328552705, 1, 591330047, 1090519039, -1439484929, -1, 2, 3, 1, 1, 1, 0, 1, 1, 143341, 1, 1830, 0, 149, 4658, 0, 0, 1698077135, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(65, 165, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 4, 1, 1, 0, 0, 2, 0, 0, 0, 0, 16, 379, 6984, -1, 0, 1703592116, 1, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(66, 169, -1, 119, 2, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6769, 80, 50, 1702918895, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(67, 166, -1, 119, 1, 255, -1, 1296911871, -1347440641, 2, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6998, 79, 50, 1703082417, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(68, 170, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 1, 1, 2, 1, 225500, 0, 0, 14, 299, 3756, 100, 60, 1698228920, 1, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(69, 164, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6932, 75, 50, 1703413519, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(70, 172, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(71, 173, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 15, 329, 5000, 100, 60, 1699459732, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(72, 174, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 149, 2660, 80, 50, 1698336256, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(73, 176, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 1, 1, 0, 0, 0, 0, 0, 149, 2981, 80, 50, 1701016071, 1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(74, 175, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 3, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 149, 3000, 80, 50, 1698505160, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(75, 179, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(76, 180, -1, 119, 1, 255, 258640383, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 3, 0, 0, 0, 0, 24, 199, 2661, 78, 50, 1698560178, 1, 1, 1, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(77, 181, 591330047, 16711935, 5, 255, 1090519039, 2147472639, -1347440641, 1, 1, 1, 1, 1, 0, 3, 0, 0, 0, 0, 28, 319, 6733, 80, 50, 1703413161, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(78, 182, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(79, 184, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 3, 1, 252525, 0, 0, 28, 319, 6706, 80, 50, 1703578221, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(80, 185, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 3, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(81, 178, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(82, 186, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(83, 187, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(84, 188, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(85, 193, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 1, 0, 3, 0, 0, 0, 0, 28, 319, 5403, 79, 50, 1703869244, 1, 1, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(86, 191, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 7000, 80, 50, 1703869141, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(87, 194, -1, 119, 2, 255, -1, 1296911871, -1347440641, 1, 3, 1, 0, 0, 0, 1, 1, 123456, 0, 0, 4, 279, 6740, 80, 50, 1703923945, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(88, 196, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6975, 80, 50, 1703952714, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(89, 197, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(90, 198, -1, 119, 1, 255, -1, 1296911871, -1347440641, 2, 1, 1, 0, 0, 0, 2, 0, 0, 0, 0, 16, 379, 6938, 80, 50, 1705326451, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(91, 201, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 1, 1, 1, 1, 0, 0, 0, 0, 4, 279, 6992, 80, 50, 1704032953, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(92, 199, -1, 119, 1, 255, -1, 1296911871, -1347440641, 2, 4, 1, 1, 0, 0, 1, 1, 807807, 0, 0, 1, 155, 7054, 79, 50, 1699370700, 1, 1, 1, 0, 1, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(93, 202, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(94, 200, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(95, 204, -1, 119, 1, -1439484929, 1090519039, 1296911871, -1347440641, 1, 1, 1, 1, 1, 0, 1, 1, 132525, 0, 0, 4, 279, 6139, 80, 49, 1704181214, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(96, 203, 591330047, 16711935, 10, -1439484929, 16711935, 1296911871, -65281, 1, 4, 1, 0, 1, 1, 1, 0, 0, 0, 0, 1, 155, 2461, 77, 50, 1699528889, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(97, 206, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6997, 80, 50, 1704213060, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(98, 207, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(99, 209, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(100, 210, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(101, 211, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(102, 217, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(1, 128560, 'Derry', 470371),
(2, 463618, 'jhon', 892244),
(3, 463618, 'RAJU BHAI', 909329),
(4, 463618, 'cruz annan', 2255),
(5, 3429, 'Cruz', 2255),
(6, 412140, 'irfan', 412140),
(8, 412140, 'thoma', 932757),
(9, 932757, 'pokiri annan', 412140),
(10, 892244, 'Cruz_Annan', 2255),
(11, 428605, 'cruzz', 2255),
(12, 773233, 'BOSS', 2255),
(13, 669751, 'vasu', 128560),
(14, 735481, 'simon josh', 5050),
(15, 467120, 'atm nunber ', 10995),
(16, 5050, 'me', 2255),
(17, 5050, 'cruz', 5050),
(18, 948032, 'david', 467120),
(19, 673551, 'Hey ', 1066628706),
(20, 494622, 'lazer', 673551),
(21, 492928, 'dude drugs', 762979),
(22, 973957, 'Dagoja_Joel', 437687),
(23, 437687, 'aibel', 973957),
(24, 660751, 'devil bro', 762979),
(25, 5050, 'dfj', 3537);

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
(20, 1223.23, -1299.49, 12.987, 263.726, 1234.93, -1299.23, 12.987, 274.162),
(21, 2044.5, 1882.8, 11.928, 94.958, 2054.72, 1878.05, 11.687, 143.631),
(22, 1631.59, -1789.52, 13.513, 57.301, 1634.59, -1798.39, 13.518, 180.732),
(25, 1482.47, -2449.01, 13.555, 273.292, 266.279, -2448.88, 13.555, 93.661),
(26, 1579.74, 1204.4, 10.813, 168.496, 277.145, 1185.88, 10.813, 171.06);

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
(1, 1992, 8, 69381608, 11, '2023-11-15', '', 14, 372, 453, 906, 0, '', '', 2, 1, 1556, 2010, 54, 2700, 1000, 170, 120, 1000, 130, 500, 1200, 950, '871396764505235476', '885535720054337556', '871395786032816128', '871395748703522846', '878823713309589504', '871395149815611412', '1093037567999492106', '908350210969829376', '908409050012713001', '910615390944624680', '912008027807301633', '912010114679054407', '1093037677747650622', '974224468538949683', '1093037288784670720', '772386831433859112', '1093037579504472114', '1093037285911576587');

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
(12, 20, 100, 1718.69, 1429.18, 9.4406, 187.904),
(16, 30, 80, 389.76, -1481.39, 30.5111, 307.591),
(17, 30, 80, 408.866, -1709.73, 7.8274, 259.775),
(18, 30, 80, 1044.92, -2058.12, 11.9483, 170.604),
(19, 30, 100, 1614.2, -1786.19, 26.8971, 6.0329),
(20, 30, 100, 1686.76, -810.249, 56.6176, 353.143),
(21, 30, 100, 1099.34, -941.381, 41.6926, 275.547),
(22, 30, 100, 513.854, -1283.08, 14.8888, 131.9),
(23, 30, 80, 989.695, -1566.9, 12.417, 270.983),
(24, 30, 90, 1304.91, -1631.29, 13.8084, 179.886),
(25, 30, 50, 1458.89, -1039.7, 22.628, 98.1195),
(26, 40, 50, 1211.57, -1294.9, 12.3454, 177.414),
(27, 40, 90, 1002.97, -1314.58, 12.3466, 271.181),
(28, 30, 90, 778.576, -1775.97, 11.9872, 262.299),
(30, 20, 100, -95.08, -1422.21, 11.6829, 318.185);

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
(2, 892244, 665274, 'John_Christopher', '2023-10-07 21:25:54', 'bro nte kayill vip undo');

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
(3, 'NARACHI', 'No-one', -1, 10, 0, 2775.96, 832.392, 2896.09, 1023.92, 10.899),
(1, 'DHARAVI', 'No-one', -1, 0, 0, 1138.07, 132.281, 1446.2, 440.915, 34.43);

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
(20, 0, 127, 'NCRPBOSS'),
(23, 0, 85, 'Ncrpv6'),
(24, 0, 167, 'KAVSY '),
(25, 97203, 1, NULL),
(26, 28536, 180, NULL),
(27, 20159, 180, NULL),
(28, 70445, 180, NULL),
(29, 45701, 180, NULL),
(30, 74358, 101, NULL),
(31, 79732, 2, NULL),
(32, 80477, 101, NULL),
(33, 30301, 101, NULL);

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
  `Gun13` int(13) DEFAULT 0,
  `pbpoint` int(10) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`, `pbpoint`) VALUES
(1, 'Simon_Josh', '8A8BE425D6C12BBEE490B5FF401BAE3AC3C67770B846A8E2600DDD83ED27FCD8167EF820621BC80B3663A4D7828EDB90783BBAF45688161F644F18539C019354', '2023-01-11 22:44:03', '2023-10-29 16:01:04', '111.92.46.145', 0, 1, 21, 123, 0, 0, 0, 1206.79, -923.869, 46.542, 1200.01, -928.271, 42.59, 186.228, 0, 0, 8950, 508795, 0, 7, 34, 30, 56, 9, 'RJRYT', 0, 100, 0, 0, 0, 0, 0, 53.5, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 1, 'None', 0, '5050', '5050', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 15, 0, 0, 17, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 4, 0, -1, 0, 'Nobody', 0, 0, 0, 3, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'NCRP AntiCheat', 'Quitting During Arrest', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 91, 25, 89, 125, 0, 0, 0, 24, 0, 'Dev ', '-14483712', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1699106345, 1, 0, 'rjryt', 7873, 770988400047947796, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 52749, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0),
(2, 'Cruz_Annan', '1711B54A5F699ADC954CDBF160078160329D69E2BFBDB18B994DC563063A8871133F49D7F9FC757CA5F199755FDA8FA6D6D6403B054B403B9AA8589E03AB021C', '2023-01-12 01:15:44', '2023-11-12 16:50:30', '103.155.222.2', 0, 1, 13, 17, 0, 0, 0, 909.201, 376.707, 21.52, 909.433, 374.724, 20.234, 52.875, 0, 0, 9250, 2130793, 0, 7, 26, 7, 74, 9, 'Cruz', 0, 95.38, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 1, 'None', 0, '2255', '2255', 14, -1, 3, 0, 3, 0, 0, 0, 0, 0, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 1725640472, 1697480504, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Server', 'Failing to change their name', 1, 187, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 88, 139, 84, 99, 0, 0, 0, 18, 0, 'none', '16119040', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697132359, 1, 0, '!         BO$$', 2548, 610513919601279005, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 59997, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 35, 0, 0, 0, 0, 0, 40),
(76, 'Ml_Mathen', '7FA5F7D2237671FC46AB979F5559C3CDD5527A539902C5DF464EAF6FD4CAA3602F8E0029CC37347DDD4AE42CBF74F075FE94A1ABAF9ECD44C348C3F15ADC6D3D', '2023-09-07 16:22:52', '2023-09-11 16:53:15', '27.63.233.242', 0, 1, 21, 299, 0, 0, 0, 432.115, -1561.65, 28.869, 439.167, -1551.49, 27.531, 169.169, 0, 0, 13000, 7000, 0, 1, 0, 64, 0, 0, 'None', 7, 98, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '727430', '9609', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694709078, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 79, 27, 73, 87, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '_mathen', 0, 927115580278964226, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(77, 'Mr_Dinkan', 'F3BE5A0AEE3C393EB92A787366CE0824FC84C7F214384DF9ABEB8048B2654CDC701AE08013644ADC1C3B456063D7A4D1133757F44739F840ACE36C5B72C4EC2E', '2023-09-07 16:23:42', '2023-10-15 22:04:34', '103.175.136.191', 0, 1, 18, 286, 0, 0, 0, 1267.88, -783.806, 1093.5, 1267.17, -786.318, 1091.91, 155.788, 5, 4000389, 13000, 1596156, 0, 2, 37, 17, 37, 9, 'DinKan', 7, 0.67, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '3429', '6818', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 9, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 'Raju_Bhai', 'DM', 1, 189, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 74, 124, 66, 124, 0, 0, 0, 0, 0, 'Mapper', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'a.gfx', 0, 706362611113000982, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(78, 'Sunny_Kuttan', '899B76161701A4111B36CBADD0D168E896F1E97D22B4F470331293B9D9BCE5FD6A338B64BFD640B8D78EF3A465047886527E1C250D587CA7693F46D27AE8721A', '2023-09-07 17:41:31', '2023-09-11 15:13:48', '103.177.252.181', 0, 1, 26, 299, 0, 0, 0, 1133.18, -1370.11, 14.523, 1132.84, -1372.35, 13.984, 152.879, 0, 3000106, 13000, 2000, 0, 1, 0, 13, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '928453', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694713745, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 96, 116, 94, 16, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'madboygamingerror', 0, 844866804026966027, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(79, 'Lsd_Saleo', '3FF7FC960E19130350DE76D9675C27FBB65BB013525767C2642E8D271E50A63FB98FE7DD06AA57AFCBEC16D1BA0FD8AF09B0915796AF0108F5CDB3FE17579B3B', '2023-09-07 17:44:47', '2023-09-07 17:44:47', '150.129.101.242', 0, 1, 18, 299, 0, 0, 0, 1004.21, -935.764, 43.073, 1003.2, -932.974, 42.18, 20.346, 0, 0, 13000, 2000, 0, 1, 0, 11, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '224531', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694713728, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 121, 96, 111, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'imsaleo', 0, 795321868092964874, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(80, 'Kotta_Damu', 'D11427D0D2DF484970320219C02DBBFD958B9B66A7F1253B3CA5110009DEBFBD374C5BFF4628639272BE54B770E345DD4125E55454CE87770C2A3B5E73665E7A', '2023-09-08 04:03:21', '2023-09-08 07:58:49', '152.58.218.242', 0, 1, 23, 299, 0, 0, 0, 2086.43, 1173.32, 11.927, 2086.68, 1169.41, 10.82, 183.295, 0, 0, 13000, 2000, 0, 1, 0, 7, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694759742, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 25, 98, 105, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'war124', 0, 869862681815969822, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(81, 'Asg_Jokey', '5901295918003405BB3CDE78A4EAA23FC93BC3C56DFC92387105CFF4B6334A0D037CDEF20C68A8D709D314635BB02F5CEF229AF94799260650131AF102BB200D', '2023-09-08 04:13:26', '2023-09-08 06:53:58', '157.44.184.124', 0, 1, 20, 299, 0, 0, 0, -1609.14, 1223.01, 7.948, -1607.68, 1219.88, 7.039, 201.988, 0, 0, 13000, 7005, 0, 1, 1, 10, 1, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '543038', '6193', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694751627, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 145, 29, 15, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tva_jocky', 0, 1116430754608599071, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(82, 'Tony_Kuttan', 'F8C4DCCF59FAE4A5027238E45F9B9EAD4B4303CDDF29189E0ACB6065F3D3989E381B3AA4FDDD1D157ED58883CDBA9C9B870A22C21723C5DE211DD3FDEC161546', '2023-09-08 04:15:07', '2023-09-08 06:06:19', '223.227.62.142', 0, 1, 21, 299, 0, 0, 0, -6.038, 1567.02, 13.581, -9.212, 1565.66, 12.75, 144.804, 0, 0, 13000, 1885, 553, 1, 0, 32, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '611717', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694758256, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42, 165, 89, 95, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'mrnobodyzzz', 0, 627515468894306305, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(83, 'Asg_Loki', '7554E79E3A4E82D4398D61FEA9457A3DD19F6146212B422D7A273770EE24ADE10FA2C96D6692FC649AB956037BCC638C7982BCC86E0658F0515C7BE5BA719008', '2023-09-08 04:15:54', '2023-09-11 16:47:37', '27.63.206.112', 0, 1, 22, 299, 0, 0, 0, 1135.37, -1370.4, 15.151, 1131.47, -1370.77, 13.984, 100.401, 0, 0, 13000, 7000, 0, 1, 0, 30, 0, 0, 'None', 0, 90, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '561018', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694751688, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 90, 132, 86, 12, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'parunth_vasu3333', 0, 1100134215137366080, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(84, 'Noah_John', 'DE36934359C5F8AF5D5DB0D7C0EE9F62E695F4D9C54E694A9D0596F7443949B54FD26FF83374DE9DD4537DA383095F1A1C895C52BD927082AE1EEC4AF875B689', '2023-09-08 04:30:21', '2023-09-08 04:30:21', '152.58.218.203', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(85, 'John_Christopher', '38BFD68E6539896217014A8DA166EC0D387B4DB8A8B91DFA121ABD5318AA56769C6F704F2F8DDBC8B60444D724F3B791FD78E1A4F99DCD3E555FC9EB0D989E02', '2023-09-08 04:48:42', '2023-11-01 11:43:03', '42.111.240.217', 0, 1, 23, 268, 0, 0, 0, 1647.5, -1818.63, 14.967, 1642.07, -1819.57, 13.525, 92.69, 0, 0, 7750, 26830931, 0, 8, 29, 5, 141, 7, 'DRAGON', 7, 95.05, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 'None', 0, '892244', '2873', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 20, 0, 0, 5, 926, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 2, 5, 1, 0, 1, 0, 1, 12, 24, 1671.53, -1903.85, 21.883, 96.052, 0, 3, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Server', 'Logging to avoid arrest', 1, 81, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 81, 80, 75, 57, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697132704, 1, 0, 'DRAGON GAMING', 1072, 732916886668312578, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 32739, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 35),
(86, 'Asg_Noah', 'DE36934359C5F8AF5D5DB0D7C0EE9F62E695F4D9C54E694A9D0596F7443949B54FD26FF83374DE9DD4537DA383095F1A1C895C52BD927082AE1EEC4AF875B689', '2023-09-08 04:50:27', '2023-09-11 16:40:06', '152.58.218.233', 0, 1, 99, 132, 0, 0, 0, 1122.59, -1388.56, 14.542, 1123.98, -1389.53, 13.675, 235.533, 0, 0, 13000, 2000, 0, 1, 0, 35, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '565008', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694884495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 88, 81, 84, 41, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a_l_p_h_o_n_s_e', 0, 951417406310457364, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(87, 'Devil_Dude', '9DDC04D8E26925584AA005ED40A73728F9B78CB4D3A834025056796058D8E450A2591F46789C2E52125DBD965A470A48BFF5A8D514355E5881C8100B2C0EDC64', '2023-09-08 05:48:24', '2023-10-15 07:36:20', '42.105.229.22', 0, 1, 99, 249, 0, 0, 0, 1293.73, -1266.47, 15.409, 1294.78, -1268.63, 13.594, 205.685, 0, 4000384, 12700, 79299, 24922, 2, 11, 9, 15, 9, 'Ncrp_God', 0, 98.189, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '762979', '5378', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 12, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 'Devil_Dude', 'DM', 1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 86, 9, 82, 62, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'sjn7455', 0, 942432210500345906, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(88, 'Henry_Fok', '0D1854DA8492764B8FD54CAA6DDF05B27B4C9369E4D9A831CE26FA559010E6CEEDE75A193D9E929AA585E545BB4CE8D7C9486693768AE8F93E1913AD10FC2061', '2023-09-08 06:13:37', '2023-10-08 23:24:30', '103.161.55.120', 0, 1, 22, 300, 0, 0, 0, 1530.78, -1642.14, 14.459, 1528.15, -1644.38, 13.383, 119.943, 0, 0, 12700, 21312, 0, 2, 1, 54, 5, 7, 'HeNrY', 0, 100, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '681521', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, 200, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 29, 141, 52, 101, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, '.therealhenry', 0, 1072833977666261083, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(89, 'Tony_Joseph', 'CCF80904D3D453E22F7E544696DCAEDE828169CB209BA6AD9A48912AD79E069F356B806347413DA89EF04796DD551B649DC0F9EF89ECCBA3F3464BFAF7731C04', '2023-09-08 06:32:40', '2023-10-02 18:47:49', '42.106.181.196', 0, 1, 25, 299, 0, 0, 0, 1456.31, -1708.87, 14.582, 1456.19, -1712.27, 13.355, 176.502, 0, 0, 13000, 2000, 0, 1, 0, 6, 0, 0, 'None', 0, 95, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 21, 98, 101, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tonyjosephop', 0, 1072578530757574716, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(90, 'Chucha_XXX', '13E0E0508F0E60F2DA967776113D19B26F00E3D66717D53BBA910767F5DC7284309EBFD7F2DD945DF568AE866B0D6E384ADC0AA77288F69B51DA32D5656725CD', '2023-09-08 07:27:37', '2023-09-29 21:36:53', '111.92.124.120', 0, 1, 29, 299, 0, 0, 0, 1140.69, -1406.29, 14.429, 1142.69, -1403.44, 13.514, 324.925, 0, 0, 13000, 5000, 0, 1, 0, 45, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '438386', '6729', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 29, 169, 28, 79, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'abin007', 0, 849686036627456110, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(91, 'Chekuthan_Lazar', 'EC7A79AC90B926A040DEB5E3601C9BF4EA7FF2EB421AE2B683F1EAE4C2E822D500B9559E4E18833546BCAEC3937F3689C545A4ADC46AE5759BE4714C07E9B258', '2023-09-08 08:07:17', '2023-11-04 20:11:45', '49.15.138.224', 0, 1, 22, 299, 0, 0, 0, 1219.62, -1305.04, 13.531, 1222.55, -1304.67, 12.987, 277.053, 0, 0, 13000, 102101, 0, 1, 2, 67, 2, 0, 'None', 0, 98.715, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '922751', '4223', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 18, 27, 108, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'devil.j', 0, 833296381547511811, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(92, 'Luttappi_Gm', 'DA70AE68DF16B160D69DFCF24C48D28AAC2F848E2541BDCACD240EF107F0E1FF38EE8D35EFADA9D8C4220D3F01E1A454DF217FEDE43912D1ED6D767272BA8651', '2023-09-08 11:29:28', '2023-09-08 11:45:47', '49.15.91.151', 0, 1, 18, 299, 0, 0, 0, 1179.17, -1323.39, 14.941, 1182.06, -1322.24, 13.576, 276.476, 0, 0, 13000, 2000, 0, 1, 0, 12, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694777831, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 126, 96, 116, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'luttappi_', 0, 1113451991201501255, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(93, 'Noxi_Op', '5722791BB5A29ADA0DBF63A40D1AF0F170520790F7361C0161A52CAC229B37D3C82457510B63E25F26781494872F08735437EDC40855004918FD060D1304CCE7', '2023-09-08 11:35:31', '2023-10-09 17:38:02', '152.58.201.75', 0, 1, 16, 282, 0, 0, 0, 1193.84, -1361.73, 15.625, 1195.08, -1360.03, 13.373, 317.779, 0, 0, 12700, 60249, 0, 2, 3, 18, 7, 0, 'None', 7, 89.51, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '770473', '0', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 1, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 8, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, 299, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 127, 59, 67, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, '!       NOXI', 3290, 936962350588764200, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(94, 'Fafa_Zxz', 'A066DAF3828DB1069BCCD122F3E31FCBB11991985D3C011F67544F3C027034BA018D4D2750A081D80CA351C59823527E0DA3B11A292FFE9AA2AB07B7A2EF2871', '2023-09-08 12:04:09', '2023-09-09 12:02:58', '157.46.188.182', 0, 1, 25, 299, 0, 0, 0, 263.48, 1386.73, 25.345, 259.892, 1382.27, 11.633, 14.048, 0, 0, 13000, 2000, 0, 1, 0, 49, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '751369', '0', 14, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694784474, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 84, 165, 78, 25, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'op_fafa_', 0, 1013864805431513148, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(95, 'Dark_Devil', '63EF7D6E1B22A4C7EB4E044F51809566574338FF1AEFA50F10D76C0D59A217A2C9A6F62BED53D88E4B174FF41342FF275774BBFCEA518148D9A40B5D74981C1C', '2023-09-08 12:24:47', '2023-09-10 19:14:58', '42.111.241.31', 0, 1, 22, 264, 0, 0, 0, -209.901, -2294.33, 29.89, -209.54, -2295.62, 28.765, 169.097, 0, 0, 13000, 7350, 0, 1, 1, 31, 1, 9, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '1', '5738', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 131, 99, 1, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'lk7616', 0, 639076285494329345, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(96, 'Marshell_Menny', 'A15751D7119F13817C65F99B5E3367090512F8F9D7BA259CA9F3DF57BEA3CFCFC450F94A819BE3E4DF6D117C66C6296C9E6D46DC8443D7AC1ABDD72A317D7BEE', '2023-09-08 12:50:32', '2023-11-05 14:54:15', '111.92.119.78', 0, 1, 99, 119, 0, 0, 0, 1241.2, -1375.07, 13.889, 1244.98, -1375.31, 12.987, 265.7, 0, 0, 13000, 7100, 0, 1, 1, 4, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '309066', '4725', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 90, 127, 86, 7, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tox_viper', 0, 894815210353852486, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(97, 'Raju_Annan', '1063C319D033699A0B014C0B731386D26D4AF63327596F4BBE6F7C29696E48D133A6BFA8FFA34B80F8CA126BF1EF2DA5636DA48DE65AA807E77765CC47C0FA9B', '2023-09-08 16:17:14', '2023-10-28 21:11:09', '223.227.55.174', 0, 1, 30, 283, 0, 0, 0, 998.724, -2230.14, 14.855, 1001.16, -2231.48, 13.094, 75.45, 0, 0, 12250, 5005333, 0, 3, 25, 52, 37, 9, 'JOKER', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '861285', '2725', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, 283, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 39, 120, 85, 40, 0, 0, 0, 0, 0, 'broker', '-16777216', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1700149816, 1, 0, 'joker7025', 0, 1149693510212124842, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 27),
(99, 'Derry_Annan', 'F4219454E0D4911EE19B58A1139409F47085F775760C833CDE153265E58655158F888D530D9FA4E176CEC1BC4155937F34BE21E7192186239193A55270DBE55A', '2023-09-09 06:33:48', '2023-10-17 19:58:10', '42.104.150.5', 0, 1, 20, 240, 0, 0, 0, 738.364, -1439.4, 14.875, 740.485, -1440.34, 13.539, 263.661, 0, 0, 12700, 487638, 0, 2, 6, 21, 10, 0, 'None', 0, 83.775, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '470371', '4207', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 145, 88, 22, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'derry2n8', 0, 1101505728683987014, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0),
(100, 'Youtube_Mack', '08DE521E9B83562AAE5C9817F44A14035B5D93B53A4B763D7534A76D2D5E157CED8A60722799FE30AC10A7C253344B724B6C778A46F1006D3AEA65836FCD62D4', '2023-09-09 06:34:17', '2023-09-09 06:34:17', '103.148.20.52', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(101, 'Mr_Parunth_Vasu', '1FFA6B3C8E2D4D9499106F6B8BC052092C2A014C8237979CCE3AB0A0A4125C5A7A0810260A7D95BC89CB859C0C5D3C9DB66C1891E08AE2680896C4D224CD619A', '2023-09-09 07:39:52', '2023-10-31 00:16:20', '42.108.127.39', 0, 1, 22, 240, 0, 0, 0, 2441.24, -2151.37, 14.395, 2443.22, -2154.2, 13.375, 269.751, 0, 0, 11650, 174159, 2806, 4, 25, 44, 49, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 1, 'None', 0, '6666', '7440', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 3, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1728223259, 1697520213, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 6, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Server', 'Failing to change their name', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 44, 151, 91, 1, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697457944, 1, 0, 'ceaglegaming', 0, 990873685558706186, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(102, 'Mr_Chandra_Boss', 'C321061CE043E0A549D1215096CEE78F50332A9422AA2C19E35EA3EAD1A622323D623DC32FE81EF1E45C2F6210D94FD485A91CEB73E3227E39282C83E6F3A1C3', '2023-09-09 08:00:39', '2023-09-09 08:00:39', '157.44.213.130', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(103, 'Appu_Kuttan', 'C5F5ADF620B4B6FA3B8C6F7920896A1B7EB9DF35D9968124726E3BD38B92FE0160090202DB55A7C00A1796D3473B66A563C3D2C4435E10C3FD670FE62D7727F6', '2023-09-09 08:33:51', '2023-10-31 00:09:02', '116.68.100.10', 0, 1, 20, 240, 0, 0, 0, 1133.62, -1417.95, 14.715, 1134.75, -1415.1, 13.623, 338.309, 0, 0, 12700, -24283, 0, 2, 6, 22, 10, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '220340', '11542', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 5, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 38, 93, 84, 53, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697737658, 1, 0, 'mrdudeyt', 0, 989892612955705364, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0),
(104, 'Sarak_Johny', '315E2B574AF8B4816147560F9223F2FB538BA41584155E3F10BCF9386594B146AB4436A7246D30F5F980E198A485E843D389F41CD182C69E0BF96D5D590061E5', '2023-09-09 09:00:44', '2023-10-17 20:59:56', '137.97.79.136', 0, 1, 17, 299, 0, 0, 0, 1238.81, -2007.31, 60.717, 1238.51, -2004.54, 59.918, 356.261, 0, 0, 13000, 2100, 0, 1, 1, 26, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 1, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '923336', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 116, 77, 16, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'sarak_10', 0, 1065685245615145081, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(105, 'Odiyan_Manikya', '11C08100097AB7A6366408116E2CB206FE171F9D357EDC484081375AC083839866FC516F0ED2AC592B4A9ADDE0C931055809F764902B7EA09A3EB52BAB33CB03', '2023-09-09 09:02:21', '2023-09-09 18:31:22', '111.92.22.24', 0, 1, 20, 299, 0, 0, 0, -223.206, 147.272, 4.537, -227.972, 150.277, 3.001, 268.575, 0, 0, 13000, 2000, 0, 1, 0, 34, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '385843', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694887492, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 88, 63, 84, 23, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '0diyan', 0, 816311949561430018, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(106, 'Suni_Mon', '32628554E123DC80B7BFCF8F0341D3D31876FF2C8331D47D89960F477F2A264DDF0CFF0746B2DE7A3B37FB8523AD73F2B6C3C19482ED443C1BE81546A54A51F3', '2023-09-09 09:11:25', '2023-10-17 20:42:54', '223.227.126.255', 0, 1, 20, 240, 0, 0, 0, 1179.63, -1396.47, 14.335, 1180.57, -1395.48, 13.239, 308.653, 0, 0, 11650, -4264, 0, 4, 5, 56, 29, 0, 'None', 0, 50.1, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '315858', '10905', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 77, 0, 2, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 4, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42, 52, 81, 122, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697464767, 1, 0, 'HIPPU_SULTHAN', 9917, 972861157184516136, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 384, 0, 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`, `pbpoint`) VALUES
(107, 'Chandra_Boss', 'C321061CE043E0A549D1215096CEE78F50332A9422AA2C19E35EA3EAD1A622323D623DC32FE81EF1E45C2F6210D94FD485A91CEB73E3227E39282C83E6F3A1C3', '2023-09-09 09:17:51', '2023-10-16 20:41:22', '157.46.180.98', 0, 1, 22, 240, 0, 0, 0, 709.992, -1402.98, 18.002, 714.608, -1408.62, 13.721, 76.272, 0, 0, 12700, 75, 0, 2, 7, 52, 11, 0, 'None', 0, 95.05, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 1, 'None', 0, '858113', '3078', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 5, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 88, 92, 84, 36, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697458071, 1, 0, 'vasco_god', 0, 1068023451530580018, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3068, 0, 478, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0),
(108, 'Blind_Max', 'B22E875C84312027A3B315268FFED862DCB63EEA90EE82BBCCA7D58E2D27CA7E0CE51985F40412088F81B3E1694AD9A639F499574CE53312195241FF68B1B247', '2023-09-09 12:00:24', '2023-09-09 12:00:24', '117.221.153.120', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(109, 'Jerry_Op', 'DE07B980A05F60A475CACEEA8C8D6676B85C81959812FCE0CF25C30457FD7289541B863A5F938F57D6C11D35326FC214CAD27DB3F1D00032AA30C1B731BF7F85', '2023-09-09 12:39:11', '2023-10-21 23:03:08', '152.58.201.103', 0, 1, 20, 292, 0, 0, 0, 1259.7, -1292.21, 14.964, 1262.08, -1290.7, 13.319, 295.225, 0, 0, 12700, 77379, 0, 2, 5, 7, 9, 0, 'None', 0, 98.68, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '428605', '9891', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 6, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 89, 46, 86, 96, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'jerry_tdr', 0, 782921371901755412, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 32717, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0),
(110, 'Micheal_Rayyapan', '2419F3EAD01B62ACB2322DAAE71BFFFDBB25969F67C55D144DE6B9DD0B746179EB030B5E10859D122555D8AA3AD9C160B0255664B77D9C1ECA27EBA5E2127F7F', '2023-09-09 13:41:26', '2023-10-16 19:56:47', '103.94.137.183', 0, 1, 22, 240, 0, 0, 0, 716.04, -1428.74, 14.342, 718.434, -1431.23, 13.523, 217.909, 0, 0, 13000, 2000, 0, 1, 0, 67, 0, 0, 'None', 0, 80.1, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 1, 'None', 0, '634384', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 4, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 93, 93, 21, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Micheal_Rayyapan', 4644, 690526365799284736, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0),
(111, 'Mr_Mack', '08DE521E9B83562AAE5C9817F44A14035B5D93B53A4B763D7534A76D2D5E157CED8A60722799FE30AC10A7C253344B724B6C778A46F1006D3AEA65836FCD62D4', '2023-09-09 13:50:19', '2023-10-23 15:54:13', '103.182.167.92', 0, 1, 21, 240, 0, 0, 0, 1245.79, -1309.09, 13.481, 1246.94, -1309.82, 13.391, 234.75, 0, 0, 12700, 268418, 36127, 2, 2, 152, 6, 0, 'None', 0, 53, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '463618', '10001', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 56, 84, 34, 32, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'gaming_with_mack', 0, 918721987411583006, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(112, 'Mr_Max', 'B22E875C84312027A3B315268FFED862DCB63EEA90EE82BBCCA7D58E2D27CA7E0CE51985F40412088F81B3E1694AD9A639F499574CE53312195241FF68B1B247', '2023-09-09 13:53:03', '2023-10-03 19:21:36', '117.201.129.4', 0, 1, 16, 299, 0, 0, 0, 1224.96, -1307.28, 12.584, 1225.5, -1304.38, 12.987, 5.036, 0, 0, 13000, 2000, 0, 1, 0, 27, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '695429', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 91, 48, 88, 18, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'kalipulla_vasu', 0, 1058754875187548180, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(113, 'Blind_Shelby', '7994A01ED8BB0793DD38FE7CD26BCF6BB6FDDAB3E49458829BDFFBB3043020CA35ECE491B7987BFB45256AD7DE1E6B0113E44D1652E278486555EC5E545F42E7', '2023-09-09 14:48:40', '2023-09-09 14:48:40', '42.106.189.16', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(114, 'Tommy_Shelby', '7994A01ED8BB0793DD38FE7CD26BCF6BB6FDDAB3E49458829BDFFBB3043020CA35ECE491B7987BFB45256AD7DE1E6B0113E44D1652E278486555EC5E545F42E7', '2023-09-09 16:03:31', '2023-10-07 22:12:02', '42.106.188.205', 0, 1, 22, 240, 0, 0, 0, 1144.73, -1384.73, 14.437, 1131.59, -1395.51, 13.454, 164.894, 0, 0, 13000, 2000, 0, 1, 0, 31, 0, 0, 'None', 0, 95, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '532759', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 90, 117, 87, 127, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tommy_shelbyyy', 0, 1071493962185060404, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(115, 'Edwin_Moses', '01FA26B43A326F2C05A7A1CA2BC627D49112C9925D1AFCDD4F3070FEB680C5809964E5A6296F839A5E630192AAF6047DB4F734D4B23FA54588621658627DFB26', '2023-09-09 17:05:04', '2023-09-17 06:35:54', '103.70.197.170', 0, 1, 18, 124, 0, 0, 0, -1860.59, -1630.6, 23.168, -1862.62, -1635.79, 21.792, 160.205, 0, 0, 13000, 152500, 3019, 1, 1, 6, 1, 0, 'None', 0, 85, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '541425', '5278', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 45, 72, 90, 101, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'some1011', 0, 1149981424980611114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(116, 'Pothan_Vaava', '4925DA7DA7A56260BAF1C37925A8FA24E46AD8B107DCD21F44E39E4751BAE1304FC70DE7ACB847FFA96126BB372DE005F5320F1EDE6F9DF07C7D53F9C160F022', '2023-09-09 17:33:14', '2023-09-22 22:26:55', '27.63.233.157', 0, 1, 20, 29, 0, 0, 0, 413.482, -1835.21, 5.427, 414.268, -1831.81, 4.739, 271.008, 0, 0, 12700, 15973, 0, 2, 3, 51, 7, 0, 'None', 0, 79, 10, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '849849', '3158', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 12, 219, 0, 1, 135, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1694973002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Raju_Bhai', 'Bug Exploit', 0, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 17, 157, 56, 47, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'fujitoraftw', 0, 872751204566990859, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(117, 'Sound_Toma', 'FB3EB786597E9BF475A119ACE5D1BFE7DF364AD8F2E47D339F2658A35C509F0192499F689FDAB1886D8111B101C5E0670241B7ADC893468BBFC236C03912F97F', '2023-09-09 17:44:54', '2023-10-18 21:08:07', '103.184.239.34', 0, 1, 19, 276, 0, 0, 0, 1183.46, -1326.52, 14.478, 1186.89, -1326.56, 13.56, 266.161, 0, 0, 12700, 1050940, 0, 2, 3, 46, 7, 0, 'None', 0, 100, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 'None', 0, '916', '4118', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cruz_Annan', 'hitiing', 1, 294, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 57, 134, 98, 124, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'Sound Toma ðŸ™‚', 9412, 795180079385804810, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(118, 'Parunth_Ak', 'A378BF6FFEF19398AC8DF31849D6D4C29C50474B9F310629AFB799ECDCE1798A475B4E3EC1C09E8531D970BA1660A9C71F112012228D2755D97C0A32BA8428EC', '2023-09-09 19:09:06', '2023-09-10 06:35:37', '137.97.121.52', 0, 1, 25, 29, 0, 0, 0, 343.01, -1793.54, 5.495, 344.435, -1793.8, 4.876, 32.557, 0, 0, 13000, 2000, 0, 1, 0, 56, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '844524', '0', 12, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694892417, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 20, 133, 16, 13, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'akgamingboy', 0, 1129028654601609216, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(119, 'Devin_Luffy', '8D73FA5123AC4BEB7E489CCC2313F9AAF20E68860BAAC3126F4C69B8BC30E0DC88AF29192ACE175FF9D5037FDC7C676DA3A25128553B97B0507402B8C0A97A5C', '2023-09-10 13:09:11', '2023-09-10 13:09:11', '171.49.174.125', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gojo_satoru018', 0, 902175797136195684, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(120, 'Derick_Abraham', '268A7D07456B62951E4B1DD7AD6D17E2AB854E0089480250C10623B53BAF1B1FE31F8DB63855BFD98A9F53D7E2F8C0C5A5AA0607045A6B7748B272BAC792DA01', '2023-09-10 13:35:59', '2023-09-10 13:35:59', '157.44.140.238', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'derick_125', 0, 1055545529699938386, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(121, 'Levinho_Lgn', 'B2461280B79B9AD16AEF95D6CECE0625CACBAF647B3B27E31BEC957F8AB8B78CB828083420DEC33B53E12E6F2960F3BB520A60524BC69921A424FA935F66302C', '2023-09-10 14:03:46', '2023-09-10 14:03:46', '49.15.201.224', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'levinho06', 0, 1147843144273100950, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(122, 'Pokkiri_Thomas', '25400707B77A1907ACE24875CD7F5F4A4CEE4C1BD8F976287E5EC2A912CE604B7BDE726E913C3DF79BFF5CCF991364661C03B9632057628350565244F92EE9A5', '2023-09-10 14:22:29', '2023-09-11 08:25:56', '106.206.212.30', 0, 1, 20, 301, 0, 0, 0, 1569.13, -1620.54, 16.748, 1571.29, -1610.51, 13.383, 28.008, 0, 0, 12700, 99611, 0, 2, 1, 16, 5, 0, 'None', 0, 54, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '412140', '10812', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694962550, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cruz_Annan', '1', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 59, 42, 68, 127, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1696956074, 1, 0, 'CHATHAN', 7835, 874633925648076830, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(124, 'Parunth_Vasu', '1FFA6B3C8E2D4D9499106F6B8BC052092C2A014C8237979CCE3AB0A0A4125C5A7A0810260A7D95BC89CB859C0C5D3C9DB66C1891E08AE2680896C4D224CD619A', '2023-09-10 17:09:47', '2023-09-10 17:09:47', '42.104.156.203', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(125, 'Robin_Tyson', 'FFFE8C2A05038E3745DACBCF86CD97B79D2DDD85D454A14CDC3E84A9DC4BCBC317AB170424290B4B5BBFA289A13EDC0C6A53C9DC7B7CF32EAE4B8D6F46BC4C8A', '2023-09-10 18:21:50', '2023-09-25 21:08:56', '49.37.233.234', 0, 1, 22, 179, 0, 0, 0, 1081.25, -1112.29, 25.547, 1082.01, -1108.93, 24.341, 125.366, 0, 0, 13000, 2500, 0, 1, 1, 44, 1, 9, 'None', 0, 78, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '773328', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 21, 94, 91, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '_reny_.', 0, 565165577002287114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(126, 'Parunth_Dude', '2F9959B230A44678DD2DC29F037BA1159F233AA9AB183CE3A0678EAAE002E5AA6F27F47144A1A4365116D3DB1B58EC47896623B92D85CB2F191705DAF11858B8', '2023-09-11 08:54:33', '2023-09-12 06:12:41', '103.160.233.14', 0, 1, 19, 299, 0, 0, 0, 1632.11, -1848.73, 14.205, 1632.25, -1847.06, 13.107, 185.52, 0, 0, 13000, 11009, 0, 1, 1, 66, 1, 0, 'None', 0, 66, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '294095', '4470', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695027625, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 60, 90, 47, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dark__7', 0, 912359108122927125, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(127, 'Aibel_Bejoy', '70159E30553FAF48CEB58EA391D3A685DBF96B99133F34B5DE3AB7B3FE698426522B1673AB0FB8915B97A52AA421187E765BE66B7368C0CC9389AE23820B759D', '2023-09-11 13:28:14', '2023-10-20 08:03:11', '223.184.42.76', 0, 1, 16, 294, 0, 0, 0, -1862.94, -1611.52, 22.544, -1862.31, -1615.16, 21.773, 189.811, 0, 0, 12250, 572120, 220045, 3, 18, 49, 30, 0, 'None', 0, 92.41, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 1, 'None', 0, '973957', '11521', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 20, 63, 0, 1, 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 71, 114, 72, 6, 0, 0, 0, 0, 12867, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697457613, 1, 0, 'malayali_pro665', 0, 899204545534631946, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 20055, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(128, 'Sasuke_Uchiha', '3183E2EC170E16DB8D1A3802809FECEA395B3AD6716347C01C7B1D7357991188B813D4A5633D89629D442BFF53DCDB41565827EDE8B773E43251DBE1F365FD08', '2023-09-11 13:54:47', '2023-09-12 14:40:38', '137.97.102.191', 0, 1, 25, 296, 0, 0, 0, 1296.48, -1273.73, 14.518, 1293.08, -1272.06, 13.113, 89.437, 0, 0, 13000, 2000, 0, 1, 0, 40, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '268767', '0', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 15, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695046089, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 87, 163, 82, 33, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'âž² â«·â«¸ð•¾ð–†ð–˜ð–šð–ð', 398, 759306569094529064, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(129, 'Stalin_Nobzz', '3FE8CE89747F49D4AC4FC37D42D654FCC18C05379B5498E5BECFB50E55F1555B53BBBBA46A52E2FEC7E0F9735060B8E70F198F85B89FC7967407CE0AA0A44A8D', '2023-09-11 16:38:56', '2023-09-11 16:38:56', '42.107.192.193', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stalin_nobzz', 0, 857593265872044033, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(130, 'Tony_Ikka', 'D291D9D8823723017880C20B873D72705F7A2610F9AD3E7812C22710486010D2114D50D68E77F3173F6B6AA9ADCF16D18EE2D843A81285FE1675B46E5CDE75F2', '2023-09-11 16:39:17', '2023-09-11 16:39:17', '42.111.241.120', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(131, 'Asg_Chandru', 'C2595B927595501974E194C5C2265EDF1E1DA9AC24FDD4935360605E8D9CBF8B28A95E3AFE81B77BB8FB10F69B13D7FE3BC721275AB2E526CB4C06A943AA20FB', '2023-09-11 16:40:13', '2023-09-11 16:40:13', '106.200.92.20', 0, 1, 23, 299, 0, 0, 0, 1458.15, -1009.66, 27.443, 1458.07, -1010.1, 26.844, 169.553, 0, 0, 13000, 52000, 0, 1, 0, 12, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '254239', '10441', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695055427, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 96, 71, 95, 101, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tva_chandran', 0, 732175433726164993, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(132, 'Asg_Usman', '22DC528FA5CBFB84772D397DA52FCCF226F61EDA68CCB7E0355A628C78F63EEE0A47367D83CCAA969E818D563EC5B071A641AB646DF647A690368A78A80F7974', '2023-09-11 16:41:21', '2023-09-11 16:41:21', '43.229.89.126', 0, 1, 18, 230, 0, 0, 0, 1123.15, -1383.13, 15.141, 1122.42, -1387.72, 13.694, 104.137, 0, 0, 13000, 2000, 0, 1, 0, 14, 0, 0, 'None', 0, 93, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '839237', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695055544, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 53, 94, 123, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'sharhan', 4323, 1106229852824162305, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(133, 'Asg_Tony', 'D291D9D8823723017880C20B873D72705F7A2610F9AD3E7812C22710486010D2114D50D68E77F3173F6B6AA9ADCF16D18EE2D843A81285FE1675B46E5CDE75F2', '2023-09-11 16:41:27', '2023-09-13 13:53:26', '42.106.180.25', 0, 1, 20, 120, 0, 0, 0, 1221.53, -1302.08, 13.762, 1221.47, -1298.59, 12.987, 8.468, 0, 0, 13000, 2000, 0, 1, 0, 17, 0, 0, 'None', 0, 98, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '139065', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695055451, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 127, 93, 67, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tony____', 0, 991006924210315334, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(134, 'Asg_Stalin', '3FE8CE89747F49D4AC4FC37D42D654FCC18C05379B5498E5BECFB50E55F1555B53BBBBA46A52E2FEC7E0F9735060B8E70F198F85B89FC7967407CE0AA0A44A8D', '2023-09-11 16:41:47', '2023-09-12 04:22:18', '42.106.188.134', 0, 1, 13, 299, 0, 0, 0, 1223.46, -1296.2, 14.392, 1225.24, -1299.03, 12.987, 218.934, 0, 0, 13000, 2000, 0, 1, 0, 10, 0, 0, 'None', 0, 95, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '923829', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695055556, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 120, 96, 110, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stalin_nobzz', 0, 857593265872044033, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(135, 'Dorad_Asg', '896FA8D5A0EFF771DD7B5D5145C0C86AAAA81959BDD1106A7AE37548E27059CEAC887BCE7E41FDF5399FACED2181CE68DC17CA3BE429057A7F1C43A6C9CF7B04', '2023-09-11 16:50:59', '2023-09-11 16:50:59', '103.151.188.39', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ig.doradgaming', 0, 819188728328618054, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(136, 'REXY_BOSS', '1DE4B66C2C5C442351F538F83922138C820AC81E90BBFC24D7BAEC08A6E2F3C7F2623A3D4090822F7C516BBCB99CAC6AA3C1D2213D429CEDC636907D2E6E5CE2', '2023-09-13 01:49:56', '2023-09-13 01:49:56', '42.106.189.3', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(137, 'Zx_Menny', '442909008E0A67F798F452DA2E4A9E58EB570F360CC823EC233B4C2879D2925BE780399E05C5CC52770921328CDD35B3DB6C9D140818F067B2CA3C20F01C135E', '2023-09-13 08:33:55', '2023-10-17 18:49:00', '152.58.219.23', 0, 1, 28, 240, 0, 0, 0, 1219.79, -1316.31, 13.834, 1219.92, -1319.68, 12.983, 356.07, 0, 0, 13000, 2100, 0, 1, 1, 26, 1, 0, 'None', 0, 70, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 1, 'None', 0, '265708', '0', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1694926070, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 5, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 57, 12, 97, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'KEMP', 151, 809293290397892638, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(138, 'LEO_NARDO', '3F37A12D4C60276462E284F3BCEBCDB53C847AC5A669C53009CEC9465C73F74D012BC7EE7FAD8D55079BDCFB968B32B4F3AEAE41A3C7D7738807072A58204080', '2023-09-13 16:15:03', '2023-09-25 13:36:20', '42.106.190.119', 0, 1, 25, 142, 0, 0, 0, 100.198, -1533.5, 6.877, 104.323, -1533.94, 6.354, 232.716, 0, 0, 13000, 2000, 0, 1, 0, 100, 0, 0, 'None', 0, 90, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '669764', '0', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 124, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 60, 18, 48, 58, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'rexy_378', 0, 1019601897704935444, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(139, 'Jake_Paul', 'E5E3E57C74F8519419C0B71E48DE7A44F302DEC29BD964ECDB41D2AA902AAD6E1134DDDEF4BEB44BA9683B07352088F295F84FAFAD2DA22D36848E471E8F4834', '2023-09-13 16:18:04', '2023-09-26 20:29:25', '116.68.102.210', 0, 1, 25, 299, 0, 0, 0, 561.943, -1290.23, 16.904, 563.204, -1293.31, 17.248, 226.255, 0, 0, 13000, 2000, 0, 1, 0, 27, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '669751', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 168, 89, 98, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'JAKEPAUL', 6788, 916973928956719134, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(140, 'LEI_NARDO', '778E9F6F65947421410D4CC54F02D5DCDC0B1C3648F3E60BECDA49B21A1C312FD971FF3F873493612FB59030218EE4163FE1F9BB2DF8E7737B0DD124BAE46FA5', '2023-09-13 17:19:53', '2023-09-13 17:19:53', '42.106.188.157', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'rexy_378', 0, 1019601897704935444, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`, `pbpoint`) VALUES
(141, 'Highrange_Vasco', '4AC92BAF8FAE26447D8A17EC8A5FEA25F9D1696F2794C16300002DA0914A26BCFE930860B93B17F9AC1D20EDB4A3E00768FD4797E1496B74278A1447D4808399', '2023-09-14 12:30:31', '2023-09-14 12:30:31', '1.39.116.84', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ð•ð€ð’ð‚ðŽ', 3090, 857197447284260874, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(142, 'Cv_Aman', 'F08849F8B3772EE79361318DCA96E61B6B7F21A12E73A2602F62A124299F5D0A5656A0A6CBFEFA6B91977C6A03EEBB538CEF85326B0A2EC2C6C1B6C4E4C84559', '2023-09-14 13:22:27', '2023-09-14 13:22:27', '103.166.244.76', 0, 1, 19, 299, 0, 0, 0, 2054.31, -1900.82, 15.678, 2055.34, -1903.8, 13.547, 212.951, 0, 0, 13000, 2000, 0, 1, 0, 30, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '510764', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695302709, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 90, 81, 87, 91, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'diprugaming', 0, 1133002779762376734, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(143, 'Sarakk_Annan', '4FF61ECE9756BA2986FEC75F8BAAA059AA0B8A460E46A9B4E2099A03F1465571482842A146C8FCE9685D2B489B3D2D898739A3424A014E358CFCC3E6A2E8FE8D', '2023-09-14 14:08:13', '2023-11-06 12:09:01', '27.63.219.121', 0, 1, 25, 299, 0, 0, 0, 532.924, -1276, 18.486, 531.548, -1272.57, 16.406, 22.643, 0, 0, 13000, 2000, 0, 1, 0, 24, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '612869', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 118, 89, 48, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulthan_Carloz', 6175, 948857273277644820, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(144, 'Romeo_Jackz', 'A0A0B7D55625F573BE8657811473FDB7780DD9DC5476D176C0DDC5439C0811509681F2DE4E81FE94E2F728B1331DFA24F29918D46C1AE523DD11C488E6A94E72', '2023-09-14 14:19:07', '2023-09-14 14:19:07', '117.230.92.123', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'xgulanx', 0, 1097496701566206044, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(145, 'Minnel_Star', 'E52D67DA607991D14F57DB7EA9F19F8781842302DBBAB5D353B305FE09E4B51320FFDEE701A176CB21D3DB173E560AB37E4B008B534A6D0557B3839D7FBED60A', '2023-09-14 14:40:11', '2023-09-14 14:40:11', '103.137.174.156', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(146, 'Subhiksha_Miri', 'E52D67DA607991D14F57DB7EA9F19F8781842302DBBAB5D353B305FE09E4B51320FFDEE701A176CB21D3DB173E560AB37E4B008B534A6D0557B3839D7FBED60A', '2023-09-14 14:41:29', '2023-11-05 12:43:44', '45.124.145.37', 0, 1, 19, 1, 0, 0, 0, 1289.31, -1276.1, 14.311, 1278.55, -1282.45, 12.96, 163.354, 0, 0, 13000, -397, 0, 1, 4, 34, 4, 0, 'None', 0, 54.72, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '334805', '6232', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 42, 15, 22, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, '.subhiksha', 0, 697821654117646387, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(147, 'Razz_Pq', '6F5ED6F3DC4533E18263478F7D34A9D4CE6B8DA296E183FA4A9173D608765AB90CFFE88B408DD1E9D3576E41F0ECC86628FE8B3BD644501D13CC831641310D7E', '2023-09-14 18:09:22', '2023-09-29 00:43:20', '103.184.239.183', 0, 1, 29, 299, 0, 0, 0, 1181.57, -1315.03, 15.845, 1180.84, -1322.46, 13.585, 174.371, 0, 0, 13000, 1801, 0, 1, 1, 39, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '773233', '1843', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 71, 160, 58, 30, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'razzxop', 0, 808354521801031793, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(148, 'Alexander_X', 'B59D415EEA867601A01539E8A9487F0857033777599B96A8B3C41FD5A33DE6FF149F5B73FB8115DCAFCACB388406B2F14AF94630A79C916CBDA415684699842D', '2023-09-14 19:11:25', '2023-09-14 19:11:25', '103.176.185.102', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '_a_1_e_x_', 0, 995286072474992650, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(149, 'Steve_Vava', '9DE3176A537E2DC98C16C97A20902A6BF1779B263BB2B13C2AD4DF897B4A331EDC682DDB793A3220CDF9C25137A354BD959379346297C0E0E3BD81A2B22B8C7E', '2023-09-15 11:16:52', '2023-09-15 11:16:52', '103.157.167.122', 0, 1, 19, 299, 0, 0, 0, 1916.4, 2109.02, 11.619, 1915.41, 2110.29, 10.82, 6.403, 0, 0, 13000, 2000, 0, 1, 0, 5, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695381649, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 99, 162, 98, 72, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '_amst3ve_', 0, 809082659501375499, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(150, 'Rexto_Annan', '4E0658D00F47D86D19A0E792E4BB94B16DB2E902D307DA5637F57CF60E7A174CB4BB6D7095621745B2065DF0C87B77AF69F5D0FBD63359AD3CC6B72F076C3E1E', '2023-09-15 12:55:33', '2023-10-05 10:32:38', '106.194.38.179', 0, 1, 19, 118, 0, 0, 0, -1864.25, -1616.28, 22.729, -1863.71, -1617.56, 21.83, 209.826, 0, 0, 13000, 2000, 3868, 1, 0, 75, 0, 0, 'None', 0, 70.3, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '931841', '0', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 99, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 74, 152, 65, 22, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'rexto05', 0, 1147153518340362270, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(151, 'Lavino__Lgn', 'F962B0DF8F61CA04EB5694D9CFE96904FA49942B838194AD26C8707E0D292FE4407AF6C397D3D7B5827738F12324439BDDCD85DF6E119DE2D3028E278582962D', '2023-09-15 13:55:02', '2023-09-15 13:55:02', '49.15.136.128', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(152, 'Levinho__Lgn', '03E9D969043F04AD715E4F55E47777725121FEFF7AF54D5F8D18469AA8E8D425DEA909EA73873BC415BFEC3417EB7A1D66E47E0EBBC0372FA2A8647D5C965821', '2023-09-15 14:48:43', '2023-09-15 14:48:43', '49.15.136.128', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(153, 'Akku_Kichu', '86F45C2FF75A2F9F4D4FCA3AF7D0162D233A1C59720CF49B70C054790294C9D87665592676E698E84F8229655E754FACEA50FD53F60057420615E8E9ED9C8FCD', '2023-09-16 09:25:43', '2023-09-16 09:25:43', '111.92.22.24', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(154, 'Manik_Basha', 'E79C2C35E7CCC7B71476DE8EEFBE1DB468F822E3814D3D5D4E4D7A3B5C1B600834B96DAC1DC2AA5A63A4218F652814A8F5A8534364F33BD05574E2ADD5F0D639', '2023-09-18 17:07:35', '2023-09-18 17:07:35', '103.175.88.58', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(155, 'Omega_Ftp', '4677A3F08464FD31E23BF3354E95125C600B694044074215DA3B0B005244938794BD160D9E7DEFF34F06185BF9A6B316EBC2D9B31B5AD0CB3DC941092BC174CC', '2023-09-18 19:47:29', '2023-09-18 19:47:29', '1.39.75.233', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(156, 'Sanju_Lal', '3033D63760A3E8A241FBCA08D2E68260C2146415F3FF3BF2668AA3F99F92CE98C31C661FAE5546B2888677DDCDF6202CFFD75FB3F642FCC03491711B35AF783D', '2023-09-18 21:18:55', '2023-09-18 23:26:30', '103.149.159.53', 0, 1, 23, 33, 0, 0, 0, 1208.93, -1382.45, 14.165, 1214.06, -1381.2, 13.429, 359.309, 0, 0, 13000, 51140, 0, 1, 2, 32, 2, 0, 'None', 0, 70, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '735481', '9749', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695657598, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66, 21, 56, 81, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(157, 'Blind_Kuttappan', 'C5EAA02A538C9685C1A8E04B5775E41FC4377F100AFF53493C0F0987654C13F5BBFB7B2162641802522382AE001B68C5E53E9D452D8C34BDF38B54DF93C7F53D', '2023-09-19 16:30:02', '2023-09-19 16:34:30', '103.149.158.195', 0, 1, 20, 299, 0, 0, 0, 1231.41, -1376.58, 14.184, 1234.9, -1376.82, 12.987, 258.278, 0, 0, 13000, 6000, 0, 1, 0, 17, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '839919', '2684', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695726355, 1695208545, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 11, 94, 81, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'jokzzzop', 0, 769590167194435615, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(158, 'Adhi_Xd', '6BF859DB91297ABF8A33206A4EC555BF4AD682DB63646819D62837BA9C2CC92C05E763533748A9E9D6D2827C9FA86E1B8C220F721059466A5282BE2F63250387', '2023-09-19 21:28:29', '2023-09-19 21:28:29', '42.108.124.2', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(159, 'Shambu_Sing', 'AB379B777555966ACBDFB5DE071D37E337A1FD9C9B4CF3E60576DB443A68D7C93635340E46CA70982DC0E031C88BFACEDE837719C2BCE1A411EBD01E271ECFDB', '2023-09-20 23:24:22', '2023-09-20 23:24:22', '103.140.16.45', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(160, 'Mr_Dommy', '12532B7DCB3DC81055FB710E2023DB810269DB26CD04804EF9CC7B6E70EEEC4170DCE99762A0C96EF1B5FB0C86E61DF6F88F3121D4FFFCA913C863CE1930AA80', '2023-09-22 19:11:44', '2023-10-19 17:07:02', '42.108.126.183', 0, 1, 26, 240, 0, 0, 0, 1250.33, -1301.79, 1062.01, 1251.09, -1299.28, 1061.87, 352.394, 1, 2, 13000, 2201, 0, 1, 3, 62, 3, 0, 'None', 0, 0, 0, 0, 0, 0, 1, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '249920', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 50, 38, 100, 38, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'dommy73', 0, 1085635871711182928, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(161, 'Iva_Chottunambudiri', 'C5D3021239766A10F72155B067790C6DC3D19CF3D9CBC78C8CC71090B1607BD809D8463118FF7434B369D5A7534FB6585427F5E0DFE1AB8509EA6C3D822468FF', '2023-09-23 10:55:20', '2023-09-23 10:55:20', '223.239.32.118', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(162, 'Sarakk_Dany', 'D6DDC9EDD42B2E9B4F227BBF6D8642F50912BA11C759ED62EEFFA45BF807257B8B7DA4736C555CC12302E4FACA88E4DAF26BFCD87E2ADBA2500B4E1DFC57B385', '2023-09-23 17:47:12', '2023-10-11 11:23:45', '42.106.188.133', 0, 1, 21, 293, 0, 0, 0, 1457.9, -1699.1, 12.695, 1457.94, -1697.84, 13.355, 339.404, 0, 0, 13000, 11800, 14632, 1, 1, 51, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '703723', '10116', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 82, 134, 73, 84, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'dmtpsycho', 0, 998934179901362326, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(163, 'Mrr_Izumi', 'AB379B777555966ACBDFB5DE071D37E337A1FD9C9B4CF3E60576DB443A68D7C93635340E46CA70982DC0E031C88BFACEDE837719C2BCE1A411EBD01E271ECFDB', '2023-09-24 20:03:01', '2023-09-24 20:03:01', '103.140.16.45', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(164, 'Chekuthan_Lazer', '37BEBC50C88D64CD539EF6C69D3DF0F9EAFB0768F0377E2F1470B235564E7EFA967048E5D8E0911FD2B9C8A8E90C52D98691145ECA4B0B0B120E0218180ABA1A', '2023-09-25 17:57:44', '2023-10-16 17:46:01', '103.203.73.204', 0, 1, 14, 117, 0, 0, 0, -114.843, -1905.03, 2.853, -114.497, -1903.83, 1.864, 322.89, 0, 0, 12700, 7355, 0, 2, 4, 45, 8, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '673551', '0', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 110, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Server', 'Logging to avoid arrest', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 122, 90, 120, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1704196106, 1, 0, 'shameer0633', -1, 1155831563091705897, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(165, 'Chekuttan_vasu', '3408A3716FA98399A3487D5922A89F205661B4B61928CE38462B224F9A1641B8C1872BF1B84FA30E05D2E043EBAE303A251859B210713448D523D6F45BCCC26B', '2023-09-25 18:11:18', '2023-10-16 17:07:26', '103.203.73.204', 0, 1, 14, 299, 0, 0, 0, -100.853, -1883.55, 2.75, -99.659, -1880.48, 1.872, 338.092, 0, 0, 13000, 80881, 0, 1, 13, 63, 13, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '494622', '10503', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 58, 0, 8, 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Server', 'Logging to avoid arrest', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 96, 164, 60, 121, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, '.shadin.', -1, 1155832516251504690, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(166, 'Ammukutty_Carlos', 'D56A71E417CB94084D4C22C984DE84FA8916F2C1F4B2E0B08C8B5FF98DDF595FA8D7CA4848E25D2A9A8DD528F3ABCD8FDA08A62DC4F3B222212F81BF84940329', '2023-09-25 21:09:31', '2023-10-01 13:02:22', '157.44.162.209', 0, 2, 19, 91, 0, 0, 0, 1222.7, -1378.16, 14.055, 1226.12, -1377.63, 12.987, 284.731, 0, 0, 13000, 2001, 0, 1, 1, 61, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 1, 'None', 0, '948032', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696266441, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 167, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 67, 156, 53, 56, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'blindkidoo', -1, 1062705018148503592, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(167, 'Tg_David', '0D66F5D638AECF1C1F1FA6BD12BB730EFED59DC39D2764BD7F7464924721FBF2748C6F4C1C403B8A2364FB0BF546B62CEE8CC905DD714E2D9B965000B15BF7BE', '2023-09-25 21:10:12', '2023-10-20 10:15:30', '137.97.82.150', 0, 1, 24, 247, 0, 0, 0, 1447.51, -1464.72, 14.271, 1446.68, -1461.37, 13.55, 11.162, 0, 0, 11650, 1903852, 0, 4, 15, 4, 39, 0, 'None', 0, 45.05, 40, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '467120', '10995', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 20, 0, 0, 0, 252, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 6, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Raju_Annan', 'chuma', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 100, 11, 122, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697994647, 1, 0, 'grxdk', -1, 748103541398306826, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(168, 'Tg_Wolf', '32915328B7610F14084A19E73CF20B62DEB8626D2A10FE613A79A2D43E10119A097921CD0C2F7246AEB7ACAE7D2010CEB6EC3A56BC6DBF791C253C4ABFCF26D3', '2023-09-25 21:13:12', '2023-10-12 22:24:40', '117.202.63.211', 0, 1, 21, 50, 0, 0, 0, 1460.34, -1699.47, 15.729, 1459.09, -1696.74, 13.355, 22.475, 0, 0, 11650, 1621937, 0, 4, 24, 65, 48, 0, 'None', 0, 93.4, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '665274', '7403', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 232, 0, 1, 120, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 5, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Raju_Annan', 'chumma', 1, 23, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 84, 65, 79, 55, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1698594850, 1, 0, 'm7__wolf', -1, 1016968165101674506, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(169, 'Tg_Sangi', '07282F9BECB5940BA840E2D5BD94BB0603C24EFEACFA8F5EB0BD1D0A19E63993ED106CD1EC4FAAFD3B1491E20C59E173271074F3D54167DA861D3539A41DF47B', '2023-09-25 22:03:42', '2023-10-04 22:07:40', '103.70.36.69', 0, 1, 18, 261, 0, 0, 0, -2068.56, -835.543, 32.947, 1331.01, 400.642, 19.953, 88.614, 0, 0, 13000, 2200, 0, 1, 2, 23, 2, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '552399', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 59, 160, 46, 110, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'sangi111', -1, 969554924377636914, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(170, 'Pichathi_Shaji', '5F079D79AB0F2D3FD3750A524C3FE349D8D3C425EBDC95E1438EFFB54320CDC359B619F802F8EDEBDA9DA3CD763C0DCB514B1D0274327279E288B1D612881CD5', '2023-09-26 13:18:15', '2023-10-18 22:03:11', '42.106.181.158', 0, 1, 25, 299, 0, 0, 0, 1487.42, -1749.76, 16.269, 1483.4, -1770.23, 18.789, 162.813, 0, 0, 12000, 137000, 0, 1, 0, 43, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '799771', '6839', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1696070877, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 154, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 127, 91, 37, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'mandracgaming', -1, 1026575812998221895, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(171, 'Bhaskar_Patelar', '4677A3F08464FD31E23BF3354E95125C600B694044074215DA3B0B005244938794BD160D9E7DEFF34F06185BF9A6B316EBC2D9B31B5AD0CB3DC941092BC174CC', '2023-09-26 19:44:16', '2023-09-26 19:44:16', '157.44.180.213', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'omega8881', -1, 765089842890932234, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(172, 'Petter_Griffin', 'A67FB9D1B5CE0B47026759C20268C0304B26629AADF1C328EA80EED7D2D2FA2AE060E2510CCD91B557BE837BC52AE6A1041252833F3C704B7D2E8E4598E40804', '2023-09-26 19:45:47', '2023-09-26 19:45:47', '157.45.158.12', 0, 1, 21, 299, 0, 0, 0, 2123.53, 2011.51, 11.46, 2123.38, 2014.96, 10.672, 357.717, 0, 0, 13000, 2000, 0, 1, 0, 12, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696344604, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 96, 73, 95, 103, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Petter_Griffin', -1, 754297541394169896, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(173, 'John_Wick', '08E5412DF1A51A4B886ADAE2DD94F064121A7BD9E61C3B8213B5108F07711090F77486994F90098418560E0B502C186A9B3CBA2918D5692DB1AB26B423B827A2', '2023-09-26 20:29:09', '2023-10-16 10:51:34', '42.107.195.25', 0, 1, 17, 6, 0, 0, 0, -1889.67, -1672.42, 23.777, -1895.2, -1672.93, 23.016, 101.449, 0, 0, 13000, 16303, 8258, 1, 2, 21, 2, 0, 'None', 0, 79, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '430269', '0', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 67, 69, 57, 89, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'aswin6354', -1, 763472086021832704, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`, `pbpoint`) VALUES
(174, 'Tg_Sanju', '6977D996FE8C5594C559802E5F3C0AFDBB684CD064DB4946837F31B8A022CA24289968FED3DEABB3117475D4E1116182604E8EEB3CD5F82B37B0CD442229E928', '2023-09-27 23:22:40', '2023-10-16 15:25:13', '49.37.232.96', 0, 1, 20, 7, 0, 0, 0, -329.756, -1437.49, 16.148, -328.947, -1435.85, 15.37, 359.841, 0, 0, 13000, 119788, 2797, 1, 3, 11, 3, 0, 'None', 0, 89.68, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '399772', '0', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 57, 10, 49, 19, 0, 0, 0, 0, 11534, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'RC SANJUâ¹â¹â¹', -1, 895965281531334678, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(175, 'Nozy_X', '9B98B839810DC0A7022751E87D9131D0C88ECE2896602475779843DAF1211752DD28CE18C10D8F60B752CE433237F4D307E8A93D15D952034C3F51F404BFEBFC', '2023-09-27 23:37:21', '2023-10-17 19:39:29', '103.175.89.164', 0, 1, 22, 261, 0, 0, 0, 229.512, -1496.71, 22.752, 230.121, -1494.9, 22.214, 333.629, 0, 0, 13000, 2201, 0, 1, 3, 58, 3, 0, 'None', 0, 95.85, 86.14, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '432301', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 4, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 80, 53, 56, 53, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1699288494, 1, 0, 'gazzeee_11', -1, 934759465494921236, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(176, 'Tg_Charley', '605D079C3BCEF8A5FAC2FC12E45491DAD14C7172D854EBE2BDA1A2341C56662B5E4C3F0BB71B30693FA500A9741AA1F289DBC13207F4FEA08F4906C33D9672E0', '2023-09-28 01:25:13', '2023-11-13 15:14:10', '157.46.128.102', 0, 1, 21, 208, 0, 0, 0, 1059.27, -1163.62, 27.036, 1061.83, -1150.1, 23.476, 55.393, 0, 0, 7750, 11651432, 0, 8, 12, 17, 124, 0, 'None', 0, 70, 10, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 1, 'None', 0, '9999', '7698', -1, 4, 1, 0, 1, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 18, 69, 0, 11, 991, 0, 0, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 5, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 30, 2147.34, -1666.42, 15.086, 325.97, 0, 1, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Cruz_Annan', '32', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 81, 168, 71, 4, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 1, 0, 0, 3, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 5, 5, 5, 3, 5, 2, 3, 0, 0, 4, 1697994652, 1, 0, 'STARLORD', -1, 913746539837538324, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30000, 0, 0, 0, 20000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 32345, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 20),
(177, 'Tg_Drago', 'DF6886CC7611D450351C218E71CFAE2CA22C5D67066AEDF36E64A856D87F7923F43C587ECFE3F1953851484053E4E1180FB8208433A31D89E7CE768590EEEF6D', '2023-09-29 10:48:11', '2023-09-29 10:48:11', '157.46.174.195', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(178, 'Tg_Goku', '46DDDAEC83840D1B60B8B8CD3DA3308EBD874648D7F77990FA7C9A384AAAB0625C849F4D1DA7397C319CC4CB11E266137340CCFFF7CDB66C674C992E6BE1AC75', '2023-09-30 13:31:02', '2023-10-07 21:48:32', '103.94.139.1', 0, 1, 20, 44, 0, 0, 0, 1194.55, -1325.31, 14.428, 1192.6, -1328.17, 13.398, 210.271, 0, 0, 13000, 2002, 0, 1, 2, 31, 2, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1697023732, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 4, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 50, 44, 100, 44, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1699288510, 0, 0, '_xgoku_786', -1, 920589909209804800, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(179, 'Speedy_Vro', 'F04D3AE98D81BB99CFB4EF32CB394F57F2B499148E60DF2BEB3862AA17A6E1E1F12E0E7A1BC1DB73EFDA0EA04EA05555A12146F22FD3EDED9DCC95A41BC7435E', '2023-09-30 19:15:41', '2023-10-04 21:57:37', '137.97.75.206', 0, 1, 16, 261, 0, 0, 0, 1297.65, 321.195, 20.821, 1298.61, 320.611, 19.405, 246.638, 0, 0, 13000, 2100, 0, 1, 1, 37, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 176, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 72, 49, 64, 129, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'speedy_vro', -1, 1028318242151878736, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(180, 'TG_Mikey', '48DB7A6BC1A972579838F02535EA3490C8D655C6D177077565B9420D978D94DDE6788E1DD99E05B43A7B849637E001FB6964898D3DA7FDADE6030E975A5DCEF4', '2023-10-01 10:56:07', '2023-10-04 22:29:20', '27.59.226.65', 0, 1, 18, 261, 0, 0, 0, 1128.74, -1412.73, 14.51, 1129.71, -1413.77, 13.614, 2.735, 0, 0, 12700, 2016, 0, 2, 4, 48, 8, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 'None', 0, '777', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1727676822, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 54, 115, 42, 49, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'idioticcreature', -1, 848105944143233035, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(181, 'Dominic_Toretto', '78C199CC23BF4EB104E6771AFC1BE3AE8CA0124CF29D537D798FFC7F8F30499335E173B053DCA5DA2A672D171B71B97777291239DE0FB5A4434115994F20F5B7', '2023-10-01 15:40:54', '2023-10-01 16:05:14', '157.44.190.224', 0, 1, 19, 234, 0, 0, 0, 345.527, -1802.54, 5.761, 344.517, -1805.67, 4.627, 162.146, 0, 0, 13000, 2000, 0, 1, 0, 29, 0, 0, 'None', 0, 100, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '210928', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696761243, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 90, 111, 87, 121, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dominic4897', -1, 883874362996977664, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(182, 'Damu_Pp', '7994A01ED8BB0793DD38FE7CD26BCF6BB6FDDAB3E49458829BDFFBB3043020CA35ECE491B7987BFB45256AD7DE1E6B0113E44D1652E278486555EC5E545F42E7', '2023-10-01 15:41:50', '2023-10-04 00:37:39', '42.106.188.216', 0, 1, 23, 299, 0, 0, 0, 1299.74, -800.222, 85.97, 1302.38, -802.145, 84.141, 275.494, 0, 0, 13000, 2000, 0, 1, 0, 20, 0, 0, 'None', 0, 98.68, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696760565, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 93, 23, 91, 43, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'lolu0828', -1, 1154052884296638545, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(183, 'Txs_Felix', '76169088EE299F0CA0BA830C705E52B21EE6635B53E735CB08F947991BE3CD15E5CBCD369DE468C78E48B42D964AEAC5F0E422F7DB4C425DD83C65665DA8B67B', '2023-10-01 17:31:00', '2023-10-01 17:31:00', '106.197.28.196', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'blind_felix', -1, 1111243963878359151, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(184, 'Mufi_Annan', '00469F8EEA00CA6339E330A5DDEAC575D0085B6D672466F4E4133AA1AADFD13DA5A73B54B7920BE51AEE5075792F319DAD4D48418C325668DF3C2E48508BD9FE', '2023-10-02 17:36:55', '2023-10-10 22:03:20', '103.175.89.55', 0, 1, 19, 299, 0, 0, 0, -2051.5, -1804.92, 105.108, -2051.08, -1805.78, 104.621, 348.165, 0, 0, 12700, 62838, 0, 2, 1, 13, 5, 0, 'None', 0, 81, 0, 0, 0, 1, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '308977', '11216', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1697019908, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 42, 81, 113, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'mufi_annan', -1, 840154913988280320, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 122880, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(185, 'El_Jay', '7DB635AC75162CFA2B19B4423DA141DADBCC415E349EFAC489FBB62B17C7586344439EABF283CA5F6D9EC2884100E464F02B484BA699461914BC4AA5024E97D8', '2023-10-02 22:51:34', '2023-10-06 19:55:02', '42.106.190.38', 0, 1, 22, 72, 0, 0, 0, 1504.28, -1717.24, 14.491, 1502.92, -1720.93, 13.355, 179.538, 0, 0, 13000, 2001, 0, 1, 1, 0, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '251759', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696936418, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 107, 90, 67, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dondonmanu', -1, 1126607549643362466, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(186, 'Tva_Loki', 'B913D5BBB8E461C2C5961CBE0EDCDADFD29F068225CEB37DA6DEFCF89849368F8C6C2EB6A4C4AC75775D032A0ECFDFE8550573062B653FE92FC7B8FB3B7BE8D6', '2023-10-04 21:43:22', '2023-10-04 22:10:18', '27.63.211.169', 0, 1, 27, 240, 0, 0, 0, 1254.63, 373.846, 20.715, 1252.17, 376.613, 20.425, 42.577, 0, 0, 13000, 2000, 0, 1, 0, 39, 0, 0, 'None', 0, 80, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1697041498, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 86, 31, 82, 71, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(187, 'Mr_Lolu', 'E58E7AF344DB4CEDAAE80B77B1743906453EA2E83B76A42D0D333AE3FC118F8051F20F3D7EA482C22A89477A6139A7C49AC70B8C58BE8DC349F0C57B39FC1074', '2023-10-05 17:26:00', '2023-10-05 17:30:51', '157.46.188.209', 0, 1, 21, 299, 0, 0, 0, 2097.01, 1972.25, 11.699, 2094.03, 1973.96, 10.672, 60.198, 0, 0, 13000, 2000, 0, 1, 0, 3, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 137, 99, 7, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '4lbnx', -1, 985079528344915989, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(188, 'Dj_Bhai', '63EF7D6E1B22A4C7EB4E044F51809566574338FF1AEFA50F10D76C0D59A217A2C9A6F62BED53D88E4B174FF41342FF275774BBFCEA518148D9A40B5D74981C1C', '2023-10-05 17:26:26', '2023-10-09 14:54:43', '60.240.205.155', 0, 1, 21, 299, 0, 0, 0, 1233.64, -1376.21, 13.832, 881.586, -1405.1, 12.495, 254.455, 0, 0, 13000, 2000, 0, 1, 0, 13, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1697112216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 96, 97, 126, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'CJ Mahadev', -1, 714416787424542791, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(189, 'Mr_Saho', '870DD8010D044D13839055B4FEB00764934D8F19D4DEC62DF02AD3BA9E6D1420035F541334C4470F7B0E1E147B45D86CD6CFC4BCE5915DA007653D5788A2ACD6', '2023-10-05 19:02:14', '2023-10-05 19:02:14', '157.44.150.65', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(190, 'Joseph_Kutty', '7DB635AC75162CFA2B19B4423DA141DADBCC415E349EFAC489FBB62B17C7586344439EABF283CA5F6D9EC2884100E464F02B484BA699461914BC4AA5024E97D8', '2023-10-05 20:07:02', '2023-10-05 20:07:02', '42.105.231.148', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(191, 'Mr_Malik', 'E05820ED15F6A691C596EFEDAE78916A2A8FF332ED2502474C04A6C2C16AB1926988FE5803C61AE8AA030075CCEB7743E338416139DD965F0C1CBA5626AB158A', '2023-10-06 14:10:47', '2023-10-17 19:38:53', '42.104.149.11', 0, 1, 20, 240, 0, 0, 0, 1391.44, -1402.77, 14.39, 1388.36, -1401.43, 13.383, 92.217, 0, 0, 13000, 2000, 0, 1, 0, 32, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '192160', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 89, 24, 86, 74, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(192, 'Don_Seenu', '605D079C3BCEF8A5FAC2FC12E45491DAD14C7172D854EBE2BDA1A2341C56662B5E4C3F0BB71B30693FA500A9741AA1F289DBC13207F4FEA08F4906C33D9672E0', '2023-10-06 20:56:03', '2023-10-06 20:56:03', '157.44.142.210', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(193, 'Itachi_Uchiha', '684A5FD3AA5D34570C910784C6FE382996AE4FD411D4CF062B27AEA42B8DA78ACDE2C2ADC74186362EC81A48FD6594E7E96FC3B82FA7D7932929A4AFE0979EAC', '2023-10-06 22:20:02', '2023-11-09 10:53:23', '152.58.219.237', 0, 1, 19, 300, 0, 0, 0, 1566.66, -1614.11, 14.053, 1569.58, -1612.19, 13.383, 262.628, 0, 0, 12700, 205504, 0, 2, 14, 2, 18, 0, 'None', 0, 80.491, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '566212', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 10, 200, 0, 1, 216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Simon_Josh', 'bug', 1, 29, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 59, 26, 47, 66, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, '479246.', -1, 1159766782526115870, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(194, 'Dagoja_Joel', 'D4B70CF495794258DA60C48AF0B3173208A2926949068C10B28144932D5C0D015D7696563DF96DB48866508253D567D9028D76F77A487E8E4F26EA133EABAA89', '2023-10-07 10:02:26', '2023-10-17 19:19:17', '27.63.208.30', 0, 1, 16, 24, 0, 0, 0, 622.351, -1587.15, 16.971, 589.938, -1587.42, 15.594, 205.225, 0, 0, 13000, 97683, 16697, 1, 5, 44, 5, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '437687', '3564', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 127, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 93, 115, 91, 67, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'joel.dagoja', -1, 1073218065191420035, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(195, 'Joel_Jomon', 'D4B70CF495794258DA60C48AF0B3173208A2926949068C10B28144932D5C0D015D7696563DF96DB48866508253D567D9028D76F77A487E8E4F26EA133EABAA89', '2023-10-07 10:42:20', '2023-10-07 10:42:20', '110.225.143.43', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(196, 'Bilal_Ikka', 'A7F860B706AF4996C67ECF5F8530F7E5C53638ED167706705C13CF0EB357611DC5BCD227EFD21D1BEF08B7BEBD55F1DD8A7A0ECD0E46F7E30396BA8910676CF6', '2023-10-07 21:35:16', '2023-11-10 15:42:32', '27.62.92.241', 0, 1, 25, 299, 0, 0, 0, 965.016, -902.416, 51.87, 959.962, -921.191, 51.147, 164.931, 0, 0, 13000, 31080, 0, 1, 2, 26, 2, 0, 'None', 0, 99, 0, 0, 0, 1, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '773465', '0', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 57, 52, 99, 42, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697180021, 1, 0, 'mic1650', -1, 1022919371489820773, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(197, 'Dhamu_Annan', 'FB11B90AF199658E170EE4BA006A7F766877627B5D5A57D0B767DA5C7FF95B3B60087A56E7AFB0FBB1F85DB84B38E8C3EA14B5DBFB3C949FED7C84945774281A', '2023-10-07 22:29:38', '2023-11-02 19:19:29', '103.72.177.107', 0, 1, 22, 299, 0, 0, 0, 1246.81, -1384.17, 14.901, 1246.42, -1385.15, 13.363, 166.402, 0, 1, 13000, 2000, 0, 1, 0, 30, 0, 0, 'None', 0, 71.508, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 89, 41, 86, 91, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'rupz2985', -1, 800798930279333969, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(198, 'Theeppori_Akku', 'F60AFE0DD8B0F13EE6056E03D595F3B472392044A65B8AE78046208D0148920B2139400BDC1131154F5172D80F78080D7380A489EB7A546E70FACAC501666471', '2023-10-08 18:31:33', '2023-10-23 19:49:40', '111.92.17.87', 0, 1, 21, 282, 0, 0, 0, 503.446, 214.69, 14.508, 515.154, 191.125, 18.062, 203.622, 0, 0, 13000, 2200, 0, 1, 2, 33, 2, 0, 'None', 0, 98, 0, 0, 0, 1, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '625638', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 1, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 125, 0, 0, 0, 'No-one', 'None', 1, 123, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 103, 97, 53, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1699370121, 0, 0, 'Theeppori_Akku', -1, 970213610313900042, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 79996, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(199, 'Kunnummal_babu', '1827D9EC307B3EC321FCA0BE069C77A9E01F0B69D5ED628DF55BE8E248D0D10877C9ABC013F874E2C7760F55592E4F4DDCC1631E6CE9F12F6C55F3E5E6C6EB23', '2023-10-08 19:45:21', '2023-10-18 19:45:47', '61.3.176.9', 0, 1, 19, 44, 0, 0, 0, 638.238, -103.642, -78.366, 637.712, -102.292, -78.914, 5.841, 1, 1, 12700, 70512, 24928, 2, 4, 19, 8, 0, 'None', 0, 100, 38.68, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '660751', '10014', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 28, 68, 21, 63, 0, 0, 0, 0, 6209, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'ajmal99999', -1, 925403044995285062, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(200, 'Jamie_Fox', '546D108B2F47CE23752C780F5529A2BA13DE23B1B031C244770623ACBDE07C8360D39E6CE3623F13003703CE63A6BAB02663B6B1A5D428D84F6FE7DD73ED9895', '2023-10-08 19:47:16', '2023-10-08 19:47:16', '157.44.148.105', 0, 1, 19, 299, 0, 0, 0, 824.078, -1331.56, 14.305, 826.106, -1334.37, 13.547, 208.821, 0, 0, 13000, 2000, 0, 1, 0, 2, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1697426529, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 112, 100, 112, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'iam_fox_7', -1, 864332933494210560, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(201, 'Babu_Nambhothiri', '4EFBE3A6F5D431562AFC47B6D87C0CE278F34240F7CB9B46AC609ECD8CDE576C4B9297986564F99C4A57384697DEFB5DDFC2CE981E71CB710235B23E7BEECB42', '2023-10-08 19:50:41', '2023-10-08 20:08:44', '150.129.102.185', 0, 1, 18, 294, 0, 0, 0, 1196.43, -1401.33, 15.03, 1193.39, -1396.79, 13.227, 37.305, 0, 0, 13000, 2000, 0, 1, 0, 10, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '922359', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1697379779, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 36, 96, 26, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'j0ker_12', -1, 1063417942567567431, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(202, 'Starlord_Ak', '85498433CB1E61E9DD9BA9E06F60DF1E345C89A3ED89C7AADE8E547CA4003DCBEAF0582A90471FC19748C6622DF94923E91E53D9C211B58CCBD81270D4B8BAAF', '2023-10-08 20:21:14', '2023-10-08 20:41:42', '43.229.90.145', 0, 1, 18, 299, 0, 0, 0, 1291.46, -1375.69, 15.24, 1290.24, -1375.11, 14.484, 64.966, 0, 0, 13000, 2000, 0, 1, 0, 23, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1697381625, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 0, 90, 60, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1696864669, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(203, 'Tg_Carlo', '271E4811C242862730AC32FCB52C31DBC5E672DA8F59E9D0176DC26BD6A3368659D286EFAE16D0DD107BFE858E0A4D0277819E845BA17F1D6345878E54C03BCA', '2023-10-09 12:11:17', '2023-10-14 22:32:41', '157.46.186.230', 0, 1, 18, 299, 0, 0, 0, 1197.89, -1302.37, 14.595, 1199.74, -1288.66, 12.949, 250.954, 0, 0, 13000, 2001, 0, 1, 1, 48, 1, 0, 'None', 0, 75, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '825377', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1697541228, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 100, 100, 100, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'ark_carlo', -1, 862209936608329738, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(204, 'Churali_Thankan', '9CEAA78954578954E78F2B3483EB18F3042B3B8144C2AB160C45F2372B00C75EBE6B0F767041B104C2DA1184BCBAAD7C0CF1564595A73DF7456C4C90C12D2255', '2023-10-09 23:20:48', '2023-10-23 19:55:57', '152.58.219.4', 0, 1, 29, 70, 0, 0, 0, 1184.14, -1336.08, 14.741, 1186.07, -1338.09, 13.57, 292.399, 0, 0, 12250, 706969, 0, 3, 5, 28, 17, 0, 'None', 0, 95.05, 93.4, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 1, 'None', 0, '492928', '4731', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697189386, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, 183, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 89, 86, 71, 50, 0, 0, 1, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1698663659, 1, 0, 'deadmint.', -1, 839447149434372127, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1248799, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0),
(205, 'Peaky_Motta', '1D551E75EFC5324395ADB9F89E45C42CB8478EE5B757AC3667F13585C435921FB97A1F5773B3447C32D11DDFBF6460D08C8F8B2025560A1B30DCF9591332C803', '2023-10-10 18:13:07', '2023-10-10 18:13:07', '42.108.126.56', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(206, 'Scene_Britto', '626BA7228C17F37FEFFCCA428AE7E32BC9297E6C18636935ABED49DC46B90267870A40B5916BC30BCD2F0B1A73027999DDA8010F6BA56C3A8AD5D31A28D29830', '2023-10-10 21:51:24', '2023-10-11 19:32:29', '103.42.197.31', 0, 1, 18, 299, 0, 0, 0, 1638.27, -1806.06, 15.711, 1635.22, -1806.75, 13.525, 103.1, 0, 0, 13000, 2001, 0, 1, 1, 2, 1, 0, 'None', 0, 91.09, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '963739', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1697638281, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 80, 136, 73, 26, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'navaneeth._', -1, 762225210463879210, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`, `pbpoint`) VALUES
(207, 'Kunnummal_Suku', '173FA6631B16E26970F977245513B15257F444FF026535470B7E47C67013B53623A4EAF79209455D6C60C3DC1FEFDA9E2E4D64EDBAE19DB5A397730FAA1965D8', '2023-10-14 09:07:15', '2023-10-14 09:24:09', '117.243.167.238', 0, 1, 19, 299, 0, 0, 0, 1097.41, -1381.16, 15.091, 1099.86, -1383.35, 13.781, 278.674, 0, 0, 13000, 2000, 0, 1, 0, 18, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1697860261, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 73, 92, 53, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'draxo0392', -1, 1162007866840985680, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(208, 'Mutta_Biju', '2F9959B230A44678DD2DC29F037BA1159F233AA9AB183CE3A0678EAAE002E5AA6F27F47144A1A4365116D3DB1B58EC47896623B92D85CB2F191705DAF11858B8', '2023-10-15 17:40:00', '2023-10-15 17:40:00', '1.39.118.3', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(209, 'Cruz_Annan1', 'D6B363190C7667B0CA18D5B0EE82072D3BDD16B0EAA3AEF412D0B3104A70936A3ECF6C898B245D2F44F04CF0AEC020587F0FE0242C88C6914A924748D8B5D171', '2023-10-16 00:06:59', '2023-10-16 00:06:59', '103.155.222.52', 0, 1, 21, 299, 0, 0, 0, -1964.69, 145.211, 28.932, -1958.75, 150.502, 27.688, 311.303, 0, 0, 13000, 2000, 0, 1, 0, 1, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 23, 100, 23, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(210, 'Cruz_Annan2', 'D6B363190C7667B0CA18D5B0EE82072D3BDD16B0EAA3AEF412D0B3104A70936A3ECF6C898B245D2F44F04CF0AEC020587F0FE0242C88C6914A924748D8B5D171', '2023-10-16 00:09:26', '2023-10-16 00:09:26', '103.155.222.52', 0, 1, 21, 299, 0, 0, 0, 816.721, -1369.27, 0.017, 819.396, -1367.09, -1.148, 316.26, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 23, 100, 23, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(211, 'Cruz_Annan3', 'D6B363190C7667B0CA18D5B0EE82072D3BDD16B0EAA3AEF412D0B3104A70936A3ECF6C898B245D2F44F04CF0AEC020587F0FE0242C88C6914A924748D8B5D171', '2023-10-16 00:11:47', '2023-10-16 00:11:47', '103.155.222.52', 0, 1, 21, 299, 0, 0, 0, 2017.91, 1911.59, 13.149, 2020.98, 1913.26, 12.312, 266.39, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 17, 100, 17, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(212, 'Kochu_Bond', 'E05820ED15F6A691C596EFEDAE78916A2A8FF332ED2502474C04A6C2C16AB1926988FE5803C61AE8AA030075CCEB7743E338416139DD965F0C1CBA5626AB158A', '2023-10-16 18:54:59', '2023-10-16 18:54:59', '42.104.158.70', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'aslamnizar', -1, 1150471050065362954, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(213, 'Mgs_Steve', 'EABEE3787D1228EFAF9BA59C5C8B59A97D2246E5624222B44F567F58882F29042C73CAC8968EFC2A30EFB04C605009B43311CCAA8783362E1C8D6B150AD123AF', '2023-10-17 09:28:36', '2023-10-17 09:28:36', '1.39.75.12', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(214, 'Vortex_Efx', '4BCF4ADACBDD82A0F9BECD4F4E485031D757CC9DC50A8B68E7795DEBBCED615F9F19AC1268ADB809489235CBBC8F754ED43C5DD8ABE9A8840D951C14DB5826E8', '2023-10-17 18:41:37', '2023-10-17 18:41:37', '1.39.76.239', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(215, 'Vatt_Goku', '4AFBE1F86C210859BE2A5F2D89554CD99F4469162F519CE4DB082E4EBE7765EDDB35B86739E986E1BDC7A6D5199CC29385FB1539577A60692B0E438B4F6482D8', '2023-10-17 19:33:49', '2023-10-17 19:33:49', '103.184.238.40', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(216, 'Mka_Mathayi', '159BDE9324232872E9F7D1EC35C563121108965FBAAB682EB18774E4D9830286B06EAA2869D7C2A6548888C87E1FF7784F9C1CBD13025A73BB63810076A63F90', '2023-10-17 19:41:36', '2023-10-17 19:41:36', '103.161.144.103', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(217, 'Mr_Michael', '3F7623669303E4A12CDC51CBA3094957D95B5E6A331BDA41FD02207CB07B9F855EE4811BD6587878BB99D10AB98BC041E290CC0624EE718476416EAD773A4B39', '2023-10-21 11:18:22', '2023-10-23 10:32:54', '117.196.17.25', 0, 1, 14, 299, 0, 0, 0, -1830.13, -1881.55, 89.802, -1823.5, -1886.23, 89.283, 237.257, 0, 0, 13000, 52038, 17725, 1, 1, 54, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '692631', '5825', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1698472349, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 109, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 74, 103, 47, 84, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'sampgaming8921', -1, 1158391714625617940, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(218, 'Antony_Op', 'ACEA89E87D32CD36D4E924CA5A328EA44EC0E84B4F8BD7463BC4D36B2912CF3694A2213143085483A15F3BB0C751135E17D3439A369C06B8175387A41CAAAB49', '2023-11-15 13:53:43', '2023-11-15 13:53:43', '106.200.92.243', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
  `methveh` int(10) NOT NULL DEFAULT 0,
  `customobj` tinyint(10) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vehicles`
--

INSERT INTO `vehicles` (`id`, `ownerid`, `owner`, `modelid`, `price`, `tickets`, `locked`, `dlock`, `dlocked`, `plate`, `fuel`, `health`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `color1`, `color2`, `paintjob`, `interior`, `world`, `neon`, `neonenabled`, `trunk`, `gpsSystem`, `lockSystem`, `mod_1`, `mod_2`, `mod_3`, `mod_4`, `mod_5`, `mod_6`, `mod_7`, `mod_8`, `mod_9`, `mod_10`, `mod_11`, `mod_12`, `mod_13`, `mod_14`, `cash`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `weapon_1`, `weapon_2`, `weapon_3`, `ammo_1`, `ammo_2`, `ammo_3`, `gangid`, `factiontype`, `vippackage`, `job`, `respawndelay`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `registered`, `siren`, `rank`, `alarm`, `impounded`, `broken`, `burger`, `gascan`, `repairkit`, `water`, `milk`, `pizza`, `pistol`, `dirtycash`, `pistol_ammo`, `brake1`, `brake2`, `brake3`, `engineup`, `methveh`, `customobj`) VALUES
(1, 76, 'Ml_Mathen', 521, 0, 0, 0, 0, 0, 'None', 100, 976.721, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(2, 77, 'Mr_Dinkan', 521, 0, 0, 0, 0, 0, 'None', 48, 762.562, 2051.5, -1911.74, 13.143, 68.066, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 79, 'Lsd_Saleo', 521, 0, 0, 0, 0, 0, 'None', 87, 969.802, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 78, 'Sunny_Kuttan', 521, 0, 0, 0, 0, 0, 'None', 89, 998.002, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 81, 'Asg_Jokey', 521, 0, 0, 0, 0, 0, 'None', 97, 933, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6, 83, 'Asg_Loki', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 87, 'Devil_Dude', 521, 0, 429, 0, 0, 0, 'None', 21, 839, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(9, 82, 'Tony_Kuttan', 521, 0, 0, 0, 0, 0, 'None', 87, 925.037, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, 88, 'Henry_Fok', 521, 0, 328, 0, 0, 0, 'None', 90, 864.34, 1116.15, -1384.63, 13.341, 326.203, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(11, 80, 'Kotta_Damu', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, 90, 'Chucha_Xxx', 521, 0, 0, 0, 0, 0, 'None', 91, 954.973, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 92, 'Luttappi_Gm', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, 93, 'Noxi_Op', 521, 0, 0, 0, 0, 0, 'None', 46, 743.572, 267.154, 1382.66, 10.145, 144.687, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(16, 91, 'Chekuthan_Lazar', 521, 0, 213, 0, 0, 0, 'None', 86, 778.439, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(17, 94, 'Fafa_Zxz', 521, 0, 0, 0, 0, 0, 'None', 72, 789.746, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(37, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 100, 1000, 282.591, 1453.02, 11.609, 88.524, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(38, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 82, 977.442, 282.586, 1448.33, 11.607, 90.909, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(39, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 100, 1000, 282.48, 1457.72, 11.606, 86.263, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2188.41, -1979.97, 14.103, 278.589, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(41, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2191.92, -1979.12, 14.073, 278.561, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(42, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2193.04, -1979.24, 14.065, 114.957, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(43, 0, 'Nobody', 482, 0, 0, 0, 0, 0, 'None', 100, 1000, 1294.34, 322.404, 19.533, 68.783, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(44, 0, 'Nobody', 579, 0, 0, 0, 0, 0, 'None', 70, 983.447, 701.843, -1423.27, 13.744, 270.967, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(46, 0, 'Nobody', 522, 0, 0, 0, 0, 0, 'None', 77, 939.801, 698.976, -1431.69, 13.319, 298.308, 0, 3, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(47, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 94, 955.21, 1421.18, -1880.68, 13.053, 39.54, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(48, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 100, 989.416, 1565.71, -1630.51, 13.1, 89.459, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(49, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 82, 911.069, 1553.21, -1628.34, 13.104, 262.868, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(50, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 55, 1000, 1599.36, -1700.06, 5.613, 91.411, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(51, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 100, 1000, 1599.42, -1703.77, 5.612, 90.923, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(52, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 100, 1000, 1594.76, -1709.89, 5.613, 3.384, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(53, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 100, 1000, -715.766, -1007.12, 74.126, 295.31, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(54, 0, 'Nobody', 427, 0, 0, 0, 0, 0, 'None', 92, 1000, 1579.42, -1710.79, 6.022, 355.496, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(55, 0, 'Nobody', 427, 0, 0, 0, 0, 0, 'None', 93, 1000, 1574.17, -1709.57, 6.023, 5.724, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(56, 0, 'Nobody', 427, 0, 0, 0, 0, 0, 'None', 89, 986.575, 1570.35, -1709.62, 6.022, 1.512, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(57, 0, 'Nobody', 599, 0, 0, 0, 0, 0, 'None', 100, 1000, 1564.68, -1711.78, 6.079, 355.548, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(58, 0, 'Nobody', 599, 0, 0, 0, 0, 0, 'None', 100, 1000, 1559, -1710.16, 6.082, 352.226, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(59, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 100, 1000, -381.786, -1380.38, 22.925, 282.321, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(60, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 99, 1000, -380.195, -1377.12, 22.916, 276.71, -1, -1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(61, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 100, 1000, -382.832, -1374.43, 23.123, 275.951, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(62, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 100, 1000, -380.761, -1371.39, 23.084, 277.481, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(63, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 100, 1000, -383.407, -1368.98, 23.284, 277.532, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(64, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 50, 1000, 2097.87, -1792.82, 12.989, 88.842, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(65, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 57, 992.932, 2097.86, -1794.09, 12.989, 86.972, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(66, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 100, 1000, 2097.84, -1795.35, 12.988, 87.803, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(67, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 100, 1000, 2097.76, -1796.67, 12.988, 89.415, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(68, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 69, 981.96, 2097.79, -1798.19, 12.99, 86.41, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(69, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 92, 868.502, 2435.18, -2078.61, 13.613, 180.541, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(70, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 63, 1000, 2440.44, -2079.06, 13.615, 179.314, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(71, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 100, 1000, 2445.44, -2079.5, 13.613, 178.023, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(72, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 100, 1000, 2450.42, -2079.5, 13.615, 180, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(73, 0, 'Nobody', 414, 0, 0, 0, 0, 0, 'None', 93, 1000, 2455.87, -2079.44, 13.64, 175.477, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(74, 0, 'Nobody', 414, 0, 0, 0, 0, 0, 'None', 100, 1000, 2459.7, -2079.9, 13.621, 178.257, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(75, 0, 'Nobody', 414, 0, 0, 0, 0, 0, 'None', 100, 1000, 2429.17, -2105.32, 13.641, 270.137, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(76, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 100, 1000, 2429.36, -2107.68, 13.615, 272.129, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(77, 0, 'Nobody', 452, 0, 0, 0, 0, 0, 'None', 100, 1000, 192.712, -2017.23, -0.472, 184.888, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(78, 0, 'Nobody', 452, 0, 0, 0, 0, 0, 'None', 94, 930.635, 225.335, -2015.15, -0.51, 177.659, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(79, 0, 'Nobody', 452, 0, 0, 0, 0, 0, 'None', 97, 852.343, 219.645, -1996.6, -0.44, 273.775, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(80, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1753.06, -1863.78, 13.355, 182.018, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(81, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1759.25, -1863.61, 13.354, 180, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(82, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1765.5, -1863.68, 13.354, 178.509, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(83, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1770.26, -1863.58, 13.354, 179.342, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(84, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1755.58, -1846.79, 13.357, 178.158, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(85, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1758.94, -1846.96, 13.357, 180.492, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(86, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2170.78, -1977.67, 14.097, 272.483, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(87, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2167.93, -1981.62, 14.109, 273.922, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(88, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 91, 706.193, 2168.85, -1985.3, 14.094, 268.98, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(89, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2192.31, -1995.27, 14.093, 359.024, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(90, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2188.13, -1996.49, 14.098, 358.119, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(91, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 90, 974.044, 249.586, 1396.12, 11.605, 270.713, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(92, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 100, 1000, 248.653, 1420.59, 11.59, 269.788, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(93, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 100, 1000, 281.883, 1424.17, 11.173, 91.508, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(94, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 100, 1000, 281.623, 1440.02, 11.17, 88.778, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(95, 0, 'Nobody', 403, 0, 0, 0, 0, 0, 'None', 94, 1000, 250.892, 1371.78, 11.191, 270.878, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(96, 0, 'Nobody', 403, 0, 0, 0, 0, 0, 'None', 100, 1000, 248.143, 1445.38, 11.193, 271.58, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(97, 0, 'Nobody', 525, 0, 0, 0, 0, 0, 'None', 95, 1000, 1601.07, -1780.56, 13.336, 179.045, 226, 226, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(98, 0, 'Nobody', 525, 0, 0, 0, 0, 0, 'None', 100, 1000, 1607.67, -1781.75, 13.369, 180.323, 226, 226, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(99, 0, 'Nobody', 525, 0, 0, 0, 0, 0, 'None', 100, 596.851, 1612.84, -1783.16, 13.38, 177.7, 226, 226, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(100, 0, 'Nobody', 463, 0, 0, 0, 0, 0, 'None', 99, 1000, 1608.62, -1808.8, 13.001, 356.719, 226, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(101, 0, 'Nobody', 463, 0, 0, 0, 0, 0, 'None', 96, 998.974, 1614.67, -1807.74, 13.033, 357.175, 226, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(102, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 100, 1000, 282.363, 1426.33, 11.172, 95.017, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(103, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 100, 1000, 281.424, 1421.68, 11.158, 93.315, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(104, 96, 'Marshell_Menny', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(105, 99, 'Derry_Annan', 521, 0, 639, 0, 0, 0, 'None', 46, 617, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(106, 101, 'Mr_Parunth_Vasu', 521, 0, 0, 0, 0, 0, 'None', 23, 251, 1080.45, -1758.08, 12.954, 88.162, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(107, 103, 'Appu_Kuttan', 521, 0, 0, 0, 0, 0, 'None', 64, 850.082, 1208.29, -1336.67, 13.032, 355.607, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(108, 106, 'Suni_Mon', 521, 0, 957, 0, 0, 0, 'None', 0, 965, -372.589, -1444.05, 25.27, 192.312, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(109, 104, 'Sarak_Johny', 521, 0, 0, 0, 0, 0, 'None', 84, 978.581, 1229.97, -1294.62, 12.555, 178.968, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(110, 106, 'Suni_Mon', 509, 12000, 0, 0, 0, 0, 'None', 100, 889, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(111, 107, 'Chandra_Boss', 521, 0, 265, 0, 0, 0, 'None', 24, 801.319, 1107.21, -1384.93, 13.325, 322.641, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(112, 104, 'Sarak_Johny', 562, 100, 0, 0, 0, 0, 'None', 76, 338.059, 2032.19, 1467.15, 10.425, 208.04, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1078, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(113, 93, 'Noxi_Op', 562, 100, 777, 0, 0, 0, 'None', 55, 836, 1231.17, -1382.34, 12.853, 359.677, 0, 0, -1, 0, 0, 18649, 1, 3, 0, 0, 1146, 0, 1035, 1041, 0, 1010, 1037, 0, 0, 1087, 1172, 1148, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(114, 89, 'Tony_Joseph', 521, 0, 0, 0, 0, 0, 'None', 98, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(115, 91, 'Chekuthan_Lazar', 562, 100, 1212, 0, 0, 0, 'None', 78, 661.676, 1483.03, -1723.95, 13.007, 174.88, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(116, 109, 'Jerry_Op', 521, 0, 0, 0, 0, 0, 'None', 34, 819.507, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(117, 85, 'John_Christopher', 562, 100, 0, 1, 0, 0, '1', 100, 1000, 1094.81, -781.918, 106.802, 100.626, 0, 0, 0, 0, 0, 18652, 0, 3, 1, 1, 1147, 0, 1038, 1040, 0, 1010, 1037, 1077, 0, 1087, 1172, 1148, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(118, 111, 'Mr_Mack', 521, 0, 1244, 0, 0, 0, 'None', 0, 393.48, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(120, 112, 'Mr_Max', 521, 0, 0, 0, 0, 0, 'None', 75, 939.345, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(121, 97, 'Raju_Annan', 521, 0, 0, 0, 0, 0, 'None', 80, 833.515, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(122, 114, 'Tommy_Shelby', 521, 0, 0, 0, 0, 0, 'None', 82, 616.676, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(123, 86, 'Asg_Noah', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(124, 115, 'Edwin_Moses', 521, 0, 0, 0, 0, 0, 'None', 97, 985, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(125, 105, 'Odiyan_Manikya', 521, 0, 0, 0, 0, 0, 'None', 82, 824.013, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(126, 117, 'Sound_Toma', 521, 0, 0, 0, 0, 0, 'None', 93, 924.817, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(127, 116, 'Pothan_Vaava', 510, 1800, 0, 0, 0, 0, 'None', 100, 737.697, 2062.19, -1919.92, 13.12, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(128, 117, 'Sound_Toma', 510, 1800, 0, 0, 0, 0, 'None', 100, 901.714, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(129, 118, 'Parunth_Ak', 521, 0, 0, 0, 0, 0, 'None', 71, 471.186, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(130, 109, 'Jerry_Op', 510, 1800, 0, 0, 0, 0, 'None', 100, 452.992, -2118.94, -2037.64, 63.553, 247.575, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(131, 110, 'Micheal_Rayyapan', 521, 0, 103, 0, 0, 0, 'None', 55, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(132, 122, 'Pokkiri_Thomas', 521, 0, 0, 0, 0, 0, 'None', 94, 967.064, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(133, 88, 'Henry_Fok', 500, 0, 111, 0, 0, 0, 'None', 79, 785.689, 1325.18, -1379.32, 13.974, 358.409, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(134, 0, 'Nobody', 416, 0, 0, 0, 0, 0, 'None', 100, 1000, 1179.49, -1338.93, 13.964, 268.195, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(135, 0, 'Nobody', 416, 0, 0, 0, 0, 0, 'None', 97, 977.854, 1150.86, -1251.33, 14.863, 52.796, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(136, 0, 'Nobody', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 1183.5, -1330.52, 13.146, 275.589, 3, 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(137, 0, 'Nobody', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 1151.06, -1250.71, 14.338, 22.447, 3, 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(138, 1, 'Simon_Josh', 587, 700000, 829, 0, 0, 0, 'RJRYT', 25, 251, 2430.38, -2123.73, 13.272, 3.19, 1, 1, -1, 0, 0, 18649, 0, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(139, 117, 'Sound_Toma', 560, 0, 0, 1, 0, 0, 'None', 97, 869.806, 1175.67, -1342.28, 19.451, 191.936, 6, 6, 1, 0, 0, 18650, 1, 3, 1, 1, 1138, 0, 1032, 1027, 0, 1010, 1029, 1074, 0, 0, 1170, 1141, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(140, 117, 'Sound_Toma', 411, 0, 100, 0, 0, 0, 'None', 96, 1000, 1175.67, -1342.28, 19.451, 191.936, 1, 1, -1, 0, 0, 18652, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 1078, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(141, 85, 'John_Christopher', 492, 310000, 0, 1, 0, 0, '2255', 100, 1000, 1607.17, -1838.08, 13.286, 266.304, 1, 1, -1, 0, 0, 18652, 1, 3, 0, 1, 1000, 1004, 1006, 0, 0, 1010, 0, 1085, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(142, 126, 'Parunth_Dude', 521, 0, 0, 0, 0, 0, 'None', 27, 1000, 1488.98, -1737.27, 13.039, 120.474, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(143, 127, 'Aibel_Bejoy', 521, 0, 512, 0, 0, 0, 'None', 57, 355.925, 1233.94, -1306.04, 12.553, 104.973, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(144, 128, 'Sasuke_Uchiha', 521, 0, 0, 0, 0, 0, 'None', 87, 986.953, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(145, 131, 'Asg_Chandru', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(146, 133, 'Asg_Tony', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(147, 132, 'Asg_Usman', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(148, 134, 'Asg_Stalin', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(149, 138, 'Leo_Nardo', 521, 0, 0, 0, 0, 0, 'None', 75, 799.673, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(150, 116, 'Pothan_Vaava', 521, 0, 0, 0, 0, 0, 'None', 52, 762.787, 377.512, -2075.65, 7.4, 106.709, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(151, 123, 'Starlord_Ak', 521, 0, 322, 0, 0, 0, 'None', 91, 870.896, 1515.39, -1657.37, 12.892, 271.153, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(152, 142, 'Cv_Aman', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(153, 142, 'Cv_Aman', 579, 100, 0, 0, 0, 0, 'None', 96, 801.739, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(154, 143, 'Sarakk_Annan', 521, 0, 0, 0, 0, 0, 'None', 97, 992.355, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(155, 85, 'John_Christopher', 565, 100, 0, 1, 0, 0, '7', 100, 1000, 1460.17, -1719.32, 12.936, 0.922, 0, 0, 2, 0, 0, 18652, 1, 3, 0, 1, 1049, 0, 1053, 1052, 0, 1010, 1045, 1081, 0, 1087, 1152, 1150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(156, 147, 'Razz_Pq', 521, 0, 0, 0, 0, 0, 'None', 100, 994.796, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(157, 137, 'Zx_Menny', 521, 0, 104, 0, 0, 0, 'None', 70, 550.049, 713.503, -1424.91, 13.104, 350.095, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(158, 149, 'Steve_Vava', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(159, 150, 'Rexto_Annan', 521, 0, 220, 0, 0, 0, 'None', 30, 312.828, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(160, 107, 'Chandra_Boss', 481, 10000, 0, 0, 0, 0, 'None', 100, 737.637, -1809.58, -1642.19, 22.223, 248.944, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(161, 146, 'Subhiksha_Miri', 521, 0, 776, 0, 0, 0, 'None', 41, 718.838, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(162, 106, 'Suni_Mon', 500, 1210000, 1848, 0, 0, 0, 'None', 16, 251, 1236.12, -1375.39, 13.018, 159.59, 1, 1, -1, 0, 0, 18647, 0, 3, 0, 1, 0, 0, 0, 0, 0, 1009, 0, 1080, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(163, 101, 'Mr_Parunth_Vasu', 463, 180000, 423, 0, 0, 0, 'None', 64, 670, 1062.68, -1740.22, 13.006, 268.352, 1, 3, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(164, 127, 'Aibel_Bejoy', 565, 1800000, 424, 0, 0, 0, 'None', 56, 388.361, -1868.35, -1629.6, 21.634, 270.316, 1, 1, 0, 0, 0, 18651, 1, 3, 0, 1, 1049, 0, 1053, 1051, 0, 1010, 1046, 1077, 0, 1087, 1153, 1151, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(165, 139, 'Jake_Paul', 521, 0, 0, 0, 0, 0, 'None', 88, 972.166, 2103.31, -1809.94, 13.127, 256.95, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(166, 156, 'Sanju_Lal', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(167, 156, 'Sanju_Lal', 550, 0, 0, 0, 0, 0, 'None', 75, 305.166, 1610.29, -1789.85, 13.322, 82.38, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(168, 156, 'Sanju_Lal', 560, 0, 0, 0, 0, 0, 'None', 78, 882.184, 1462.78, -1717.48, 14.296, 82.38, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(169, 157, 'Blind_Kuttappan', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(170, 101, 'Mr_Parunth_Vasu', 554, 650000, 7373, 0, 0, 0, 'None', 92, 368.664, 2428.79, -2113.66, 13.531, 181.29, 6, 0, -1, 0, 0, 18650, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 0, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(171, 116, 'Pothan_Vaava', 413, 480000, 0, 0, 0, 0, 'None', 88, 742.626, 1613.26, -1825.91, 13.789, 265.188, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0),
(172, 160, 'Mr_Dommy', 521, 0, 214, 0, 0, 0, 'None', 92, 915.086, 0, 2, 0, 0, 3, 3, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(173, 162, 'Sarakk_Dany', 521, 0, 221, 0, 0, 0, 'None', 65, 820.315, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(174, 77, 'Mr_Dinkan', 587, 0, 433, 0, 0, 0, 'None', 79, 886.055, 1523.38, -2541.04, 17.351, 1, 1, 1, -1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(175, 2, 'Cruz_Annan', 587, 0, 1310, 0, 0, 0, 'None', 23, 741.488, 1313.94, 125.785, 20.81, 33.097, 3, 0, -1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 1078, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(177, 169, 'Tg_Sangi', 521, 0, 0, 0, 0, 0, 'None', 82, 942.27, -1825.38, -1670.52, 21.381, 272.646, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(178, 166, 'Ammukutty_Carlos', 521, 0, 0, 0, 0, 0, 'None', 40, 877.222, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(179, 168, 'Tg_Wolf', 521, 0, 1251, 0, 0, 0, 'None', 11, 462.215, 1292.18, -1273.34, 13.108, 277.741, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(180, 170, 'Pichathi_Shaji', 521, 0, 570, 0, 0, 0, 'None', 84, 794.162, 1461.56, -1022.54, 23.395, 93.403, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(182, 85, 'John_Christopher', 466, 300000, 0, 1, 0, 0, 'None', 100, 1000, 1443.7, -1698.77, 13.065, 270.312, 3, 0, -1, 0, 0, 18652, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 1078, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(184, 165, 'Chekuttan_vasu', 521, 0, 0, 0, 0, 0, 'None', 61, 853.807, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(185, 164, 'Chekuthan_Lazer', 521, 0, 201, 0, 0, 0, 'None', 84, 617.551, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(186, 172, 'Petter_Griffin', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `vehicles` (`id`, `ownerid`, `owner`, `modelid`, `price`, `tickets`, `locked`, `dlock`, `dlocked`, `plate`, `fuel`, `health`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `color1`, `color2`, `paintjob`, `interior`, `world`, `neon`, `neonenabled`, `trunk`, `gpsSystem`, `lockSystem`, `mod_1`, `mod_2`, `mod_3`, `mod_4`, `mod_5`, `mod_6`, `mod_7`, `mod_8`, `mod_9`, `mod_10`, `mod_11`, `mod_12`, `mod_13`, `mod_14`, `cash`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `weapon_1`, `weapon_2`, `weapon_3`, `ammo_1`, `ammo_2`, `ammo_3`, `gangid`, `factiontype`, `vippackage`, `job`, `respawndelay`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `registered`, `siren`, `rank`, `alarm`, `impounded`, `broken`, `burger`, `gascan`, `repairkit`, `water`, `milk`, `pizza`, `pistol`, `dirtycash`, `pistol_ammo`, `brake1`, `brake2`, `brake3`, `engineup`, `methveh`, `customobj`) VALUES
(187, 146, 'Subhiksha_Miri', 410, 320000, 208, 0, 0, 0, 'None', 83, 755.599, 557.867, -1283.98, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(188, 168, 'Tg_Wolf', 471, 320000, 0, 0, 0, 0, 'None', 73, 251, -1846.2, -1629.73, 21.275, 7.145, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(189, 173, 'John_Wick', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(190, 97, 'Raju_Annan', 541, 0, 1817, 0, 0, 0, 'JOKER', 62, 880.026, -2014.14, -291.507, 35.32, 71.249, 1, 1, -1, 0, 0, 18650, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1025, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(193, 174, 'Tg_Sanju', 521, 0, 203, 0, 0, 0, 'None', 87, 794, -1869.41, -1630.73, 21.343, 20.543, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(194, 175, 'Nozy_X', 521, 0, 500, 0, 0, 0, 'None', 0, 968.94, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(196, 77, 'Mr_Dinkan', 413, 0, 0, 0, 0, 0, 'None', 99, 988.453, -1379.99, -2281.13, 39.493, 333.762, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(197, 176, 'Tg_Charley', 413, 480000, 600, 0, 0, 0, 'None', 96, 667.979, -1058.59, -944.27, 83.806, 43.727, 226, 226, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0),
(203, 0, 'Nobody', 579, 0, 0, 0, 0, 0, 'None', 100, 974.743, 1310.52, 484.176, 19.836, 249.459, 233, 233, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(206, 0, 'Nobody', 522, 0, 0, 0, 0, 0, 'None', 100, 1000, -2085.34, -917.645, 32.176, 112.672, 233, 233, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(207, 0, 'Nobody', 482, 0, 0, 0, 0, 0, 'None', 99, 991.808, -2084.86, -918.831, 32.176, 145.885, 233, 233, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(208, 168, 'Tg_Wolf', 504, 0, 211, 0, 0, 0, 'None', 24, 619.597, 1240.57, -1372.22, 12.779, 36.178, 3, 0, -1, 0, 0, 18647, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 1025, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(211, 168, 'Tg_Wolf', 558, 0, 729, 0, 0, 0, 'None', 86, 992.622, -1335.33, -1669.67, 45.353, 43.657, 3, 0, 0, 0, 0, 18648, 1, 0, 0, 0, 1164, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(212, 180, 'TG_Mikey', 521, 0, 417, 0, 0, 0, 'None', 79, 681.088, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(213, 1, 'Simon_Josh', 565, 100, 616, 0, 0, 0, 'rjryt', 40, 776.111, 1183.32, -1127.1, 23.634, 178.739, 1, 1, 0, 0, 0, 18651, 1, 3, 1, 1, 1049, 0, 1053, 1051, 0, 1010, 1045, 1079, 0, 0, 1153, 1150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(214, 180, 'TG_Mikey', 558, 0, 109, 0, 0, 0, 'MIKEY', 99, 627.936, 1203.54, -1390.56, 12.787, 148.78, 2, 1, -1, 0, 0, 18652, 0, 3, 1, 1, 1164, 0, 1088, 1094, 0, 1010, 1089, 1080, 0, 1087, 1166, 1168, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(215, 180, 'TG_Mikey', 522, 0, 404, 0, 0, 0, 'MIKEY', 87, 711.559, 1231.13, -1378.91, 12.987, 110.074, 2, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(216, 180, 'TG_Mikey', 434, 0, 204, 0, 0, 0, 'MIKEY', 95, 825.956, 1231.8, -1376.83, 12.987, 6.554, 2, 1, -1, 0, 0, 18652, 0, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 1079, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(218, 176, 'Tg_Charley', 482, 500000, 1862, 0, 0, 0, 'None', 98, 897.061, 1666.62, -403.958, 35.663, 189.283, 6, 6, -1, 0, 0, 18650, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1010, 0, 1084, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(219, 182, 'Damu_Pp', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(220, 181, 'Dominic_Toretto', 521, 0, 0, 0, 0, 0, 'None', 89, 882.589, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(221, 164, 'Chekuthan_Lazer', 481, 10000, 0, 0, 0, 0, 'None', 100, 946, 552.818, -1284.13, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(222, 167, 'Tg_David', 560, 0, 214, 0, 0, 0, 'None', 63, 718.323, 29.491, -2027.28, 2.062, 218.945, 6, 6, 3, 0, 0, 18650, 1, 3, 1, 1, 1138, 0, 1033, 1030, 0, 1010, 0, 1073, 0, 1087, 1170, 1141, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(223, 167, 'Tg_David', 602, 0, 114, 0, 0, 0, 'None', 60, 699.364, -1292.6, -1800.21, -0.51, 17.642, 3, 3, -1, 0, 0, 18647, 0, 3, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(224, 167, 'Tg_David', 506, 0, 0, 0, 0, 0, 'None', 80, 776, 1112.67, -1384.05, 13.468, 40.497, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(225, 176, 'Tg_Charley', 587, 700000, 603, 0, 0, 0, 'None', 67, 942.77, 485.275, -1281.1, 15.145, 64.452, 3, 3, -1, 0, 0, 0, 0, 3, 0, 1, 0, 0, 0, 0, 0, 1010, 0, 0, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(226, 180, 'TG_Mikey', 562, 100, 322, 0, 0, 0, 'None', 84, 813.603, 1075.42, -1387.68, 13.508, 90.586, 0, 0, -1, 0, 0, 18647, 0, 3, 1, 1, 1147, 0, 0, 1041, 0, 1010, 1034, 1080, 0, 1087, 1172, 1148, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(227, 180, 'Tg_Mikey', 565, 100, 0, 0, 0, 0, 'None', 96, 951.057, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 18652, 0, 3, 1, 1, 1049, 0, 1054, 1051, 0, 1010, 1046, 1078, 0, 1087, 1153, 1150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(228, 180, 'Tg_Mikey', 561, 100, 0, 0, 0, 0, 'None', 96, 912.269, 1237.87, -1296.74, 12.782, 120.821, 0, 0, -1, 0, 0, 18650, 0, 3, 1, 1, 1060, 0, 0, 1062, 0, 1010, 1064, 1078, 0, 1087, 1155, 1154, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(235, 185, 'El_Jay', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(236, 87, 'Devil_Dude', 413, 480000, 302, 0, 0, 0, 'None', 81, 916.181, -1877.62, -1646.62, 21.829, 288.584, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(237, 167, 'Tg_David', 413, 480000, 0, 0, 0, 0, 'None', 90, 876.295, -1061.1, -935.802, 82.954, 110.226, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0),
(238, 184, 'Mufi_Annan', 521, 0, 100, 0, 0, 0, 'None', 8, 891, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(239, 178, 'Tg_Goku', 521, 0, 100, 0, 0, 0, 'None', 92, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(240, 186, 'Tva_Loki', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(242, 188, 'Dj_Bhai', 521, 0, 331, 0, 0, 0, 'None', 86, 934.441, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(243, 185, 'El_Jay', 510, 1800, 0, 0, 0, 0, 'None', 100, 1000, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(244, 2, 'Cruz_Annan', 405, 320000, 115, 1, 0, 0, 'None', 62, 838.695, 1651.09, -1903.61, 13.405, 53.225, 3, 0, -1, 0, 0, 0, 0, 3, 1, 1, 1001, 0, 0, 0, 0, 1010, 1018, 0, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(245, 2, 'Cruz_Annan', 561, 1250000, 0, 0, 0, 0, 'BOSS', 77, 825.618, 1136.03, -1084.19, 25.989, 265.946, 1, 1, 1, 0, 0, 18651, 1, 3, 1, 1, 1060, 0, 1061, 1062, 0, 1010, 1059, 1079, 0, 1087, 1155, 1154, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(246, 176, 'Tg_Charley', 576, 260000, 1754, 0, 0, 0, 'None', 97, 918.968, 1205.18, -1379.29, 13.277, 253.266, 1, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1010, 1135, 1083, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(250, 193, 'Itachi_Uchiha', 521, 0, 437, 0, 0, 0, 'None', 82, 561.294, 1100.38, -1370.89, 13.556, 84.686, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(251, 191, 'Mr_Malik', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(253, 176, 'Tg_Charley', 500, 1210000, 1683, 0, 0, 0, 'None', 87, 895.087, 1113.49, -1378.29, 14.385, 12.226, 226, 226, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1010, 0, 0, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(254, 194, 'Dagoja_Joel', 521, 0, 309, 0, 0, 0, 'None', 52, 873.4, 548.36, -1283.34, 16.82, 132.513, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(255, 193, 'Itachi_Uchiha', 509, 12000, 0, 0, 0, 0, 'None', 100, 999.51, 557.867, -1283.98, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(256, 196, 'Bilal_Ikka', 521, 0, 628, 0, 0, 0, 'None', 71, 251, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(258, 193, 'Itachi_Uchiha', 426, 420000, 1138, 0, 0, 0, 'None', 98, 907.557, 286.42, -1060.84, 60.062, 200.185, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 1003, 0, 1006, 0, 0, 1010, 0, 0, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(259, 176, 'Tg_Charley', 426, 420000, 957, 0, 0, 0, 'None', 94, 816.87, 1235.99, -1376.86, 12.65, 180, 182, 182, -1, 0, 0, 0, 0, 0, 0, 0, 1001, 0, 0, 0, 0, 1010, 0, 1097, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(260, 176, 'Tg_Charley', 554, 650000, 329, 0, 0, 0, 'None', 96, 946.142, 1187, -1329.67, 13.652, 37.398, 3, 3, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1010, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(262, 198, 'Theeppori_Akku', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(263, 201, 'Babu_Nambhothiri', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(264, 2, 'Cruz_Annan', 560, 0, 843, 0, 0, 0, 'None', 61, 1000, 1631.83, -1824.15, 13.196, 179.481, 0, 0, -1, 0, 0, 18652, 1, 3, 1, 1, 0, 0, 1032, 1030, 0, 1010, 1029, 1081, 0, 1087, 1170, 1141, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(265, 202, 'Starlord_Ak', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(266, 199, 'Kunnummal_Babu', 521, 0, 100, 0, 0, 0, 'None', 54, 883.797, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(267, 176, 'Tg_Charley', 561, 1250000, 1460, 0, 0, 0, 'None', 96, 873.524, 1464.37, -1729.73, 13.196, 86.204, 1, 1, 1, 0, 0, 18652, 0, 3, 1, 1, 1060, 0, 1061, 1062, 0, 1010, 1059, 1096, 0, 1087, 1157, 1156, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(268, 200, 'Jamie_Fox', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(270, 184, 'Mufi_Annan', 560, 0, 0, 0, 0, 0, 'None', 98, 1000, -2240.45, -1728.55, 480.135, 225.3, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(271, 204, 'Churali_Thankan', 521, 0, 537, 0, 0, 0, 'None', 45, 676.009, -2250.33, -1715.19, 479.686, 232.958, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(272, 203, 'Tg_Carlo', 521, 0, 0, 0, 0, 0, 'None', 39, 885.883, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(273, 165, 'Chekuttan_vasu', 510, 1800, 0, 0, 0, 0, 'None', 100, 622.271, 552.818, -1284.13, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(274, 206, 'Scene_Britto', 521, 0, 0, 0, 0, 0, 'None', 96, 956.998, 0, 2, 0, 0, 3, 3, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(275, 204, 'Churali_Thankan', 475, 320000, 326, 0, 0, 0, 'None', 73, 922.08, 557.867, -1283.98, 17.0007, 0, 0, 0, -1, 0, 0, 18652, 0, 3, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1077, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(276, 85, 'John_Christopher', 413, 480000, 0, 1, 0, 0, 'None', 100, 1000, 754.776, 381.313, 23.204, 1.35, 175, 175, -1, 0, 0, 0, 0, 3, 0, 1, 0, 0, 0, 0, 0, 1010, 0, 0, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0),
(277, 85, 'John_Christopher', 468, 150000, 0, 0, 0, 0, 'None', 100, 1000, 1100.75, -820.493, 86.614, 95.339, 182, 182, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(278, 85, 'John_Christopher', 579, 910000, 0, 1, 0, 0, '8055', 100, 1000, 557.867, -1283.98, 17.0007, 0, 3, 3, -1, 0, 0, 18652, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 1074, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(280, 176, 'Tg_Charley', 549, 500000, 416, 0, 0, 0, 'None', 55, 1000, 1316.32, -1383.79, 13.415, 1.604, 3, 3, -1, 0, 0, 18647, 0, 0, 0, 0, 1001, 1011, 0, 1017, 0, 1010, 1019, 0, 0, 1087, 0, 0, 1144, 1145, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(281, 193, 'Itachi_Uchiha', 587, 700000, 233, 0, 0, 0, 'None', 93, 818.218, 1051.06, -1146.52, 23.392, 255.628, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1010, 0, 1083, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(282, 207, 'Kunnummal_Suku', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(283, 164, 'Chekuthan_Lazer', 509, 12000, 0, 0, 0, 0, 'None', 100, 1000, 552.818, -1284.13, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(285, 101, 'Mr_Parunth_Vasu', 415, 0, 115, 0, 0, 0, 'None', 81, 426, 1062.53, -1746.12, 13.223, 269.46, 0, 0, -1, 0, 0, 18650, 1, 3, 1, 1, 1023, 0, 0, 1017, 0, 1010, 1018, 1080, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(287, 101, 'Mr_Parunth_Vasu', 562, 100, 101, 0, 0, 0, 'None', 75, 667.692, 1062.39, -1752.06, 13.069, 269.702, 79, 79, 3, 0, 0, 18648, 1, 3, 1, 1, 1146, 0, 1035, 1041, 0, 1010, 1034, 1080, 0, 1087, 1171, 1148, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(288, 101, 'Mr_Parunth_Vasu', 561, 100, 120, 0, 0, 0, 'None', 83, 707.301, 1062.41, -1775.57, 13.124, 269.526, 1, 1, 1, 0, 0, 18647, 1, 3, 1, 1, 1060, 0, 1061, 1063, 0, 1010, 1059, 1080, 0, 1087, 1155, 1154, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(289, 101, 'Mr_Parunth_Vasu', 500, 100, 0, 0, 0, 0, 'None', 87, 944.367, 1062.23, -1769.66, 13.412, 269.473, 0, 0, -1, 0, 0, 18647, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 1025, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(290, 101, 'Mr_Parunth_Vasu', 487, 0, 0, 0, 0, 0, 'None', 50, 756.23, 1081.31, -1769.76, 13.53, 89.511, 0, 3, -1, 0, 0, 18647, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(291, 101, 'Mr_Parunth_Vasu', 495, 0, 917, 0, 0, 0, 'None', 66, 781.377, 1062.35, -1763.79, 13.655, 269.694, 0, 226, -1, 0, 0, 18649, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 0, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(292, 85, 'John_Christopher', 477, 0, 100, 1, 0, 0, 'BOSS', 100, 1000, 1093.42, -782.546, 107.002, 100.025, 3, 3, -1, 0, 0, 18652, 0, 3, 1, 1, 0, 0, 1006, 0, 0, 0, 1018, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(293, 0, 'Nobody', 487, 0, 0, 0, 0, 0, 'None', 100, 1000, 719.027, -1464.04, 22.616, 2.829, 0, 3, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(294, 0, 'Nobody', 487, 0, 0, 0, 0, 0, 'None', 100, 895, -2085.93, -917.047, 32.414, 263.024, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(295, 0, 'Nobody', 495, 0, 0, 0, 0, 0, 'None', 100, 1000, -2079.05, -912.324, 32.414, 132.29, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(296, 0, 'Nobody', 495, 0, 0, 0, 0, 0, 'None', 100, 1000, 702.344, -1435.21, 13.789, 270.468, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(297, 106, 'Suni_Mon', 587, 700000, 0, 0, 0, 0, 'None', 93, 610.958, 1173.59, -1404.85, 13.038, 81.122, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(298, 103, 'Appu_Kuttan', 412, 310000, 0, 0, 0, 0, 'None', 95, 824.016, 552.818, -1284.13, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(299, 0, 'Nobody', 468, 0, 0, 0, 0, 0, 'None', 96, 824.147, 1607.76, -1808.58, 13.124, 357.823, 226, 226, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(300, 176, 'Tg_Charley', 550, 310000, 211, 0, 0, 0, 'None', 82, 807.281, 1108.6, -1372.9, 13.799, 84.535, 79, 79, -1, 0, 0, 0, 0, 3, 1, 1, 1001, 1004, 0, 0, 0, 1010, 0, 1082, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(301, 176, 'Tg_Charley', 479, 370000, 106, 0, 0, 0, 'None', 98, 830.332, 1458.96, -1868.94, 13.223, 196.232, 232, 232, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(302, 85, 'John_Christopher', 482, 500000, 0, 1, 0, 0, '123', 100, 1000, 557.867, -1283.98, 17.0007, 0, 3, 3, -1, 0, 0, 18652, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 0, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(303, 217, 'Mr_Michael', 521, 0, 0, 0, 0, 0, 'None', 57, 903.637, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(304, 85, 'John_Christopher', 474, 310000, 0, 1, 0, 0, '001', 100, 1000, 557.867, -1283.98, 17.0007, 0, 1, 1, -1, 0, 0, 18652, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 1083, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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

--
-- Dumping data for table `vendors`
--

INSERT INTO `vendors` (`vendorID`, `vendorModel`, `vendorPosX`, `vendorPosY`, `vendorPosZ`, `vendorInterior`, `vendorWorld`, `vendorAngle`) VALUES
(2, 1340, 380.22, -1906.06, 7.73594, 0, 0, 272),
(3, 1340, 683.418, -1594.27, 14.0075, 0, 0, 91),
(5, 1340, 1319.26, -1412.78, 13.4146, 0, 0, 92),
(6, 1340, 1335.19, -1303.02, 13.4469, 0, 0, 359),
(7, 1340, 1426.96, -1024.45, 23.7281, 0, 0, 262),
(8, 1340, 1532.59, -1028.87, 23.9047, 0, 0, 211),
(9, 1340, 1049.5, -1030.54, 31.9782, 0, 0, 269),
(10, 1340, 1031.43, -947.207, 42.5208, 0, 0, 279),
(11, 1340, 642.186, -1238.24, 17.8698, 0, 0, 182),
(12, 1340, 528.369, -1273.29, 16.2419, 0, 0, 127),
(13, 1340, 268.974, -1434.73, 13.6966, 0, 0, 124),
(14, 1340, 1736.14, -1861.67, 13.4772, 0, 0, 88),
(15, 1340, 2047.51, -1919.19, 13.4469, 0, 0, 3),
(16, 1340, 2276.74, -2266.27, 13.4469, 0, 0, 320),
(17, 1340, 1039.02, -1876.88, 13.2427, 0, 0, 359),
(18, 1340, 1183.16, -1334.4, 13.4807, 0, 0, 1),
(19, 1340, 1264.23, -1271.55, 13.4477, 0, 0, 275),
(20, 1340, 1262.91, -1563.66, 13.5012, 0, 0, 271),
(21, 1340, 1420.96, -1678.83, 13.4469, 0, 0, 2),
(22, 1340, 1529.61, -1740.17, 13.4469, 0, 0, 88),
(23, 1340, 1816.96, -1563.06, 13.4469, 0, 0, 352),
(24, 1340, 1931.18, -1786.19, 13.4469, 0, 0, 359);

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
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `bans`
--
ALTER TABLE `bans`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `businesses`
--
ALTER TABLE `businesses`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=147;

--
-- AUTO_INCREMENT for table `carstorage`
--
ALTER TABLE `carstorage`
  MODIFY `itemID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=304;

--
-- AUTO_INCREMENT for table `charges`
--
ALTER TABLE `charges`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `clothing`
--
ALTER TABLE `clothing`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `dropped`
--
ALTER TABLE `dropped`
  MODIFY `ID` int(12) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entrances`
--
ALTER TABLE `entrances`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=393;

--
-- AUTO_INCREMENT for table `factiongarage`
--
ALTER TABLE `factiongarage`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `factionlockers`
--
ALTER TABLE `factionlockers`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `flags`
--
ALTER TABLE `flags`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `furniture`
--
ALTER TABLE `furniture`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `ganggarage`
--
ALTER TABLE `ganggarage`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `garages`
--
ALTER TABLE `garages`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT for table `gasstation`
--
ALTER TABLE `gasstation`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `gates`
--
ALTER TABLE `gates`
  MODIFY `gateID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=198;

--
-- AUTO_INCREMENT for table `heists`
--
ALTER TABLE `heists`
  MODIFY `hID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `houses`
--
ALTER TABLE `houses`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `insta_msgs`
--
ALTER TABLE `insta_msgs`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=158;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `invID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2135;

--
-- AUTO_INCREMENT for table `jobgarage`
--
ALTER TABLE `jobgarage`
  MODIFY `id` tinyint(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `kills`
--
ALTER TABLE `kills`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=270;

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
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=287;

--
-- AUTO_INCREMENT for table `log_bans`
--
ALTER TABLE `log_bans`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `log_cheat`
--
ALTER TABLE `log_cheat`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=503;

--
-- AUTO_INCREMENT for table `log_contracts`
--
ALTER TABLE `log_contracts`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_faction`
--
ALTER TABLE `log_faction`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `log_gang`
--
ALTER TABLE `log_gang`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `log_give`
--
ALTER TABLE `log_give`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=318;

--
-- AUTO_INCREMENT for table `log_namechanges`
--
ALTER TABLE `log_namechanges`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `log_property`
--
ALTER TABLE `log_property`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=410;

--
-- AUTO_INCREMENT for table `log_punishments`
--
ALTER TABLE `log_punishments`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `log_referrals`
--
ALTER TABLE `log_referrals`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_vip`
--
ALTER TABLE `log_vip`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=185;

--
-- AUTO_INCREMENT for table `muthuklocker`
--
ALTER TABLE `muthuklocker`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `object`
--
ALTER TABLE `object`
  MODIFY `mobjID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `olx_ad`
--
ALTER TABLE `olx_ad`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `Phone`
--
ALTER TABLE `Phone`
  MODIFY `pID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT for table `phone_contacts`
--
ALTER TABLE `phone_contacts`
  MODIFY `contact_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `publicgarage`
--
ALTER TABLE `publicgarage`
  MODIFY `id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `server_info`
--
ALTER TABLE `server_info`
  MODIFY `id` int(6) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `shots`
--
ALTER TABLE `shots`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `speedcameras`
--
ALTER TABLE `speedcameras`
  MODIFY `speedID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `texts`
--
ALTER TABLE `texts`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `UsedVoucher`
--
ALTER TABLE `UsedVoucher`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `uid` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=219;

--
-- AUTO_INCREMENT for table `vehicles`
--
ALTER TABLE `vehicles`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=305;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `vendorID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
