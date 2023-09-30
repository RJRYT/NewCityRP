-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: in4.snhcloud.com
-- Generation Time: Sep 30, 2023 at 11:05 AM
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
(27, 'luttappi_gm', '49.15.91.151', 'Raju_Bhai', '2023-09-08 14:23:31', 'Boss parnju', 0);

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
(76, 1, 'Simon_Josh', 'Burger Shot', 'Welcome bro...', 4, 20000000, 101, 0, 1696010096, 1419.69, -1623.86, 13.547, -92.653, 363.328, -74.65, 1001.51, 315, 10, 3000076, 0, 0, 5301, 500, 0, NULL, 390, 215, 310, 199, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(78, 2, 'Cruz_Annan', 'Unamed Business', 'Welcome to the business!', 1, 500000000, 0, 0, 1694540529, 1368.57, -1279.94, 13.547, 92.332, 316.287, -169.647, 999.601, 0, 6, 3000078, 0, 0, 195000, 2038, 0, NULL, 30000, 30000, 30000, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(99, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 10000000, 0, 0, 1695458932, 1286.8, -1329.09, 13.555, 85.767, 204.386, -168.459, 1000.52, 0, 14, 3000099, 0, 0, 39250, 446, 0, NULL, 1000, 500, 800, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(103, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 5000000, 0, 0, 1695216551, 2423.03, -1761.06, 13.539, 80.331, 363.328, -74.65, 1001.51, 315, 10, 3000103, 0, 0, 11990, 476, 0, NULL, 720, 530, 423, 390, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(106, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 0, 20000000, 0, 0, 1695875202, 1133.46, -1370.1, 13.984, 171.274, -27.438, -57.611, 1003.55, 0, 6, 3000106, 0, 0, 1324000, 465, 0, NULL, 5000, 5000, 5000, 4000, 7000, 5000, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(107, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 15000000, 0, 0, 1695875208, 1125.99, -1370.03, 13.984, -171.208, 363.328, -74.65, 1001.51, 315, 10, 3000107, 0, 0, 150950, 0, 0, NULL, 250, 300, 150, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(111, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Gym. /buy to purchase a fighting style.', 3, 5000000, 0, 0, 1695875214, 1073.23, -1384.87, 13.87, 132.111, 773.78, -78.258, 1000.66, 0, 7, 3000111, 0, 0, 60000, 500, 0, NULL, 10000, 10000, 10000, 10000, 10000, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(112, 2, 'Cruz_Annan', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 1000000, 0, 0, 1695926492, 982.449, -1418.34, 13.502, 6.723, 204.386, -168.459, 1000.52, 0, 14, 3000112, 0, 0, 1, 468, 0, 0, 2500, 2000, 1500, 1200, 1250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(113, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 15000000, 0, 0, 1695875227, 928.517, -1352.89, 13.344, 90.637, 363.328, -74.65, 1001.51, 315, 10, 3000113, 0, 0, 158000, 46, 0, NULL, 500, 500, 250, 250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(114, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Club/Bar (500 Products left). Type /buy to purchase from this business.', 5, 5000000, 0, 0, 1695875234, 1022.45, -1121.42, 23.865, 169.787, 6.016, -31.035, 1003.55, 0, 10, 3000114, 0, 0, 0, 70, 0, NULL, 500, 638, 466, 277, 977, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(115, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 0, 17500000, 0, 0, 1695875239, 1000.58, -919.821, 42.328, 98.89, -27.438, -57.611, 1003.55, 0, 6, 3000115, 0, 0, 0, 500, 0, NULL, 10000, 5000, 2500, 3000, 5000, 6000, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(119, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 10000000, 0, 0, 1695875244, 1199.32, -918.629, 43.127, -172.362, 363.328, -74.65, 1001.51, 315, 10, 3000119, 0, 0, 82100, 182, 0, NULL, 300, 250, 300, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(130, 0, 'Nobody', 'Tool Shop', 'Welcome To Youtools', 7, 5000000, 250, 0, 1696009219, 1104.78, -1370.06, 13.984, 11.427, 6.016, -31.035, 1003.55, 0, 10, 3000130, 0, 0, 25000, 457, 0, 0, 3500, 2500, 4000, 5000, 3000, 1500, 1500, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(133, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Club/Bar (500 Products left). Type /buy to purchase from this business.', 5, 2000000, 0, 0, 1695875260, 816.327, -1386.09, 13.597, -5.64, 501.869, -68.005, 998.758, 179.612, 11, 3000133, 0, 0, 7000, 113, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(135, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 3000000, 0, 0, 1695875266, 377.262, -1638, 32.891, -10.593, 204.386, -168.459, 1000.52, 0, 14, 3000135, 0, 0, 0, 230, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(136, 0, 'Nobody', 'Unamed Business', '', 7, 5000000, 0, 0, 1695875273, 822.742, -1756.78, 13.655, -69.25, 6.016, -31.035, 1003.55, 0, 10, 3000136, 0, 0, 7000, 333, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(137, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 0, 4000000, 0, 0, 1695875280, 1070.84, -1868.35, 13.547, -88.674, -27.438, -57.611, 1003.55, 0, 6, 3000137, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(138, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 5000000, 0, 0, 0, 1568.03, -1898.01, 13.561, 152.149, 363.328, -74.65, 1001.51, 315, 10, 3000138, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(139, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 3000000, 0, 0, 0, 2244.5, -1665.6, 15.477, 152.486, 204.386, -168.459, 1000.52, 0, 14, 3000139, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(140, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Resturant (500 Products left). Type /buy to purchase from this business.', 4, 5000000, 0, 0, 0, 2354.56, -1511.54, 24, -70.879, 363.328, -74.65, 1001.51, 315, 10, 3000140, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(141, 0, 'Nobody', 'Unamed Business', '', 7, 5000000, 0, 0, 1695875331, 1852.31, -1110.67, 23.828, 72.345, 6.016, -31.035, 1003.55, 0, 10, 3000141, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(142, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Club/Bar (500 Products left). Type /buy to purchase from this business.', 5, 2000000, 0, 0, 1695875358, 279.74, -1435.35, 13.982, -173.917, 501.869, -68.005, 998.758, 179.612, 11, 3000142, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(143, 0, 'Nobody', 'Unamed Business', '', 4, 5000000, 0, 1, 0, -154.17, -1912.29, 2.067, 96.371, 363.328, -74.65, 1001.51, 315, 10, 3000143, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(144, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} 7/11 (500 Products left). Type /buy to purchase from this business.', 0, 4000000, 0, 0, 0, 1833.78, -1842.59, 13.578, -104.62, -27.438, -57.611, 1003.55, 0, 6, 3000144, 0, 0, 0, 500, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(145, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 2, 3000000, 0, 0, 0, 499.624, -1360.67, 16.369, 140.531, 204.386, -168.459, 1000.52, 0, 14, 3000145, 0, 0, 4000, 496, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(146, 0, 'Nobody', 'Unamed Business', 'Welcome to {FFFFFF}Nobody\'s{32CD32} Clothing Line (500 Products left). Type /buy to purchase from this business.', 4, 3000000, 0, 0, 0, 1352.31, -1759.25, 13.508, -175.489, 363.328, -74.65, 1001.51, 315, 10, 3000146, 0, 0, 20000, 480, 0, NULL, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(141, 7, 'M4', 356, 25),
(141, 8, 'Shotgun', 349, 26),
(141, 9, 'PainKillers', 1241, 30),
(141, 10, 'First Aid', 11738, 30),
(141, 11, 'Pachila', 1578, 590),
(141, 12, 'Pachila Seeds', 2328, 450),
(141, 13, 'Repair Kit', 920, 450),
(117, 15, 'Repair Kit', 920, 10),
(141, 18, 'Crack', 2891, 185),
(141, 25, 'Materials', 1279, 111000),
(140, 42, 'Pachila Seeds', 2328, 45),
(139, 43, 'Pachila Seeds', 2328, 45),
(141, 44, 'Magazine', 2039, 120),
(182, 57, 'milk', 19569, 100),
(182, 58, 'Whiskey', 1512, 160),
(182, 59, 'Beer', 1544, 160),
(182, 60, 'Wine', 1517, 80),
(182, 61, 'Sprunk', 1546, 120),
(182, 70, 'Pachila Seeds', 2328, 10),
(182, 71, 'baking soda', 19573, 2),
(182, 72, 'Diamond', 1559, 1),
(141, 73, 'white money', 1212, 7440000),
(141, 75, 'Sniper', 358, 1);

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
(1, 176, 'Henry_Fok', '2023-09-29 23:06:21', '1');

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
(14, 87, 'Orange fedora', 18972, 2, 1, 0.1, 0.037, -0.012, 87.7, 95.5, 0, 0.857, 1.065, 0.978),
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
(33, 176, 'Checkered shades', 19014, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(321, 0, NULL, '...', 1239, 1, 3, 1752.57, -1894.11, 13.553, -95.37, 246.069, 108.984, 1002.78, 80.788, 10, 4000321, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 0, -256),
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
(375, 21, 'Cruz_Annan', 'boss secondhand shop call 2255', 1239, 0, 3, 2568.48, 1416.31, 11.07, -90.209, 0, 0, 0, 0, 0, 4000375, 0, 0, 7, 0, 0, 0, 0, 'None', 1, -1, -256),
(376, 0, NULL, 'PEAKY BLINDERS [ CLUB ]', 1239, 0, 3, -1330.98, 476.04, 7.188, 126.148, 0, 0, 0, 0, 0, 4000376, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 23, -256),
(377, 0, NULL, 'VIP LOUNGE', 19133, 1, 3, 1726.78, -1636.76, 20.217, 0.313, 975.32, -8.705, 1001.15, 64.958, 3, 4000377, 0, 0, 0, 0, 1, 0, 1, 'None', 1, 44, -256),
(384, 0, NULL, 'EMPLOYMENT OFFICE ', 1239, 0, 3, 1289.15, -1271.52, 13.54, -174.728, 1285.81, -1270.22, 13.594, 157.768, 0, 4000384, 0, 0, 0, 0, 0, 0, 0, 'None', 1, 56, -256),
(387, 0, NULL, 'Hall', 1239, 0, 3, 1788.95, -1384.34, 15.758, -97.185, 1489.69, -1263.24, 113.806, 167.185, 1, 4000387, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(389, 0, NULL, 'TVA', 1239, 0, 3, 725.602, -1440.45, 13.532, -177.526, 1260.65, -785.72, 1091.91, 71.308, 5, 4000389, 0, 0, 0, 0, 0, 0, 0, 'None', 1, -1, -256),
(390, 0, NULL, 'TG GH', 1239, 0, 3, -2072.05, -859.832, 32.184, 91.485, 887.729, 1918.29, -88.974, 97.896, 2, 4000390, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256),
(391, 97, 'Raju_Annan', 'Raju Builders', 19300, 0, 3, 1286.81, -1308.28, 13.55, -95.014, -2158.47, 643.141, 1052.38, 189.48, 1, 4000391, 0, 0, 0, 0, 0, 0, 1, 'None', 1, 0, -256);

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
(12, 3, -211.721, 1297.55, 1507.67, 18, 0, 1239, 1, 1, 1, '0', 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 100, 50, 0, 0, 850, 1000, 1500, 2500, 3500, 5000, 0, 0, 0);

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
(5, 0, 'Trainee ');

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
(1, 'NCRP POLICE DEPARTMENT', 'Ncrp Police', 'No-one', 1, 1044480, 7, 934.969, 1280.76, 7.726, 0, 0, 3, 2331.15, 94.79, 1502, 0, 5000, 0, 0, 61511),
(2, 'NCRP MEDICAL DEPARTMENT', 'Ncrp Medic', 'No-one', 2, -1727426560, 6, 1541.68, -1675.15, 13.553, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 'NCRP NEWS', 'Ncrp News', 'No-one', 3, 10066176, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 'NCRP MECHANIC SERVICE', 'Ncrp Mech', 'No-one', 7, 16711680, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 'NCRP GOVERNMENT', 'Ncrp Govt', 'No-one', 4, -65536, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(5, 1, 164);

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
(9, 2, -2083.56, -917.127, 32.176, 108.469, -2065.33, -898.573, 32.184, 241.991);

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
(2, 5, 'COLEADER');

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
(1, 'TVA', 'None', 'Mr_Parunth_Vasu', -16777216, 0, 1, 82, 10, 1274.42, -801.136, 1089.93, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1),
(2, 'TG', 'None', 'None', -1727987968, 0, 1, 159, 10, 882.913, 1897.66, -93.899, 2, 4000390, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1);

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
(1, 1, 186);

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
(1, 1004.13, -940.171, 42.18, 174.817, 5000, 70, 0, 0, 0, 0, 0, 138641, 'Mr_Parunth_Vasu', 101),
(3, 617.289, -1510.88, 14.954, 139.461, 5000, 150, 0, 0, 0, 0, 0, 422, 'Simon_Josh', 1),
(4, 1944.5, -1772.27, 13.391, 186.085, 5000, 88, 0, 0, 0, 0, 0, 55, 'The State', 0),
(5, 611.858, 1694.68, 6.561, 310.429, 5000, 110, 0, 0, 0, 0, 0, 549, 'The State', 0),
(6, -1605.53, -2714.39, 48.104, 152.511, 4905, 80, 0, 0, 0, 0, 0, 7610, 'The State', 0),
(7, -92.041, -1169.73, 2.008, 152.511, 4989, 90, 0, 0, 0, 0, 0, 1000, 'The State', 0),
(8, -131.246, -1927.18, 1.591, 93.958, 2713, 82, 0, 0, 0, 0, 0, 23544, 'The State', 0);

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
(169, 989, 3, 0, 1328.36, 294.235, 20.4545, 0, 0, 82.8143, 0, 0, 1328.36, 294.235, 17.1046, 0, 0, 82.8143, -1, -1, '1', 5),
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
(2, 97, 'Raju_Annan', 14, 20000, 0, 0, 1, 1694938214, 1179.89, -1260.97, 18.898, -79.01, 2259.38, -1136, 1050.64, 265.401, 10, 1000002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 111, 'Mr_Mack', 1, 22000, 0, 0, 0, 1694268457, 1187.44, -1261.03, 18.898, 81.617, 1434.08, -1832.79, 1313.56, 270, 2, 1000003, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 85, 'John_Christopher', 2, 23000, 0, 0, 0, 1694887518, 1179.82, -1254.7, 18.898, -97.774, 2259.76, -1135.88, 1050.63, 270, 10, 1000004, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 101, 'Mr_Parunth_Vasu', 3, 24000, 0, 0, 0, 1694948512, 1187.36, -1254.54, 18.898, 87.807, 2008.83, -1698.85, 1165.7, 90, 8, 1000005, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 23, 'Black_Venom', 18, 1, 0, 0, 1, 1680891112, 1497.07, -687.894, 95.563, 176.643, 1298.87, -796.205, 1084.01, 0, 5, 1000007, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 1, 'Simon_Josh', 7, 820000, 1500, 5, 1, 1695879826, 1174.31, -1124.4, 24.084, -110.32, 828.632, -1014, 799.966, 270, 3, 1000008, 0, 0, 1000000, 250, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, 0, 'Nobody', 6, 800000, 0, 0, 0, 0, 1242.27, -1099.45, 27.977, 78.667, 1178.34, -419.083, 1234.7, 180, 9, 1000010, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(11, 0, 'Nobody', 8, 850000, 0, 0, 0, 1695458988, 1241.95, -1076.6, 31.555, 68.817, 1320.11, -167.617, 1088.07, 90, 5, 1000011, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, 0, 'Nobody', 7, 820000, 0, 0, 0, 0, 1141.81, -1070.11, 31.766, 90.009, 828.632, -1014, 799.966, 270, 3, 1000012, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(13, 0, 'Nobody', 6, 800000, 0, 0, 0, 0, 1142.13, -1092.8, 28.188, 75.479, 1178.34, -419.083, 1234.7, 180, 9, 1000013, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 0, 'Nobody', 8, 850000, 0, 0, 0, 0, 1103.41, -1092.49, 28.469, -101.305, 1320.11, -167.617, 1088.07, 90, 5, 1000014, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, 0, 'Nobody', 7, 820000, 0, 0, 0, 0, 1103.4, -1069.2, 31.89, -112.01, 828.632, -1014, 799.966, 270, 3, 1000015, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(77, 168, 'Tg Wolf', 'hloo  up down righ left where iam i find me heheee', '2023-09-29');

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
(87, 22, 'white money', 1212, 45117),
(87, 23, 'Portable Radio', 18868, 1),
(87, 24, 'Camera', 367, 1),
(82, 25, 'white money', 1212, 78601),
(82, 26, 'Portable Radio', 18868, 1),
(88, 27, 'white money', 1212, 144356),
(88, 28, 'Portable Radio', 18868, 1),
(82, 30, 'Driving License', 1581, 1),
(80, 31, 'white money', 1212, 100000),
(90, 34, 'white money', 1212, 132201),
(90, 35, 'Cigars', 19897, 10),
(90, 36, 'Portable Radio', 18868, 1),
(92, 40, 'white money', 1212, 170000),
(93, 41, 'white money', 1212, 148006),
(91, 42, 'white money', 1212, 46839),
(94, 43, 'white money', 1212, 138193),
(96, 46, 'white money', 1212, 149721),
(96, 47, 'Portable Radio', 18868, 1),
(103, 51, 'white money', 1212, 2604),
(103, 52, 'rope', 19469, 2),
(104, 53, 'white money', 1212, 102166),
(101, 54, 'Portable Radio', 18868, 1),
(101, 55, 'Music Player', 2103, 1),
(103, 58, 'Driving License', 1581, 1),
(89, 60, 'white money', 1212, 170000),
(104, 61, 'Music Player', 2103, 1),
(104, 62, 'Portable Radio', 18868, 1),
(103, 63, 'Fuel Can', 1650, 24),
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
(85, 92, 'First Aid', 11738, 1),
(112, 93, 'white money', 1212, 146981),
(112, 94, 'Portable Radio', 18868, 1),
(112, 95, 'Cigars', 19897, 10),
(103, 99, 'M4', 356, 1),
(114, 105, 'white money', 1212, 86981),
(115, 107, 'white money', 1212, 2036),
(86, 108, 'white money', 1212, 138621),
(111, 110, 'Repair Kit', 920, 4),
(111, 111, 'Ephedrine', 19897, 50),
(111, 112, 'Pachila Seeds', 2328, 80),
(111, 113, 'Driving License', 1581, 1),
(117, 115, 'white money', 1212, 3262),
(111, 116, 'water', 1484, 5),
(111, 117, 'burger', 2703, 10),
(111, 118, 'pizza', 2702, 20),
(111, 119, 'milk', 19569, 10),
(116, 120, 'white money', 1212, 199053),
(105, 121, 'white money', 1212, 85851),
(85, 124, 'Spray Can', 365, 29),
(116, 131, 'Music Player', 2103, 1),
(111, 134, 'Fuel Can', 1650, 61),
(77, 136, 'First Aid', 11738, 7),
(118, 141, 'white money', 1212, 62401),
(118, 142, 'Portable Radio', 18868, 1),
(99, 143, 'Driving License', 1581, 1),
(116, 144, 'Driving License', 1581, 1),
(77, 147, 'Music Player', 2103, 1),
(77, 148, 'Driving License', 1581, 1),
(1, 150, 'Repair Kit', 920, 9),
(110, 151, 'white money', 1212, 160000),
(110, 152, 'Portable Radio', 18868, 1),
(122, 153, 'white money', 1212, 36481),
(87, 156, 'pizza', 2702, 7),
(87, 157, 'milk', 19569, 12),
(116, 164, 'First Aid', 11738, 2),
(117, 165, 'burger', 2703, 18),
(117, 166, 'pizza', 2702, 14),
(117, 167, 'milk', 19569, 14),
(1, 169, 'Fuel Can', 1650, 40),
(117, 173, 'Driving License', 1581, 1),
(123, 174, 'white money', 1212, 142077),
(103, 177, 'Portable Radio', 18868, 1),
(122, 178, 'Mask', 11704, 1),
(122, 179, 'Repair Kit', 920, 1),
(103, 180, 'Mask', 11704, 1),
(103, 181, 'Repair Kit', 920, 8),
(103, 182, 'water', 1484, 15),
(103, 183, 'burger', 2703, 18),
(122, 188, 'Driving License', 1581, 1),
(114, 189, 'Repair Kit', 920, 1),
(114, 190, 'Mask', 11704, 1),
(109, 191, 'Driving License', 1581, 1),
(122, 192, 'First Aid', 11738, 6),
(122, 193, 'PainKillers', 1241, 5),
(109, 197, 'Mask', 11704, 1),
(95, 199, 'white money', 1212, 54721),
(125, 200, 'white money', 1212, 64730),
(117, 201, 'Repair Kit', 920, 1),
(122, 209, 'M4', 356, 1),
(122, 211, 'NiteStick', 334, 1),
(101, 214, 'First Aid', 11738, 4),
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
(85, 310, 'Fuel Can', 1650, 4),
(85, 339, 'Driving License', 1581, 2),
(85, 345, 'Mask', 11704, 1),
(99, 350, 'Fuel Can', 1650, 1),
(138, 362, 'white money', 1212, 32465),
(2, 364, 'First Aid', 11738, 4),
(85, 366, 'pizza', 2702, 10),
(85, 368, 'burger', 2703, 5),
(142, 371, 'white money', 1212, 152171),
(142, 372, 'Cigars', 19897, 9),
(143, 373, 'white money', 1212, 159681),
(85, 375, 'PainKillers', 1241, 10),
(147, 379, 'white money', 1212, 32171),
(147, 380, 'Cigars', 19897, 9),
(147, 381, 'Portable Radio', 18868, 1),
(2, 382, 'Cigars', 19897, 8),
(137, 398, 'white money', 1212, 172006),
(137, 399, 'Mask', 11704, 1),
(149, 413, 'white money', 1212, 99900),
(150, 415, 'white money', 1212, 142621),
(150, 417, 'Portable Radio', 18868, 1),
(99, 421, 'Diamond', 1559, 1),
(107, 423, 'Mask', 11704, 1),
(99, 438, 'PainKillers', 1241, 1),
(146, 447, 'white money', 1212, 56826),
(2, 449, 'Pachila Seeds', 2328, 30),
(2, 456, 'Portable Radio', 18868, 2),
(77, 459, 'Portable Radio', 18868, 1),
(1, 461, 'Boombox', 2226, 1),
(87, 462, 'Shotgun', 349, 1),
(87, 464, 'BaseBall Bat', 336, 1),
(87, 465, 'Tec-9', 372, 1),
(115, 467, 'burger', 2703, 3),
(115, 469, 'water', 1484, 4),
(107, 472, 'Repair Kit', 920, 1),
(106, 473, 'Mask', 11704, 1),
(107, 475, 'white money', 1212, 6500),
(1, 477, 'white money', 1212, 777432),
(99, 483, 'Spray Can', 365, 3),
(103, 485, 'Diamond', 1559, 1),
(139, 488, 'white money', 1212, 146621),
(117, 492, 'Ephedrine', 19897, 50),
(117, 493, 'Music Player', 2103, 1),
(1, 494, 'Water', 2958, 9),
(117, 500, 'Pachila', 1578, 7),
(156, 511, 'white money', 1212, 110451),
(97, 512, 'white money', 1212, 190385),
(97, 513, 'Driving License', 1581, 1),
(157, 514, 'white money', 1212, 79731),
(157, 515, 'Portable Radio', 18868, 1),
(146, 525, 'Portable Radio', 18868, 1),
(146, 527, 'Music Player', 2103, 1),
(103, 533, 'Magazine', 2358, 4),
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
(2, 555, 'Black Money', 1550, 30100),
(1, 557, 'Wine', 1517, 5),
(97, 558, 'water', 1484, 20),
(97, 559, 'Whiskey', 1512, 20),
(97, 560, 'Beer', 1544, 18),
(97, 561, 'Wine', 1517, 15),
(87, 568, 'Sprunk', 13562, 1),
(85, 577, 'milk', 19569, 12),
(85, 578, 'water', 1484, 12),
(85, 611, 'Whiskey', 1512, 3),
(1, 614, 'Opium', 19896, 29),
(127, 624, 'burger', 2703, 10),
(127, 625, 'Repair Kit', 920, 2),
(127, 626, 'pizza', 2702, 7),
(127, 627, 'water', 1484, 14),
(127, 628, 'muriatic acid', 1644, 2),
(127, 629, 'First Aid', 11738, 3),
(127, 630, 'milk', 19569, 11),
(127, 631, 'Fuel Can', 1650, 58),
(127, 632, 'Diamond', 1559, 3),
(127, 633, 'white money', 1212, 105189),
(160, 635, 'white money', 1212, 152181),
(160, 636, 'Portable Radio', 18868, 1),
(123, 645, 'Driving License', 1581, 1),
(106, 646, 'white money', 1212, 3701),
(2, 648, 'Pachila', 1578, 116),
(162, 652, 'white money', 1212, 99850),
(111, 654, 'Mask', 11704, 1),
(77, 655, 'white money', 1212, 63600),
(77, 658, 'Spray Can', 365, 2),
(168, 659, 'white money', 1212, 3059),
(167, 660, 'white money', 1212, 8763),
(167, 661, 'burger', 2703, 13),
(169, 663, 'white money', 1212, 154621),
(169, 664, 'Portable Radio', 18868, 1),
(166, 665, 'white money', 1212, 75071),
(77, 666, 'Repair Kit', 920, 1),
(167, 667, 'Driving License', 1581, 1),
(167, 670, 'Cigars', 19897, 8),
(168, 672, 'Portable Radio', 18868, 1),
(168, 673, 'pizza', 2702, 10),
(168, 674, 'milk', 19569, 16),
(170, 675, 'white money', 1212, 164401),
(165, 681, 'white money', 1212, 77180),
(164, 682, 'white money', 1212, 165142),
(93, 683, 'First Aid', 11738, 9),
(93, 684, 'MP5', 353, 2),
(93, 685, 'NiteStick', 334, 1),
(93, 688, 'M4', 356, 1),
(172, 692, 'white money', 1212, 99950),
(168, 693, 'Diamond', 1559, 3),
(85, 694, 'Repair Kit', 920, 63),
(2, 696, 'M4', 356, 1),
(167, 704, 'Diamond', 1559, 2),
(101, 706, 'milk', 19569, 10),
(166, 710, 'Portable Radio', 18868, 1),
(166, 711, 'rope', 19469, 2),
(166, 712, 'Mask', 11704, 1),
(166, 713, 'Repair Kit', 920, 1),
(166, 714, 'Driving License', 1581, 1),
(173, 716, 'white money', 1212, 71002),
(2, 717, 'white money', 1212, 3463899),
(173, 718, 'Cigars', 19897, 10),
(173, 719, 'burger', 2703, 12),
(173, 720, 'water', 1484, 12),
(174, 721, 'white money', 1212, 117351),
(176, 728, 'burger', 2703, 4),
(176, 729, 'water', 1484, 4),
(176, 732, 'Driving License', 1581, 1),
(176, 734, 'Diamond', 1559, 3),
(99, 737, 'milk', 19569, 6),
(164, 739, 'Driving License', 1581, 1),
(165, 740, 'Driving License', 1581, 1),
(164, 741, 'Fuel Can', 1650, 2),
(97, 743, 'Fuel Can', 1650, 1),
(167, 745, 'water', 1484, 9),
(174, 746, 'Driving License', 1581, 1),
(168, 747, 'Driving License', 1581, 1),
(175, 748, 'white money', 1212, 169950),
(174, 750, 'Diamond', 1559, 1),
(97, 755, 'burger', 2703, 1),
(97, 770, 'MP5', 353, 2),
(97, 771, 'NiteStick', 334, 1),
(168, 783, 'First Aid', 11738, 4),
(2, 784, 'muriatic acid', 1644, 4),
(2, 785, 'meth', 3027, 6),
(2, 786, 'Ephedrine', 19897, 1),
(2, 787, 'baking soda', 19573, 1),
(2, 788, 'NiteStick', 334, 1),
(176, 791, 'First Aid', 11738, 1),
(176, 794, 'Mask', 11704, 1),
(176, 803, 'Fuel Can', 1650, 1),
(176, 804, 'Pachila', 1578, 64),
(85, 808, 'Music Player', 2103, 1),
(1, 820, 'Cigars', 19897, 9),
(1, 821, 'AK-47', 355, 1),
(1, 824, 'Magazine', 2039, 495),
(176, 827, 'pizza', 2702, 3),
(168, 828, 'burger', 2703, 5),
(2, 839, 'Mask', 11704, 1),
(97, 840, 'Portable Radio', 18868, 1),
(1, 844, 'MP5', 353, 1),
(1, 845, 'M4', 356, 1),
(88, 852, 'Driving License', 1581, 1),
(88, 853, 'Magazine', 2039, 14),
(88, 854, 'M4', 356, 2),
(167, 857, 'Mask', 11704, 1),
(167, 858, 'Repair Kit', 920, 2),
(85, 859, 'Magazine', 2039, 0),
(167, 860, 'Magazine', 2039, 0),
(168, 861, 'Mask', 11704, 1),
(85, 863, 'white money', 1212, 3603),
(97, 865, 'M4', 356, 1),
(176, 866, 'Shotgun', 349, 1),
(176, 867, 'Magazine', 2039, 1),
(77, 869, 'Magazine', 2039, 20),
(168, 873, 'Magazine', 2039, 0),
(97, 874, 'Magazine', 2039, 2),
(1, 875, 'Black Money', 1550, 3300000),
(77, 876, 'M4', 356, 1),
(174, 877, 'water', 1484, 3),
(174, 878, 'burger', 2703, 10),
(174, 879, 'milk', 19569, 10),
(174, 880, 'Magazine', 2039, 0),
(2, 882, 'Magazine', 2039, 0),
(0, 883, 'Magazine', 2039, 0),
(176, 884, 'muriatic acid', 1644, 2),
(176, 886, 'meth', 3027, 39),
(176, 887, 'Ephedrine', 19897, 3),
(127, 888, 'Magazine', 2039, 0),
(0, 889, 'Magazine', 2039, 0);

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
(118, 2, 77, 'Cruz_Annan', 'Mr_Dinkan', 'M4', '2023-09-29 23:36:32');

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
(194, '2023-09-29 22:53:53', 'Cruz_Annan (uid: 2) has used /givemoney to give $224400 to John_Christopher (uid: 85).');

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
(3, 92, '2023-09-08 14:23:40', 'Luttappi_Gm (IP: 49.15.91.151) was banned by Raju_Bhai, reason: Boss parnju');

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
(265, '2023-09-29 23:45:08', 'Tg_Sanju (uid: 174) possibly teleport hacked (distance: 144.1)');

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
(40, '2023-09-29 23:48:09', 'Simon_Josh (uid: 1) set the income tax rate to 13 percent.');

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
(35, '2023-09-29 21:42:13', 'Tg_Charley (uid: 176) deposits 50 grams of pot in the gang stash.');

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
(167, '2023-09-29 23:25:33', 'Cruz_Annan (uid: 2) (IP: 103.155.222.47) gives $5000 to Tg_Charley (uid: 176) (IP: 157.46.167.245)');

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
(113, '2023-09-29 23:10:19', 'John_Christopher (uid: 85) sold their Tool Shop business (id: 130) to the state for $3750000');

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
(21, '2023-09-29 00:29:29', 'Raju_Annan (uid: 97) prisoned Tg_David (uid: 167) for 2 minutes, reason: chuma');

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
(8, '2023-09-29 16:17:57', '{800080}Bronze{FFFFFF} Donator Pichathi_Shaji (uid: 170) has given John_Christopher (uid: 85) a temporary one hour package.');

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
(116, 'JK-MYJIO', '2023-09-26', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 168),
(117, 'JL-JIOPAY', '2023-09-26', 'Your call last for 0 minutes and 9 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 146),
(118, 'JL-JIOPAY', '2023-09-26', 'Your call last for 0 minutes and 10 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 146),
(119, 'JL-JIOPAY', '2023-09-27', 'Your call last for 0 minutes and 49 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 167),
(120, 'JL-IDEA', '2023-09-27', 'Your call last for 0 minutes and 45 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 101),
(121, 'MA-IDEA', '2023-09-27', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 170),
(122, 'JK-MYJIO', '2023-09-27', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 166),
(123, 'JL-JIOPAY', '2023-09-27', 'Your call last for 1 minutes and 11 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 167),
(124, 'JL-JIOPAY', '2023-09-27', 'Your call last for 0 minutes and 18 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 166),
(125, 'MA-IDEA', '2023-09-27', 'Hello user, Thanks for registering your number to our telecom company(Idea). To acivate your sim please recharge with a valid plan.', 173),
(126, 'JK-MYJIO', '2023-09-28', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 176),
(127, 'JK-MYJIO', '2023-09-28', 'Hello user, Thanks for registering your number to our telecom company(Jio). To acivate your sim please recharge with a valid plan.', 174),
(128, 'JL-JIOPAY', '2023-09-29', 'Your call last for 0 minutes and 5 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 147),
(129, 'JL-JIOPAY', '2023-09-29', 'Your call last for 1 minutes and 36 seconds. Call Rate: 1$/m You have charged $1~n~To view your current balance and more open the app Sim manager.', 85);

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
(4, 103, 'Appu Kuttan', 'THIS IS AN OBJECT USED TO CHORI AND FREE KILLING ', 'THIS PRODUCT NAMED SUNIMON HE IS A GUN EXPERT AND GREATEST CHORIPIDIKAL OF ALL TIME IF YOU WANT COME CONTACT ME ', 1000, 0, '2023-09-09');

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
(1, 2, -1439484929, 16711935, 1, 255, 258640383, 393549823, -65281, 1, 1, 1, 1, 0, 1, 3, 1, 225522, 1, 0, 24, 199, 2480, 78, 50, 1696524379, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(2, 77, 591330047, -1974616577, 1, 255, -1633375233, 1783656447, -1, 1, 1, 1, 1, 0, 1, 2, 1, 863429, 1, 62000, 16, 379, 5422, 76, 50, 1701361980, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 76, 2147472639, -140024833, 10, -1439484929, -1633375233, 8421631, -65281, 2, 1, 1, 0, 0, 0, 3, 0, 0, 1, 0, 28, 319, 6577, 80, 50, 1701362289, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 1, 591330047, 16711935, 3, 255, 258640383, 2147472639, -855638017, 2, 1, 1, 1, 1, 0, 1, 1, 225522, 1, 900, 0, 149, 2842, 80, 50, 1697732684, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 78, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 7000, 80, 50, 1701703065, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6, 79, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 7000, 80, 50, 1701366864, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 82, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 4, 1, 0, 0, 1, 3, 0, 0, 0, 0, 27, 249, 4940, 100, 60, 1697782324, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 83, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 3, 0, 0, 0, 0, 28, 319, 6743, 80, 50, 1701404895, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(9, 81, -1, 119, 1, 591330047, 16711935, 1296911871, -1347440641, 1, 1, 1, 1, 1, 1, 1, 1, 567400, 0, 0, 4, 279, 6531, 80, 50, 1701404581, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, 85, -1, 119, 1, -1439484929, -1633375233, 1296911871, -1347440641, 2, 3, 1, 0, 0, 0, 1, 1, 225500, 1, 0, 16, 379, 5900, 76, 48, 1701409895, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(11, 80, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, 87, -1, 119, 1, 255, 1090519039, 1296911871, -1347440641, 1, 1, 1, 1, 0, 1, 1, 1, 994681, 1, 0, 4, 279, 6383, 80, 50, 1701410510, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(13, 88, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6838, 80, 50, 1701411614, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 90, -1, 119, 1, 591330047, -1, 1296911871, -1347440641, 2, 1, 1, 1, 1, 1, 1, 1, 197169, 0, 0, 0, 149, 2433, 80, 50, 1696577677, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, 92, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(16, 93, -1, 119, 1, 591330047, 1090519039, 1296911871, -1347440641, 1, 1, 1, 0, 1, 0, 1, 0, 0, 0, 0, 4, 279, 6712, 80, 50, 1701781309, 1, 0, 1, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(17, 91, -1, 119, 1, -1439484929, 16711935, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 3, 0, 0, 0, 0, 28, 319, 6553, 80, 50, 1701432723, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(18, 94, 2147472639, -328552705, 1, -1439484929, -140024833, -1439484929, -1, 2, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 4, 279, 6572, 80, 50, 1701437483, 1, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(19, 97, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 3, 0, 0, 0, 0, 27, 249, 4657, 100, 60, 1698167868, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(20, 96, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6989, 80, 50, 1701499169, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(21, 99, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 2, 0, 0, 0, 0, 16, 379, 6441, 80, 50, 1701514699, 1, 1, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(22, 101, 2147472639, -1523963137, 1, 255, -140024833, -1439484929, -1, 1, 1, 1, 1, 1, 1, 2, 1, 333666, 1, 16000, 16, 379, 6043, 75, 50, 1701508143, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(23, 103, -1, 119, 1, 255, -140024833, 1296911871, -65281, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 155, 2320, 79, 50, 1696841441, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(24, 104, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 3, 0, 0, 0, 0, 28, 319, 7000, 80, 50, 1701509425, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(25, 106, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 3, 1, 999777, 0, 0, 28, 319, 6490, 80, 50, 1701526902, 1, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(26, 107, -1439484929, -140024833, 5, -1439484929, 258640383, -1439484929, -1077886209, 1, 4, 1, 0, 0, 1, 3, 1, 858113, 0, 0, 4, 279, 6592, 80, 50, 1701511973, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(27, 89, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(28, 109, -1, 119, 2, 255, -1, 1296911871, -1347440641, 2, 3, 1, 1, 1, 0, 1, 0, 0, 0, 0, 4, 279, 6652, 79, 46, 1701521218, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(29, 111, 591330047, -1523963137, 1, 591330047, -1633375233, 393549823, -65281, 2, 3, 1, 1, 1, 0, 3, 1, 463618, 0, 0, 28, 319, 13405, 179, 50, 1701525838, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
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
(40, 123, -1, 119, 1, 255, -1, 1296911871, -1347440641, 2, 1, 1, 1, 0, 0, 2, 0, 0, 0, 0, 16, 379, 6633, 80, 50, 1701971235, 1, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(41, 95, -1, 119, 1, 591330047, -1633375233, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 1, 1, 777777, 0, 0, 4, 279, 6660, 80, 50, 1701628032, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(42, 125, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 155, 2669, 80, 50, 1696962452, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(43, 126, -1, 119, 3, 255, 1090519039, 1296911871, -1347440641, 1, 4, 1, 1, 1, 1, 1, 0, 0, 1, 1000, 4, 279, 6243, 80, 50, 1701722855, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 1, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(44, 127, 2147472639, -1974616577, 1, 255, -1633375233, -1439484929, -1077886209, 1, 1, 1, 1, 1, 0, 3, 1, 302007, 1, 70000, 28, 319, 0, 0, 0, 1701781043, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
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
(56, 150, 2147472639, 119, 1, -1439484929, 1090519039, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 2, 0, 0, 0, 0, 16, 379, 6670, 80, 50, 1702043757, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(57, 146, -1, 119, 1, -1439484929, 258640383, 1296911871, -1347440641, 1, 2, 1, 1, 0, 0, 1, 0, 0, 0, 0, 1, 155, 2466, 76, 50, 1697815870, 1, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(58, 139, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6821, 80, 50, 1702206560, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(59, 156, -1439484929, -328552705, 1, 591330047, 1090519039, -1439484929, -1, 1, 1, 1, 1, 0, 0, 3, 1, 225522, 1, 900, 24, 199, 2403, 79, 49, 1697476986, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(60, 157, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 3, 219, 4788, 100, 60, 1698750390, 1, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(61, 160, -1, 119, 1, 255, -1, 1296911871, -1347440641, 2, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 3, 219, 4998, 100, 60, 1699021947, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(62, 162, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(63, 168, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 2, 1, 0, 0, 0, 1, 1, 246618, 1, 0, 0, 149, 2338, 80, 50, 1698133688, 1, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(64, 167, 591330047, -328552705, 1, 591330047, 1090519039, -1439484929, -1, 2, 3, 1, 1, 1, 0, 1, 1, 143341, 1, 2000, 0, 149, 2049, 78, 50, 1698077135, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(65, 165, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(66, 169, -1, 119, 2, 255, -1, 1296911871, -1347440641, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6777, 80, 50, 1702918895, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(67, 166, -1, 119, 1, 255, -1, 1296911871, -1347440641, 2, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 4, 279, 6998, 79, 50, 1703082417, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(68, 170, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 1, 1, 2, 0, 0, 0, 0, 14, 299, 3778, 100, 60, 1698228920, 1, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(69, 164, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(70, 172, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(71, 173, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 15, 329, 5000, 100, 60, 1699459732, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(72, 174, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 149, 2660, 80, 50, 1698336256, 1, 1, 1, 1, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(73, 176, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 1, 1, 0, 0, 1, 0, 0, 0, 0, 2, 179, 3332, 100, 60, 1698296901, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(74, 175, -1, 119, 1, 255, -1, 1296911871, -1347440641, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(18, 948032, 'david', 467120);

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
(21, 2044.5, 1882.8, 11.928, 94.958, 2054.72, 1878.05, 11.687, 143.631);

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
(1, 4548, 13, 12355200, 13, '2023-09-30', '', 104, 324, 475, 469, 0, '', '', 2, 1, 1556, 3110, 3200, 710, 2211, 500, 125, 500, 140, 120, 1000, 600, '871396764505235476', '885535720054337556', '871395786032816128', '871395748703522846', '878823713309589504', '871395149815611412', '1093037567999492106', '908350210969829376', '908409050012713001', '910615390944624680', '912008027807301633', '912010114679054407', '1093037677747650622', '974224468538949683', '1093037288784670720', '772386831433859112', '1093037579504472114', '1093037285911576587');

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
(15, 30, 70, 1177.58, -1389.89, 12.3212, 265.355),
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
(27, 40, 70, 1002.97, -1314.58, 12.3467, 271.181),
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
(20, 0, 127, 'NCRPBOSS'),
(23, 0, 85, 'Ncrpv6');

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
(1, 'Simon_Josh', '8A8BE425D6C12BBEE490B5FF401BAE3AC3C67770B846A8E2600DDD83ED27FCD8167EF820621BC80B3663A4D7828EDB90783BBAF45688161F644F18539C019354', '2023-01-11 22:44:03', '2023-09-29 23:01:46', '157.46.133.218', 0, 1, 21, 123, 0, 0, 0, 1283.21, -1310.66, 13.211, 1284.69, -1308.19, 13.538, 343.562, 0, 0, 8950, 4788304, 0, 7, 6, 32, 28, 9, 'RJRYT', 0, 77.56, 0, 0, 0, 0, 0, 53.5, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 1, 'None', 0, '5050', '5050', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 15, 0, 0, 14, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 1, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Cruz_Annan', 'DM', 1, -1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 53, 53, 43, 7, 0, 0, 0, 24, 0, 'mapper', '16711680', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'rjryt', 7873, 770988400047947796, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(2, 'Cruz_Annan', '1711B54A5F699ADC954CDBF160078160329D69E2BFBDB18B994DC563063A8871133F49D7F9FC757CA5F199755FDA8FA6D6D6403B054B403B9AA8589E03AB021C', '2023-01-12 01:15:44', '2023-09-30 08:38:24', '103.149.159.25', 0, 1, 13, 33, 0, 0, 0, 1138.62, -1375.87, 15.188, 1138.56, -1372.42, 13.984, 228.57, 0, 0, 13000, 1878318, 0, 2, 63, 35, 31, 9, 'Cruz', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 1, 'None', 0, '2255', '2255', 10, -1, 0, 0, 0, 0, 0, 0, 0, 0, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 1725640472, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 6, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Server', 'Failing to change their name', 1, -1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 57, 83, 44, 113, 0, 0, 0, 18, 0, 'Mapper', '16119040', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697132359, 1, 0, '!         BO$$', 2548, 610513919601279005, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(76, 'Ml_Mathen', '7FA5F7D2237671FC46AB979F5559C3CDD5527A539902C5DF464EAF6FD4CAA3602F8E0029CC37347DDD4AE42CBF74F075FE94A1ABAF9ECD44C348C3F15ADC6D3D', '2023-09-07 16:22:52', '2023-09-11 16:53:15', '27.63.233.242', 0, 1, 21, 299, 0, 0, 0, 432.115, -1561.65, 28.869, 439.167, -1551.49, 27.531, 169.169, 0, 0, 13000, 7000, 0, 1, 0, 64, 0, 0, 'None', 7, 98, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '727430', '9609', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694709078, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 79, 27, 73, 87, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '_mathen', 0, 927115580278964226, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(77, 'Mr_Dinkan', 'F3BE5A0AEE3C393EB92A787366CE0824FC84C7F214384DF9ABEB8048B2654CDC701AE08013644ADC1C3B456063D7A4D1133757F44739F840ACE36C5B72C4EC2E', '2023-09-07 16:23:42', '2023-09-29 23:33:55', '103.70.36.90', 0, 1, 18, 189, 0, 0, 0, 1423.03, -1727.96, 15.075, 1423.38, -1722.41, 13.547, 5.374, 0, 0, 13000, 1404811, 0, 2, 34, 29, 34, 9, 'DinKan', 7, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '3429', '6818', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 4, 0, -1, 0, 'Nobody', 0, 0, 0, 9, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 'Raju_Bhai', 'DM', 1, 189, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 73, 96, 63, 0, 0, 0, 0, 0, 'Mapper', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'a.gfx', 0, 706362611113000982, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(78, 'Sunny_Kuttan', '899B76161701A4111B36CBADD0D168E896F1E97D22B4F470331293B9D9BCE5FD6A338B64BFD640B8D78EF3A465047886527E1C250D587CA7693F46D27AE8721A', '2023-09-07 17:41:31', '2023-09-11 15:13:48', '103.177.252.181', 0, 1, 26, 299, 0, 0, 0, 1133.18, -1370.11, 14.523, 1132.84, -1372.35, 13.984, 152.879, 0, 3000106, 13000, 2000, 0, 1, 0, 13, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '928453', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694713745, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 96, 116, 94, 16, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'madboygamingerror', 0, 844866804026966027, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(79, 'Lsd_Saleo', '3FF7FC960E19130350DE76D9675C27FBB65BB013525767C2642E8D271E50A63FB98FE7DD06AA57AFCBEC16D1BA0FD8AF09B0915796AF0108F5CDB3FE17579B3B', '2023-09-07 17:44:47', '2023-09-07 17:44:47', '150.129.101.242', 0, 1, 18, 299, 0, 0, 0, 1004.21, -935.764, 43.073, 1003.2, -932.974, 42.18, 20.346, 0, 0, 13000, 2000, 0, 1, 0, 11, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '224531', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694713728, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 121, 96, 111, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'imsaleo', 0, 795321868092964874, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(80, 'Kotta_Damu', 'D11427D0D2DF484970320219C02DBBFD958B9B66A7F1253B3CA5110009DEBFBD374C5BFF4628639272BE54B770E345DD4125E55454CE87770C2A3B5E73665E7A', '2023-09-08 04:03:21', '2023-09-08 07:58:49', '152.58.218.242', 0, 1, 23, 299, 0, 0, 0, 2086.43, 1173.32, 11.927, 2086.68, 1169.41, 10.82, 183.295, 0, 0, 13000, 2000, 0, 1, 0, 7, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694759742, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 25, 98, 105, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'war124', 0, 869862681815969822, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(81, 'Asg_Jokey', '5901295918003405BB3CDE78A4EAA23FC93BC3C56DFC92387105CFF4B6334A0D037CDEF20C68A8D709D314635BB02F5CEF229AF94799260650131AF102BB200D', '2023-09-08 04:13:26', '2023-09-08 06:53:58', '157.44.184.124', 0, 1, 20, 299, 0, 0, 0, -1609.14, 1223.01, 7.948, -1607.68, 1219.88, 7.039, 201.988, 0, 0, 13000, 7005, 0, 1, 1, 10, 1, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '543038', '6193', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694751627, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 145, 29, 15, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tva_jocky', 0, 1116430754608599071, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(82, 'Tony_Kuttan', 'F8C4DCCF59FAE4A5027238E45F9B9EAD4B4303CDDF29189E0ACB6065F3D3989E381B3AA4FDDD1D157ED58883CDBA9C9B870A22C21723C5DE211DD3FDEC161546', '2023-09-08 04:15:07', '2023-09-08 06:06:19', '223.227.62.142', 0, 1, 21, 299, 0, 0, 0, -6.038, 1567.02, 13.581, -9.212, 1565.66, 12.75, 144.804, 0, 0, 13000, 1885, 553, 1, 0, 32, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '611717', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694758256, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42, 165, 89, 95, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'mrnobodyzzz', 0, 627515468894306305, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(83, 'Asg_Loki', '7554E79E3A4E82D4398D61FEA9457A3DD19F6146212B422D7A273770EE24ADE10FA2C96D6692FC649AB956037BCC638C7982BCC86E0658F0515C7BE5BA719008', '2023-09-08 04:15:54', '2023-09-11 16:47:37', '27.63.206.112', 0, 1, 22, 299, 0, 0, 0, 1135.37, -1370.4, 15.151, 1131.47, -1370.77, 13.984, 100.401, 0, 0, 13000, 7000, 0, 1, 0, 30, 0, 0, 'None', 0, 90, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '561018', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694751688, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 90, 132, 86, 12, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'parunth_vasu3333', 0, 1100134215137366080, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(84, 'Noah_John', 'DE36934359C5F8AF5D5DB0D7C0EE9F62E695F4D9C54E694A9D0596F7443949B54FD26FF83374DE9DD4537DA383095F1A1C895C52BD927082AE1EEC4AF875B689', '2023-09-08 04:30:21', '2023-09-08 04:30:21', '152.58.218.203', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(85, 'John_Christopher', '38BFD68E6539896217014A8DA166EC0D387B4DB8A8B91DFA121ABD5318AA56769C6F704F2F8DDBC8B60444D724F3B791FD78E1A4F99DCD3E555FC9EB0D989E02', '2023-09-08 04:48:42', '2023-09-30 00:16:59', '42.106.182.11', 0, 1, 23, 287, 0, 0, 0, 1218.59, -1378.61, 13, 1213.42, -1379.19, 13.448, 72.283, 0, 0, 10000, 287381, 0, 6, 7, 0, 67, 0, 'None', 0, 100, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '892244', '2873', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 20, 0, 0, 5, 775, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 30, 1457.48, -1610.51, 13.549, 185.998, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 99, 140, 98, 5, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697132704, 1, 0, 'DRAGON GAMING', 1072, 732916886668312578, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(86, 'Asg_Noah', 'DE36934359C5F8AF5D5DB0D7C0EE9F62E695F4D9C54E694A9D0596F7443949B54FD26FF83374DE9DD4537DA383095F1A1C895C52BD927082AE1EEC4AF875B689', '2023-09-08 04:50:27', '2023-09-11 16:40:06', '152.58.218.233', 0, 1, 99, 132, 0, 0, 0, 1122.59, -1388.56, 14.542, 1123.98, -1389.53, 13.675, 235.533, 0, 0, 13000, 2000, 0, 1, 0, 35, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '565008', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694884495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 88, 81, 84, 41, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a_l_p_h_o_n_s_e', 0, 951417406310457364, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(87, 'Devil_Dude', '9DDC04D8E26925584AA005ED40A73728F9B78CB4D3A834025056796058D8E450A2591F46789C2E52125DBD965A470A48BFF5A8D514355E5881C8100B2C0EDC64', '2023-09-08 05:48:24', '2023-09-28 18:05:40', '157.44.221.252', 0, 1, 99, 249, 0, 0, 0, 1335.33, -1160.84, 28.043, 1332.34, -1160.43, 26.681, 172.154, 0, 0, 12700, 53247, 0, 2, 6, 5, 10, 9, 'Ncrp_God', 0, 100, 98, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '762979', '5378', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 12, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 'Devil_Dude', 'DM', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 91, 141, 61, 6, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'sjn7455', 0, 942432210500345906, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(88, 'Henry_Fok', '0D1854DA8492764B8FD54CAA6DDF05B27B4C9369E4D9A831CE26FA559010E6CEEDE75A193D9E929AA585E545BB4CE8D7C9486693768AE8F93E1913AD10FC2061', '2023-09-08 06:13:37', '2023-09-29 22:44:12', '103.166.244.26', 0, 1, 22, 282, 0, 0, 0, 1541.02, -1662.85, 14.45, 1540.05, -1661.81, 13.548, 284.112, 0, 0, 13000, 11607, 0, 1, 3, 11, 3, 0, 'None', 0, 70, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '681521', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, 200, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 57, 153, 91, 23, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '.therealhenry', 0, 1072833977666261083, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(89, 'Tony_Joseph', 'CCF80904D3D453E22F7E544696DCAEDE828169CB209BA6AD9A48912AD79E069F356B806347413DA89EF04796DD551B649DC0F9EF89ECCBA3F3464BFAF7731C04', '2023-09-08 06:32:40', '2023-09-08 06:32:40', '152.58.219.15', 0, 1, 25, 299, 0, 0, 0, 1457.86, -1698.43, 15.042, 1457.68, -1695.16, 13.355, 4.418, 0, 0, 13000, 2000, 0, 1, 0, 5, 0, 0, 'None', 0, 95, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694856464, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 99, 147, 98, 57, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tonyjosephop', 0, 1072578530757574716, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(90, 'Chucha_XXX', '13E0E0508F0E60F2DA967776113D19B26F00E3D66717D53BBA910767F5DC7284309EBFD7F2DD945DF568AE866B0D6E384ADC0AA77288F69B51DA32D5656725CD', '2023-09-08 07:27:37', '2023-09-29 21:36:53', '111.92.124.120', 0, 1, 29, 299, 0, 0, 0, 1140.69, -1406.29, 14.429, 1142.69, -1403.44, 13.514, 324.925, 0, 0, 13000, 5000, 0, 1, 0, 45, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '438386', '6729', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 29, 169, 28, 79, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'abin007', 0, 849686036627456110, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(91, 'Chekuthan_Lazar', 'EC7A79AC90B926A040DEB5E3601C9BF4EA7FF2EB421AE2B683F1EAE4C2E822D500B9559E4E18833546BCAEC3937F3689C545A4ADC46AE5759BE4714C07E9B258', '2023-09-08 08:07:17', '2023-09-25 19:51:18', '1.39.105.146', 0, 1, 22, 299, 0, 0, 0, 1208.76, -1302.98, 14.293, 1205.53, -1303.64, 13.389, 102.118, 0, 0, 13000, 102001, 0, 1, 1, 15, 1, 0, 'None', 0, 98, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '922751', '4223', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 73, 155, 64, 65, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'devil.j', 0, 833296381547511811, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(92, 'Luttappi_Gm', 'DA70AE68DF16B160D69DFCF24C48D28AAC2F848E2541BDCACD240EF107F0E1FF38EE8D35EFADA9D8C4220D3F01E1A454DF217FEDE43912D1ED6D767272BA8651', '2023-09-08 11:29:28', '2023-09-08 11:45:47', '49.15.91.151', 0, 1, 18, 299, 0, 0, 0, 1179.17, -1323.39, 14.941, 1182.06, -1322.24, 13.576, 276.476, 0, 0, 13000, 2000, 0, 1, 0, 12, 0, 0, 'None', 4, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694777831, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 6, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 126, 96, 116, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'luttappi_', 0, 1113451991201501255, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(93, 'Noxi_Op', '5722791BB5A29ADA0DBF63A40D1AF0F170520790F7361C0161A52CAC229B37D3C82457510B63E25F26781494872F08735437EDC40855004918FD060D1304CCE7', '2023-09-08 11:35:31', '2023-09-26 17:33:37', '152.58.219.171', 0, 1, 16, 282, 0, 0, 0, -28.765, -57.246, 1005.52, -27.213, -58.184, 1003.55, 187.516, 6, 0, 13000, 2000, 0, 1, 0, 68, 0, 0, 'None', 7, 100, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '770473', '0', 14, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 4, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 5, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, 299, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42, 105, 89, 35, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, '!       NOXI', 3290, 936962350588764200, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(94, 'Fafa_Zxz', 'A066DAF3828DB1069BCCD122F3E31FCBB11991985D3C011F67544F3C027034BA018D4D2750A081D80CA351C59823527E0DA3B11A292FFE9AA2AB07B7A2EF2871', '2023-09-08 12:04:09', '2023-09-09 12:02:58', '157.46.188.182', 0, 1, 25, 299, 0, 0, 0, 263.48, 1386.73, 25.345, 259.892, 1382.27, 11.633, 14.048, 0, 0, 13000, 2000, 0, 1, 0, 49, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '751369', '0', 14, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694784474, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 84, 165, 78, 25, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'op_fafa_', 0, 1013864805431513148, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(95, 'Dark_Devil', '63EF7D6E1B22A4C7EB4E044F51809566574338FF1AEFA50F10D76C0D59A217A2C9A6F62BED53D88E4B174FF41342FF275774BBFCEA518148D9A40B5D74981C1C', '2023-09-08 12:24:47', '2023-09-10 19:14:58', '42.111.241.31', 0, 1, 22, 264, 0, 0, 0, -209.901, -2294.33, 29.89, -209.54, -2295.62, 28.765, 169.097, 0, 0, 13000, 7350, 0, 1, 1, 31, 1, 9, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '1', '5738', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 131, 99, 1, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'lk7616', 0, 639076285494329345, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(96, 'Marshell_Menny', 'A15751D7119F13817C65F99B5E3367090512F8F9D7BA259CA9F3DF57BEA3CFCFC450F94A819BE3E4DF6D117C66C6296C9E6D46DC8443D7AC1ABDD72A317D7BEE', '2023-09-08 12:50:32', '2023-09-09 09:12:44', '202.164.138.226', 0, 1, 99, 119, 0, 0, 0, 1222.55, -1388.23, 15.397, 1224.35, -1385.61, 13.397, 162.873, 0, 0, 13000, 7000, 0, 1, 0, 20, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '309066', '4725', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694846014, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 93, 27, 91, 47, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tox_viper', 0, 894815210353852486, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(97, 'Raju_Annan', '1063C319D033699A0B014C0B731386D26D4AF63327596F4BBE6F7C29696E48D133A6BFA8FFA34B80F8CA126BF1EF2DA5636DA48DE65AA807E77765CC47C0FA9B', '2023-09-08 16:17:14', '2023-09-30 10:08:57', '27.62.103.59', 0, 1, 30, 283, 0, 0, 0, 1517.79, -1692.43, 15.844, 1519.71, -1689.77, 13.911, 60.06, 0, 0, 12250, 427869, 0, 3, 5, 9, 17, 9, 'JOKER', 0, 100, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '861285', '2725', 14, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, 283, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 49, 23, 13, 42, 0, 0, 0, 0, 0, 'broker', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'joker7025', 0, 1149693510212124842, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(99, 'Derry_Annan', 'F4219454E0D4911EE19B58A1139409F47085F775760C833CDE153265E58655158F888D530D9FA4E176CEC1BC4155937F34BE21E7192186239193A55270DBE55A', '2023-09-09 06:33:48', '2023-09-29 20:20:30', '1.39.105.206', 0, 1, 20, 240, 0, 0, 0, 724.5, -1439.67, 15.467, 725.289, -1440.45, 13.539, 202.208, 0, 0, 12700, 711693, 78222, 2, 3, 60, 7, 0, 'None', 0, 95, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '470371', '0', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 130, 23, 87, 0, 0, 0, 0, 3906, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'derry2n8', 0, 1101505728683987014, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(100, 'Youtube_Mack', '08DE521E9B83562AAE5C9817F44A14035B5D93B53A4B763D7534A76D2D5E157CED8A60722799FE30AC10A7C253344B724B6C778A46F1006D3AEA65836FCD62D4', '2023-09-09 06:34:17', '2023-09-09 06:34:17', '103.148.20.52', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(101, 'Mr_Parunth_Vasu', '1FFA6B3C8E2D4D9499106F6B8BC052092C2A014C8237979CCE3AB0A0A4125C5A7A0810260A7D95BC89CB859C0C5D3C9DB66C1891E08AE2680896C4D224CD619A', '2023-09-09 07:39:52', '2023-09-28 13:39:24', '42.104.156.40', 0, 1, 22, 186, 0, 0, 0, 712.861, -1480.03, 19.328, 717.5, -1477.15, 17.695, 269.775, 0, 0, 11650, 118293, 0, 4, 8, 38, 32, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 1, 'None', 0, '128560', '7440', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 6, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Server', 'Failing to change their name', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 86, 40, 82, 80, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697457944, 1, 0, 'ceaglegaming', 0, 990873685558706186, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(102, 'Mr_Chandra_Boss', 'C321061CE043E0A549D1215096CEE78F50332A9422AA2C19E35EA3EAD1A622323D623DC32FE81EF1E45C2F6210D94FD485A91CEB73E3227E39282C83E6F3A1C3', '2023-09-09 08:00:39', '2023-09-09 08:00:39', '157.44.213.130', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(103, 'Appu_Kuttan', 'C5F5ADF620B4B6FA3B8C6F7920896A1B7EB9DF35D9968124726E3BD38B92FE0160090202DB55A7C00A1796D3473B66A563C3D2C4435E10C3FD670FE62D7727F6', '2023-09-09 08:33:51', '2023-09-27 21:56:06', '111.92.124.236', 0, 1, 20, 186, 0, 0, 0, 708.905, -1419.29, 14.624, 711.359, -1412.03, 13.531, 329.194, 0, 0, 12700, 170817, 0, 2, 2, 21, 6, 0, 'None', 0, 96, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '220340', '11542', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 5, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 103, 89, 33, 0, 0, 0, 0, 11323, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697737658, 1, 0, 'mrdudeyt', 0, 989892612955705364, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(104, 'Sarak_Johny', '315E2B574AF8B4816147560F9223F2FB538BA41584155E3F10BCF9386594B146AB4436A7246D30F5F980E198A485E843D389F41CD182C69E0BF96D5D590061E5', '2023-09-09 09:00:44', '2023-09-25 08:03:19', '157.46.170.58', 0, 1, 17, 299, 0, 0, 0, 2038.04, 1460.63, 11.721, 2041.4, 1461.48, 10.672, 65.818, 0, 0, 13000, 2000, 0, 1, 0, 58, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '923336', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 48, 25, 98, 105, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'sarak_10', 0, 1065685245615145081, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(105, 'Odiyan_Manikya', '11C08100097AB7A6366408116E2CB206FE171F9D357EDC484081375AC083839866FC516F0ED2AC592B4A9ADDE0C931055809F764902B7EA09A3EB52BAB33CB03', '2023-09-09 09:02:21', '2023-09-09 18:31:22', '111.92.22.24', 0, 1, 20, 299, 0, 0, 0, -223.206, 147.272, 4.537, -227.972, 150.277, 3.001, 268.575, 0, 0, 13000, 2000, 0, 1, 0, 34, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '385843', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694887492, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 88, 63, 84, 23, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '0diyan', 0, 816311949561430018, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(106, 'Suni_Mon', '32628554E123DC80B7BFCF8F0341D3D31876FF2C8331D47D89960F477F2A264DDF0CFF0746B2DE7A3B37FB8523AD73F2B6C3C19482ED443C1BE81546A54A51F3', '2023-09-09 09:11:25', '2023-09-28 12:20:32', '27.63.232.152', 0, 1, 20, 186, 0, 0, 0, -1855.58, -1647.74, 26.851, -1858.65, -1643.87, 24.363, 133.713, 0, 0, 12250, 1148415, 111268, 3, 12, 101, 24, 0, 'None', 0, 125, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '315858', '10905', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 77, 0, 2, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 2, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 112, 76, 2, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697464767, 1, 0, 'HIPPU_SULTHAN', 9917, 972861157184516136, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`) VALUES
(107, 'Chandra_Boss', 'C321061CE043E0A549D1215096CEE78F50332A9422AA2C19E35EA3EAD1A622323D623DC32FE81EF1E45C2F6210D94FD485A91CEB73E3227E39282C83E6F3A1C3', '2023-09-09 09:17:51', '2023-09-17 08:09:39', '137.97.77.189', 0, 1, 22, 240, 0, 0, 0, 1125.74, -1425.43, 16.812, 1129.72, -1428.23, 15.797, 197.25, 0, 0, 12700, 306906, 0, 2, 4, 7, 8, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '858113', '3078', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 4, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 38, 95, 84, 55, 0, 0, 0, 0, 2615, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697458071, 1, 0, 'vasco_god', 0, 1068023451530580018, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(108, 'Blind_Max', 'B22E875C84312027A3B315268FFED862DCB63EEA90EE82BBCCA7D58E2D27CA7E0CE51985F40412088F81B3E1694AD9A639F499574CE53312195241FF68B1B247', '2023-09-09 12:00:24', '2023-09-09 12:00:24', '117.221.153.120', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(109, 'Jerry_Op', 'DE07B980A05F60A475CACEEA8C8D6676B85C81959812FCE0CF25C30457FD7289541B863A5F938F57D6C11D35326FC214CAD27DB3F1D00032AA30C1B731BF7F85', '2023-09-09 12:39:11', '2023-09-18 23:59:44', '152.58.195.133', 0, 1, 20, 292, 0, 0, 0, 1616.99, -1799.54, 15.512, 1617.23, -1801.54, 13.51, 185.679, 0, 0, 13000, 82179, 0, 1, 4, 7, 4, 0, 'None', 0, 31, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '428605', '9891', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 60, 98, 47, 8, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'jerry_tdr', 0, 782921371901755412, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(110, 'Micheal_Rayyapan', '2419F3EAD01B62ACB2322DAAE71BFFFDBB25969F67C55D144DE6B9DD0B746179EB030B5E10859D122555D8AA3AD9C160B0255664B77D9C1ECA27EBA5E2127F7F', '2023-09-09 13:41:26', '2023-09-09 13:41:26', '150.107.212.79', 0, 1, 22, 299, 0, 0, 0, 1188.58, -1383.31, 14.487, 1190.48, -1379.86, 13.363, 332.091, 0, 0, 13000, 2000, 0, 1, 0, 7, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '634384', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694956851, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 109, 97, 59, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Micheal_Rayyapan', 4644, 690526365799284736, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(111, 'Mr_Mack', '08DE521E9B83562AAE5C9817F44A14035B5D93B53A4B763D7534A76D2D5E157CED8A60722799FE30AC10A7C253344B724B6C778A46F1006D3AEA65836FCD62D4', '2023-09-09 13:50:19', '2023-09-28 09:15:33', '103.182.167.25', 0, 1, 21, 240, 0, 0, 0, 1049.39, -1311.4, 14.504, 1049.36, -1317.03, 12.954, 98.801, 0, 0, 12700, 268418, 36127, 2, 2, 149, 6, 0, 'None', 0, 53, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '463618', '10001', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 4, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 57, 88, 36, 126, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'gaming_with_mack', 0, 918721987411583006, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(112, 'Mr_Max', 'B22E875C84312027A3B315268FFED862DCB63EEA90EE82BBCCA7D58E2D27CA7E0CE51985F40412088F81B3E1694AD9A639F499574CE53312195241FF68B1B247', '2023-09-09 13:53:03', '2023-09-09 15:16:38', '59.89.248.36', 0, 1, 16, 299, 0, 0, 0, 1207.24, -1322.55, 13.003, 1206.77, -1319.05, 13.398, 349.506, 0, 0, 13000, 2000, 0, 1, 0, 25, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '695429', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694875520, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 132, 89, 62, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'kalipulla_vasu', 0, 1058754875187548180, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(113, 'Blind_Shelby', '7994A01ED8BB0793DD38FE7CD26BCF6BB6FDDAB3E49458829BDFFBB3043020CA35ECE491B7987BFB45256AD7DE1E6B0113E44D1652E278486555EC5E545F42E7', '2023-09-09 14:48:40', '2023-09-09 14:48:40', '42.106.189.16', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(114, 'Tommy_Shelby', '7994A01ED8BB0793DD38FE7CD26BCF6BB6FDDAB3E49458829BDFFBB3043020CA35ECE491B7987BFB45256AD7DE1E6B0113E44D1652E278486555EC5E545F42E7', '2023-09-09 16:03:31', '2023-09-19 16:43:31', '42.106.188.59', 0, 1, 22, 240, 0, 0, 0, 1142.7, -1382.04, 15.109, 1145.34, -1384.19, 13.809, 178.873, 0, 0, 13000, 2000, 0, 1, 0, 30, 0, 0, 'None', 0, 95, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '532759', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 90, 83, 87, 93, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tommy_shelbyyy', 0, 1071493962185060404, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(115, 'Edwin_Moses', '01FA26B43A326F2C05A7A1CA2BC627D49112C9925D1AFCDD4F3070FEB680C5809964E5A6296F839A5E630192AAF6047DB4F734D4B23FA54588621658627DFB26', '2023-09-09 17:05:04', '2023-09-17 06:35:54', '103.70.197.170', 0, 1, 18, 124, 0, 0, 0, -1860.59, -1630.6, 23.168, -1862.62, -1635.79, 21.792, 160.205, 0, 0, 13000, 152500, 3019, 1, 1, 6, 1, 0, 'None', 0, 85, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '541425', '5278', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 45, 72, 90, 101, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'some1011', 0, 1149981424980611114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(116, 'Pothan_Vaava', '4925DA7DA7A56260BAF1C37925A8FA24E46AD8B107DCD21F44E39E4751BAE1304FC70DE7ACB847FFA96126BB372DE005F5320F1EDE6F9DF07C7D53F9C160F022', '2023-09-09 17:33:14', '2023-09-22 22:26:55', '27.63.233.157', 0, 1, 20, 29, 0, 0, 0, 413.482, -1835.21, 5.427, 414.268, -1831.81, 4.739, 271.008, 0, 0, 12700, 15973, 0, 2, 3, 51, 7, 0, 'None', 0, 79, 10, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '849849', '3158', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 12, 219, 0, 1, 135, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1694973002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Raju_Bhai', 'Bug Exploit', 0, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 17, 157, 56, 47, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'fujitoraftw', 0, 872751204566990859, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(117, 'Sound_Toma', 'FB3EB786597E9BF475A119ACE5D1BFE7DF364AD8F2E47D339F2658A35C509F0192499F689FDAB1886D8111B101C5E0670241B7ADC893468BBFC236C03912F97F', '2023-09-09 17:44:54', '2023-09-26 20:33:01', '103.160.233.137', 0, 1, 19, 276, 0, 0, 0, 1652.54, -1835.49, 15.27, 1652.44, -1829.91, 14.134, 1, 0, 0, 12700, 1050940, 0, 2, 3, 32, 7, 0, 'None', 0, 100, 0, 0, 0, 1, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 'None', 0, '916', '4118', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, -1, 5, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cruz_Annan', 'hitiing', 1, 294, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 75, 8, 68, 98, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'Sound Toma ðŸ™‚', 9412, 795180079385804810, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(118, 'Parunth_Ak', 'A378BF6FFEF19398AC8DF31849D6D4C29C50474B9F310629AFB799ECDCE1798A475B4E3EC1C09E8531D970BA1660A9C71F112012228D2755D97C0A32BA8428EC', '2023-09-09 19:09:06', '2023-09-10 06:35:37', '137.97.121.52', 0, 1, 25, 29, 0, 0, 0, 343.01, -1793.54, 5.495, 344.435, -1793.8, 4.876, 32.557, 0, 0, 13000, 2000, 0, 1, 0, 56, 0, 0, 'None', 0, 50, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '844524', '0', 12, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694892417, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 20, 133, 16, 13, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'akgamingboy', 0, 1129028654601609216, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(119, 'Devin_Luffy', '8D73FA5123AC4BEB7E489CCC2313F9AAF20E68860BAAC3126F4C69B8BC30E0DC88AF29192ACE175FF9D5037FDC7C676DA3A25128553B97B0507402B8C0A97A5C', '2023-09-10 13:09:11', '2023-09-10 13:09:11', '171.49.174.125', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gojo_satoru018', 0, 902175797136195684, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(120, 'Derick_Abraham', '268A7D07456B62951E4B1DD7AD6D17E2AB854E0089480250C10623B53BAF1B1FE31F8DB63855BFD98A9F53D7E2F8C0C5A5AA0607045A6B7748B272BAC792DA01', '2023-09-10 13:35:59', '2023-09-10 13:35:59', '157.44.140.238', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'derick_125', 0, 1055545529699938386, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(121, 'Levinho_Lgn', 'B2461280B79B9AD16AEF95D6CECE0625CACBAF647B3B27E31BEC957F8AB8B78CB828083420DEC33B53E12E6F2960F3BB520A60524BC69921A424FA935F66302C', '2023-09-10 14:03:46', '2023-09-10 14:03:46', '49.15.201.224', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'levinho06', 0, 1147843144273100950, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(122, 'Pokkiri_Thomas', '25400707B77A1907ACE24875CD7F5F4A4CEE4C1BD8F976287E5EC2A912CE604B7BDE726E913C3DF79BFF5CCF991364661C03B9632057628350565244F92EE9A5', '2023-09-10 14:22:29', '2023-09-11 08:25:56', '106.206.212.30', 0, 1, 20, 301, 0, 0, 0, 1569.13, -1620.54, 16.748, 1571.29, -1610.51, 13.383, 28.008, 0, 0, 12700, 99611, 0, 2, 1, 16, 5, 0, 'None', 0, 54, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '412140', '10812', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1694962550, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cruz_Annan', '1', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 59, 42, 68, 127, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1696956074, 1, 0, 'CHATHAN', 7835, 874633925648076830, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(123, 'Starlord_Ak', '85498433CB1E61E9DD9BA9E06F60DF1E345C89A3ED89C7AADE8E547CA4003DCBEAF0582A90471FC19748C6622DF94923E91E53D9C211B58CCBD81270D4B8BAAF', '2023-09-10 16:39:14', '2023-09-27 20:18:45', '42.106.189.168', 0, 1, 18, 299, 0, 0, 0, 1240.02, -1350.11, 13.959, 1238.38, -1347.05, 12.983, 32.644, 0, 0, 13000, 2002, 0, 1, 2, 35, 2, 7, 'None', 0, 40, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '308799', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 38, 53, 82, 100, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'starlord_ak', 0, 706939243850629140, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(124, 'Parunth_Vasu', '1FFA6B3C8E2D4D9499106F6B8BC052092C2A014C8237979CCE3AB0A0A4125C5A7A0810260A7D95BC89CB859C0C5D3C9DB66C1891E08AE2680896C4D224CD619A', '2023-09-10 17:09:47', '2023-09-10 17:09:47', '42.104.156.203', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(125, 'Robin_Tyson', 'FFFE8C2A05038E3745DACBCF86CD97B79D2DDD85D454A14CDC3E84A9DC4BCBC317AB170424290B4B5BBFA289A13EDC0C6A53C9DC7B7CF32EAE4B8D6F46BC4C8A', '2023-09-10 18:21:50', '2023-09-25 21:08:56', '49.37.233.234', 0, 1, 22, 179, 0, 0, 0, 1081.25, -1112.29, 25.547, 1082.01, -1108.93, 24.341, 125.366, 0, 0, 13000, 2500, 0, 1, 1, 44, 1, 9, 'None', 0, 78, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '773328', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 21, 94, 91, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '_reny_.', 0, 565165577002287114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(126, 'Parunth_Dude', '2F9959B230A44678DD2DC29F037BA1159F233AA9AB183CE3A0678EAAE002E5AA6F27F47144A1A4365116D3DB1B58EC47896623B92D85CB2F191705DAF11858B8', '2023-09-11 08:54:33', '2023-09-12 06:12:41', '103.160.233.14', 0, 1, 19, 299, 0, 0, 0, 1632.11, -1848.73, 14.205, 1632.25, -1847.06, 13.107, 185.52, 0, 0, 13000, 11009, 0, 1, 1, 66, 1, 0, 'None', 0, 66, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '294095', '4470', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695027625, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 60, 90, 47, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dark__7', 0, 912359108122927125, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(127, 'Aibel_Bejoy', '70159E30553FAF48CEB58EA391D3A685DBF96B99133F34B5DE3AB7B3FE698426522B1673AB0FB8915B97A52AA421187E765BE66B7368C0CC9389AE23820B759D', '2023-09-11 13:28:14', '2023-09-30 08:46:24', '223.190.200.104', 0, 1, 16, 294, 0, 0, 0, 1143.19, -1370.38, 17.183, 1137.2, -1372.2, 13.56, 34.197, 0, 0, 12250, 164852, 0, 3, 7, 5, 19, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '973957', '11521', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 20, 63, 0, 1, 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 50, 85, 93, 49, 0, 0, 0, 0, 2287, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1697457613, 1, 0, 'malayali_pro665', 0, 899204545534631946, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(128, 'Sasuke_Uchiha', '3183E2EC170E16DB8D1A3802809FECEA395B3AD6716347C01C7B1D7357991188B813D4A5633D89629D442BFF53DCDB41565827EDE8B773E43251DBE1F365FD08', '2023-09-11 13:54:47', '2023-09-12 14:40:38', '137.97.102.191', 0, 1, 25, 296, 0, 0, 0, 1296.48, -1273.73, 14.518, 1293.08, -1272.06, 13.113, 89.437, 0, 0, 13000, 2000, 0, 1, 0, 40, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '268767', '0', 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 15, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695046089, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 87, 163, 82, 33, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'âž² â«·â«¸ð•¾ð–†ð–˜ð–šð–ð', 398, 759306569094529064, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(129, 'Stalin_Nobzz', '3FE8CE89747F49D4AC4FC37D42D654FCC18C05379B5498E5BECFB50E55F1555B53BBBBA46A52E2FEC7E0F9735060B8E70F198F85B89FC7967407CE0AA0A44A8D', '2023-09-11 16:38:56', '2023-09-11 16:38:56', '42.107.192.193', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stalin_nobzz', 0, 857593265872044033, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(130, 'Tony_Ikka', 'D291D9D8823723017880C20B873D72705F7A2610F9AD3E7812C22710486010D2114D50D68E77F3173F6B6AA9ADCF16D18EE2D843A81285FE1675B46E5CDE75F2', '2023-09-11 16:39:17', '2023-09-11 16:39:17', '42.111.241.120', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(131, 'Asg_Chandru', 'C2595B927595501974E194C5C2265EDF1E1DA9AC24FDD4935360605E8D9CBF8B28A95E3AFE81B77BB8FB10F69B13D7FE3BC721275AB2E526CB4C06A943AA20FB', '2023-09-11 16:40:13', '2023-09-11 16:40:13', '106.200.92.20', 0, 1, 23, 299, 0, 0, 0, 1458.15, -1009.66, 27.443, 1458.07, -1010.1, 26.844, 169.553, 0, 0, 13000, 52000, 0, 1, 0, 12, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '254239', '10441', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695055427, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 96, 71, 95, 101, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tva_chandran', 0, 732175433726164993, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(132, 'Asg_Usman', '22DC528FA5CBFB84772D397DA52FCCF226F61EDA68CCB7E0355A628C78F63EEE0A47367D83CCAA969E818D563EC5B071A641AB646DF647A690368A78A80F7974', '2023-09-11 16:41:21', '2023-09-11 16:41:21', '43.229.89.126', 0, 1, 18, 230, 0, 0, 0, 1123.15, -1383.13, 15.141, 1122.42, -1387.72, 13.694, 104.137, 0, 0, 13000, 2000, 0, 1, 0, 14, 0, 0, 'None', 0, 93, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '839237', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695055544, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 53, 94, 123, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'sharhan', 4323, 1106229852824162305, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(133, 'Asg_Tony', 'D291D9D8823723017880C20B873D72705F7A2610F9AD3E7812C22710486010D2114D50D68E77F3173F6B6AA9ADCF16D18EE2D843A81285FE1675B46E5CDE75F2', '2023-09-11 16:41:27', '2023-09-13 13:53:26', '42.106.180.25', 0, 1, 20, 120, 0, 0, 0, 1221.53, -1302.08, 13.762, 1221.47, -1298.59, 12.987, 8.468, 0, 0, 13000, 2000, 0, 1, 0, 17, 0, 0, 'None', 0, 98, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '139065', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695055451, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 127, 93, 67, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'tony____', 0, 991006924210315334, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(134, 'Asg_Stalin', '3FE8CE89747F49D4AC4FC37D42D654FCC18C05379B5498E5BECFB50E55F1555B53BBBBA46A52E2FEC7E0F9735060B8E70F198F85B89FC7967407CE0AA0A44A8D', '2023-09-11 16:41:47', '2023-09-12 04:22:18', '42.106.188.134', 0, 1, 13, 299, 0, 0, 0, 1223.46, -1296.2, 14.392, 1225.24, -1299.03, 12.987, 218.934, 0, 0, 13000, 2000, 0, 1, 0, 10, 0, 0, 'None', 0, 95, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '923829', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695055556, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 97, 120, 96, 110, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stalin_nobzz', 0, 857593265872044033, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(135, 'Dorad_Asg', '896FA8D5A0EFF771DD7B5D5145C0C86AAAA81959BDD1106A7AE37548E27059CEAC887BCE7E41FDF5399FACED2181CE68DC17CA3BE429057A7F1C43A6C9CF7B04', '2023-09-11 16:50:59', '2023-09-11 16:50:59', '103.151.188.39', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ig.doradgaming', 0, 819188728328618054, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(136, 'REXY_BOSS', '1DE4B66C2C5C442351F538F83922138C820AC81E90BBFC24D7BAEC08A6E2F3C7F2623A3D4090822F7C516BBCB99CAC6AA3C1D2213D429CEDC636907D2E6E5CE2', '2023-09-13 01:49:56', '2023-09-13 01:49:56', '42.106.189.3', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(137, 'Zx_Menny', '442909008E0A67F798F452DA2E4A9E58EB570F360CC823EC233B4C2879D2925BE780399E05C5CC52770921328CDD35B3DB6C9D140818F067B2CA3C20F01C135E', '2023-09-13 08:33:55', '2023-09-22 23:14:35', '152.58.200.104', 0, 1, 28, 120, 0, 0, 0, -1638.91, 1205.14, 8.403, -1635.74, 1204.34, 7.188, 260.497, 0, 0, 13000, 2000, 0, 1, 0, 66, 0, 0, 'None', 0, 123, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 1, 'None', 0, '265708', '0', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1694926070, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 77, 93, 70, 103, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'KEMP', 151, 809293290397892638, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(138, 'LEO_NARDO', '3F37A12D4C60276462E284F3BCEBCDB53C847AC5A669C53009CEC9465C73F74D012BC7EE7FAD8D55079BDCFB968B32B4F3AEAE41A3C7D7738807072A58204080', '2023-09-13 16:15:03', '2023-09-25 13:36:20', '42.106.190.119', 0, 1, 25, 142, 0, 0, 0, 100.198, -1533.5, 6.877, 104.323, -1533.94, 6.354, 232.716, 0, 0, 13000, 2000, 0, 1, 0, 100, 0, 0, 'None', 0, 90, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '669764', '0', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 124, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 60, 18, 48, 58, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'rexy_378', 0, 1019601897704935444, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(139, 'Jake_Paul', 'E5E3E57C74F8519419C0B71E48DE7A44F302DEC29BD964ECDB41D2AA902AAD6E1134DDDEF4BEB44BA9683B07352088F295F84FAFAD2DA22D36848E471E8F4834', '2023-09-13 16:18:04', '2023-09-26 20:29:25', '116.68.102.210', 0, 1, 25, 299, 0, 0, 0, 561.943, -1290.23, 16.904, 563.204, -1293.31, 17.248, 226.255, 0, 0, 13000, 2000, 0, 1, 0, 27, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '669751', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 168, 89, 98, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'JAKEPAUL', 6788, 916973928956719134, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`) VALUES
(140, 'LEI_NARDO', '778E9F6F65947421410D4CC54F02D5DCDC0B1C3648F3E60BECDA49B21A1C312FD971FF3F873493612FB59030218EE4163FE1F9BB2DF8E7737B0DD124BAE46FA5', '2023-09-13 17:19:53', '2023-09-13 17:19:53', '42.106.188.157', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'rexy_378', 0, 1019601897704935444, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(141, 'Highrange_Vasco', '4AC92BAF8FAE26447D8A17EC8A5FEA25F9D1696F2794C16300002DA0914A26BCFE930860B93B17F9AC1D20EDB4A3E00768FD4797E1496B74278A1447D4808399', '2023-09-14 12:30:31', '2023-09-14 12:30:31', '1.39.116.84', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ð•ð€ð’ð‚ðŽ', 3090, 857197447284260874, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(142, 'Cv_Aman', 'F08849F8B3772EE79361318DCA96E61B6B7F21A12E73A2602F62A124299F5D0A5656A0A6CBFEFA6B91977C6A03EEBB538CEF85326B0A2EC2C6C1B6C4E4C84559', '2023-09-14 13:22:27', '2023-09-14 13:22:27', '103.166.244.76', 0, 1, 19, 299, 0, 0, 0, 2054.31, -1900.82, 15.678, 2055.34, -1903.8, 13.547, 212.951, 0, 0, 13000, 2000, 0, 1, 0, 30, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '510764', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695302709, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 90, 81, 87, 91, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'diprugaming', 0, 1133002779762376734, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(143, 'Sarakk_Annan', '4FF61ECE9756BA2986FEC75F8BAAA059AA0B8A460E46A9B4E2099A03F1465571482842A146C8FCE9685D2B489B3D2D898739A3424A014E358CFCC3E6A2E8FE8D', '2023-09-14 14:08:13', '2023-09-14 14:08:13', '27.63.235.123', 0, 1, 25, 299, 0, 0, 0, 1112.44, -1378.31, 15.202, 1113.75, -1378.85, 14.281, 255.627, 0, 0, 13000, 2000, 0, 1, 0, 8, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '612869', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695305424, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 133, 97, 83, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Sulthan_Carloz', 6175, 948857273277644820, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(144, 'Romeo_Jackz', 'A0A0B7D55625F573BE8657811473FDB7780DD9DC5476D176C0DDC5439C0811509681F2DE4E81FE94E2F728B1331DFA24F29918D46C1AE523DD11C488E6A94E72', '2023-09-14 14:19:07', '2023-09-14 14:19:07', '117.230.92.123', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'xgulanx', 0, 1097496701566206044, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(145, 'Minnel_Star', 'E52D67DA607991D14F57DB7EA9F19F8781842302DBBAB5D353B305FE09E4B51320FFDEE701A176CB21D3DB173E560AB37E4B008B534A6D0557B3839D7FBED60A', '2023-09-14 14:40:11', '2023-09-14 14:40:11', '103.137.174.156', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(146, 'Subhiksha_Miri', 'E52D67DA607991D14F57DB7EA9F19F8781842302DBBAB5D353B305FE09E4B51320FFDEE701A176CB21D3DB173E560AB37E4B008B534A6D0557B3839D7FBED60A', '2023-09-14 14:41:29', '2023-09-26 23:35:31', '103.137.174.150', 0, 1, 19, 1, 0, 0, 0, 1500.32, -1696.85, 14.885, 1501.4, -1697.1, 13.355, 258.635, 0, 0, 13000, 2002, 0, 1, 2, 78, 2, 0, 'None', 0, 56, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '334805', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 27, 53, 67, 73, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '.subhiksha', 0, 697821654117646387, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(147, 'Razz_Pq', '6F5ED6F3DC4533E18263478F7D34A9D4CE6B8DA296E183FA4A9173D608765AB90CFFE88B408DD1E9D3576E41F0ECC86628FE8B3BD644501D13CC831641310D7E', '2023-09-14 18:09:22', '2023-09-29 00:43:20', '103.184.239.183', 0, 1, 29, 299, 0, 0, 0, 1181.57, -1315.03, 15.845, 1180.84, -1322.46, 13.585, 174.371, 0, 0, 13000, 1801, 0, 1, 1, 39, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '773233', '1843', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 71, 160, 58, 30, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'razzxop', 0, 808354521801031793, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(148, 'Alexander_X', 'B59D415EEA867601A01539E8A9487F0857033777599B96A8B3C41FD5A33DE6FF149F5B73FB8115DCAFCACB388406B2F14AF94630A79C916CBDA415684699842D', '2023-09-14 19:11:25', '2023-09-14 19:11:25', '103.176.185.102', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '_a_1_e_x_', 0, 995286072474992650, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(149, 'Steve_Vava', '9DE3176A537E2DC98C16C97A20902A6BF1779B263BB2B13C2AD4DF897B4A331EDC682DDB793A3220CDF9C25137A354BD959379346297C0E0E3BD81A2B22B8C7E', '2023-09-15 11:16:52', '2023-09-15 11:16:52', '103.157.167.122', 0, 1, 19, 299, 0, 0, 0, 1916.4, 2109.02, 11.619, 1915.41, 2110.29, 10.82, 6.403, 0, 0, 13000, 2000, 0, 1, 0, 5, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695381649, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 99, 162, 98, 72, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '_amst3ve_', 0, 809082659501375499, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(150, 'Rexto_Annan', '4E0658D00F47D86D19A0E792E4BB94B16DB2E902D307DA5637F57CF60E7A174CB4BB6D7095621745B2065DF0C87B77AF69F5D0FBD63359AD3CC6B72F076C3E1E', '2023-09-15 12:55:33', '2023-09-17 15:12:06', '106.194.38.160', 0, 1, 19, 118, 0, 0, 0, 1306.41, -1383.3, 15.096, 1112.22, -1435.66, 15.355, 148.171, 0, 0, 13000, 2000, 0, 1, 0, 32, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '931841', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695390655, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 99, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 89, 157, 85, 77, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'rexto05', 0, 1147153518340362270, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(151, 'Lavino__Lgn', 'F962B0DF8F61CA04EB5694D9CFE96904FA49942B838194AD26C8707E0D292FE4407AF6C397D3D7B5827738F12324439BDDCD85DF6E119DE2D3028E278582962D', '2023-09-15 13:55:02', '2023-09-15 13:55:02', '49.15.136.128', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(152, 'Levinho__Lgn', '03E9D969043F04AD715E4F55E47777725121FEFF7AF54D5F8D18469AA8E8D425DEA909EA73873BC415BFEC3417EB7A1D66E47E0EBBC0372FA2A8647D5C965821', '2023-09-15 14:48:43', '2023-09-15 14:48:43', '49.15.136.128', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(153, 'Akku_Kichu', '86F45C2FF75A2F9F4D4FCA3AF7D0162D233A1C59720CF49B70C054790294C9D87665592676E698E84F8229655E754FACEA50FD53F60057420615E8E9ED9C8FCD', '2023-09-16 09:25:43', '2023-09-16 09:25:43', '111.92.22.24', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(154, 'Manik_Basha', 'E79C2C35E7CCC7B71476DE8EEFBE1DB468F822E3814D3D5D4E4D7A3B5C1B600834B96DAC1DC2AA5A63A4218F652814A8F5A8534364F33BD05574E2ADD5F0D639', '2023-09-18 17:07:35', '2023-09-18 17:07:35', '103.175.88.58', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(155, 'Omega_Ftp', '4677A3F08464FD31E23BF3354E95125C600B694044074215DA3B0B005244938794BD160D9E7DEFF34F06185BF9A6B316EBC2D9B31B5AD0CB3DC941092BC174CC', '2023-09-18 19:47:29', '2023-09-18 19:47:29', '1.39.75.233', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(156, 'Sanju_Lal', '3033D63760A3E8A241FBCA08D2E68260C2146415F3FF3BF2668AA3F99F92CE98C31C661FAE5546B2888677DDCDF6202CFFD75FB3F642FCC03491711B35AF783D', '2023-09-18 21:18:55', '2023-09-18 23:26:30', '103.149.159.53', 0, 1, 23, 33, 0, 0, 0, 1208.93, -1382.45, 14.165, 1214.06, -1381.2, 13.429, 359.309, 0, 0, 13000, 51140, 0, 1, 2, 32, 2, 0, 'None', 0, 70, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '735481', '9749', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695657598, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66, 21, 56, 81, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(157, 'Blind_Kuttappan', 'C5EAA02A538C9685C1A8E04B5775E41FC4377F100AFF53493C0F0987654C13F5BBFB7B2162641802522382AE001B68C5E53E9D452D8C34BDF38B54DF93C7F53D', '2023-09-19 16:30:02', '2023-09-19 16:34:30', '103.149.158.195', 0, 1, 20, 299, 0, 0, 0, 1231.41, -1376.58, 14.184, 1234.9, -1376.82, 12.987, 258.278, 0, 0, 13000, 6000, 0, 1, 0, 17, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '839919', '2684', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695726355, 1695208545, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 95, 11, 94, 81, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'jokzzzop', 0, 769590167194435615, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(158, 'Adhi_Xd', '6BF859DB91297ABF8A33206A4EC555BF4AD682DB63646819D62837BA9C2CC92C05E763533748A9E9D6D2827C9FA86E1B8C220F721059466A5282BE2F63250387', '2023-09-19 21:28:29', '2023-09-19 21:28:29', '42.108.124.2', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(159, 'Shambu_Sing', 'AB379B777555966ACBDFB5DE071D37E337A1FD9C9B4CF3E60576DB443A68D7C93635340E46CA70982DC0E031C88BFACEDE837719C2BCE1A411EBD01E271ECFDB', '2023-09-20 23:24:22', '2023-09-20 23:24:22', '103.140.16.45', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(160, 'Mr_Dommy', '12532B7DCB3DC81055FB710E2023DB810269DB26CD04804EF9CC7B6E70EEEC4170DCE99762A0C96EF1B5FB0C86E61DF6F88F3121D4FFFCA913C863CE1930AA80', '2023-09-22 19:11:44', '2023-09-25 21:08:03', '1.39.98.73', 0, 1, 26, 4, 0, 0, 0, 723.621, -1440.29, 14.634, 721.73, -1440.45, 13.532, 138.65, 0, 0, 13000, 2001, 0, 1, 1, 21, 1, 0, 'None', 0, 91, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '249920', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1695995439, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 80, 7, 74, 27, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dommy73', 0, 1085635871711182928, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(161, 'Iva_Chottunambudiri', 'C5D3021239766A10F72155B067790C6DC3D19CF3D9CBC78C8CC71090B1607BD809D8463118FF7434B369D5A7534FB6585427F5E0DFE1AB8509EA6C3D822468FF', '2023-09-23 10:55:20', '2023-09-23 10:55:20', '223.239.32.118', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(162, 'Sarakk_Dany', 'D6DDC9EDD42B2E9B4F227BBF6D8642F50912BA11C759ED62EEFFA45BF807257B8B7DA4736C555CC12302E4FACA88E4DAF26BFCD87E2ADBA2500B4E1DFC57B385', '2023-09-23 17:47:12', '2023-09-24 20:41:11', '49.15.138.191', 0, 1, 21, 299, 0, 0, 0, 1129.37, -1496.14, 23.926, 1127.66, -1494.04, 22.769, 43.201, 0, 0, 13000, 2000, 0, 1, 0, 17, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696141729, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 137, 92, 117, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dmtpsycho', 0, 998934179901362326, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(163, 'Mrr_Izumi', 'AB379B777555966ACBDFB5DE071D37E337A1FD9C9B4CF3E60576DB443A68D7C93635340E46CA70982DC0E031C88BFACEDE837719C2BCE1A411EBD01E271ECFDB', '2023-09-24 20:03:01', '2023-09-24 20:03:01', '103.140.16.45', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(164, 'Chekuthan_Lazer', '37BEBC50C88D64CD539EF6C69D3DF0F9EAFB0768F0377E2F1470B235564E7EFA967048E5D8E0911FD2B9C8A8E90C52D98691145ECA4B0B0B120E0218180ABA1A', '2023-09-25 17:57:44', '2023-09-29 17:51:28', '103.203.73.180', 0, 1, 14, 299, 0, 0, 0, 475.632, -1498.97, 21.133, 476.609, -1498.95, 20.483, 271.248, 0, 0, 13000, 2002, 0, 1, 2, 15, 2, 0, 'None', 0, 73, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696336040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 54, 135, 63, 25, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'shameer0633', -1, 1155831563091705897, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(165, 'Chekuttan_vasu', '3408A3716FA98399A3487D5922A89F205661B4B61928CE38462B224F9A1641B8C1872BF1B84FA30E05D2E043EBAE303A251859B210713448D523D6F45BCCC26B', '2023-09-25 18:11:18', '2023-09-28 17:34:48', '103.203.72.173', 0, 1, 14, 299, 0, 0, 0, 822.142, -1389.12, 14.823, 417.267, -1723.71, 8.704, 288.773, 0, 0, 13000, 2003, 0, 1, 3, 12, 3, 0, 'None', 0, 61, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696333458, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 36, 105, 43, 66, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, '.shadin.', -1, 1155832516251504690, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(166, 'Ammukutty_Carlos', 'D56A71E417CB94084D4C22C984DE84FA8916F2C1F4B2E0B08C8B5FF98DDF595FA8D7CA4848E25D2A9A8DD528F3ABCD8FDA08A62DC4F3B222212F81BF84940329', '2023-09-25 21:09:31', '2023-09-27 20:22:56', '157.44.145.143', 0, 2, 19, 91, 0, 0, 0, 618.967, -1422.27, 16.053, 617.753, -1416.04, 13.155, 281.494, 0, 0, 13000, 2001, 0, 1, 1, 45, 1, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 1, 'None', 0, '948032', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696266441, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 167, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 72, 22, 61, 112, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'blindkidoo', -1, 1062705018148503592, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(167, 'Tg_David', '0D66F5D638AECF1C1F1FA6BD12BB730EFED59DC39D2764BD7F7464924721FBF2748C6F4C1C403B8A2364FB0BF546B62CEE8CC905DD714E2D9B965000B15BF7BE', '2023-09-25 21:10:12', '2023-09-30 00:43:36', '137.97.69.125', 0, 1, 24, 247, 0, 0, 0, 909.633, 1902.64, 11.895, 913.539, 1903.02, 10.82, 287.486, 2, 4000390, 12250, 505085, 0, 3, 5, 41, 17, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '467120', '10995', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696262365, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 6, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 30, 2153.64, -1660.02, 15.086, 34.732, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Raju_Annan', 'chuma', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 48, 40, 26, 19, 0, 0, 0, 0, 293, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1698594839, 1, 0, 'grxdk', -1, 748103541398306826, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(168, 'Tg_Wolf', '32915328B7610F14084A19E73CF20B62DEB8626D2A10FE613A79A2D43E10119A097921CD0C2F7246AEB7ACAE7D2010CEB6EC3A56BC6DBF791C253C4ABFCF26D3', '2023-09-25 21:13:12', '2023-09-29 23:45:29', '59.99.39.242', 0, 1, 21, 23, 0, 0, 0, -339.504, -1374.92, 15.993, -344.137, -1378.03, 15.078, 36.598, 0, 0, 12700, 1408829, 5856, 2, 16, 3, 20, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '665274', '7403', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696319194, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 5, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'Raju_Annan', 'chumma', 1, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 98, 153, 94, 3, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1698594850, 1, 0, 'm7__wolf', -1, 1016968165101674506, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(169, 'Tg_Sangi', '07282F9BECB5940BA840E2D5BD94BB0603C24EFEACFA8F5EB0BD1D0A19E63993ED106CD1EC4FAAFD3B1491E20C59E173271074F3D54167DA861D3539A41DF47B', '2023-09-25 22:03:42', '2023-09-25 22:03:42', '103.175.89.84', 0, 1, 18, 299, 0, 0, 0, 1142.19, -1365.9, 15.277, 1145.44, -1364.87, 13.723, 306.093, 0, 0, 13000, 2000, 0, 1, 0, 24, 0, 0, 'None', 0, 94, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '552399', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696265471, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 47, 90, 107, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'sangi111', -1, 969554924377636914, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(170, 'Pichathi_Shaji', '5F079D79AB0F2D3FD3750A524C3FE349D8D3C425EBDC95E1438EFFB54320CDC359B619F802F8EDEBDA9DA3CD763C0DCB514B1D0274327279E288B1D612881CD5', '2023-09-26 13:18:15', '2023-09-29 16:17:51', '42.106.180.99', 0, 1, 25, 299, 0, 0, 0, 1215.75, -1314.66, 14.765, 1215.69, -1311.21, 13.562, 171.392, 0, 0, 13000, 2000, 0, 1, 0, 23, 0, 0, 'None', 0, 226, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '799771', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696319631, 1696070877, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 154, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 6, 90, 66, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'mandracgaming', -1, 1026575812998221895, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(171, 'Bhaskar_Patelar', '4677A3F08464FD31E23BF3354E95125C600B694044074215DA3B0B005244938794BD160D9E7DEFF34F06185BF9A6B316EBC2D9B31B5AD0CB3DC941092BC174CC', '2023-09-26 19:44:16', '2023-09-26 19:44:16', '157.44.180.213', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'omega8881', -1, 765089842890932234, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(172, 'Petter_Griffin', 'A67FB9D1B5CE0B47026759C20268C0304B26629AADF1C328EA80EED7D2D2FA2AE060E2510CCD91B557BE837BC52AE6A1041252833F3C704B7D2E8E4598E40804', '2023-09-26 19:45:47', '2023-09-26 19:45:47', '157.45.158.12', 0, 1, 21, 299, 0, 0, 0, 2123.53, 2011.51, 11.46, 2123.38, 2014.96, 10.672, 357.717, 0, 0, 13000, 2000, 0, 1, 0, 12, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696344604, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 96, 73, 95, 103, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Petter_Griffin', -1, 754297541394169896, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `users` (`uid`, `username`, `password`, `regdate`, `lastlogin`, `ip`, `setup`, `gender`, `age`, `skin`, `BirthYear`, `BirthMonth`, `BirthDay`, `camera_x`, `camera_y`, `camera_z`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `interior`, `world`, `cash`, `bank`, `paycheck`, `level`, `exp`, `minutes`, `hours`, `adminlevel`, `adminname`, `helperlevel`, `health`, `armor`, `upgradepoints`, `warnings`, `injured`, `hospital`, `spawnhealth`, `spawnarmor`, `jailtype`, `jailtime`, `newbiemuted`, `helpmuted`, `admuted`, `livemuted`, `globalmuted`, `reportmuted`, `reportwarns`, `fightstyle`, `locked`, `accent`, `cookies`, `phone`, `atm`, `job`, `secondjob`, `crimes`, `arrested`, `wantedlevel`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `seeds`, `ephedrine`, `muriaticacid`, `bakingsoda`, `cigars`, `burger`, `pizza`, `milk`, `freshwater`, `water`, `walkietalkie`, `channel`, `rentinghouse`, `spraycans`, `boombox`, `mp3player`, `phonebook`, `fishingrod`, `fishingbait`, `fishweight`, `components`, `courierskill`, `fishingskill`, `guardskill`, `weaponskill`, `mechanicskill`, `lawyerskill`, `smugglerskill`, `toggletextdraws`, `toggleooc`, `togglephone`, `toggleadmin`, `togglehelper`, `togglenewbie`, `togglewt`, `toggleradio`, `togglevip`, `togglemusic`, `togglefaction`, `togglegang`, `togglenews`, `toggleglobal`, `togglecam`, `carlicense`, `vippackage`, `viptime`, `vipcooldown`, `weapon_0`, `weapon_1`, `weapon_2`, `weapon_3`, `weapon_4`, `weapon_5`, `weapon_6`, `weapon_7`, `weapon_8`, `weapon_9`, `weapon_10`, `weapon_11`, `weapon_12`, `ammo_0`, `ammo_1`, `ammo_2`, `ammo_3`, `ammo_4`, `ammo_5`, `ammo_6`, `ammo_7`, `ammo_8`, `ammo_9`, `ammo_10`, `ammo_11`, `ammo_12`, `faction`, `gang`, `factionrank`, `gangrank`, `division`, `contracted`, `contractby`, `bombs`, `completedhits`, `failedhits`, `reports`, `helprequests`, `speedometer`, `factionmod`, `gangmod`, `banappealer`, `potplanted`, `pottime`, `potgrams`, `pot_x`, `pot_y`, `pot_z`, `pot_a`, `inventoryupgrade`, `addictupgrade`, `traderupgrade`, `assetupgrade`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `ammotype`, `ammoweapon`, `dmwarnings`, `weaponrestricted`, `referral_uid`, `refercount`, `watch`, `gps`, `prisonedby`, `prisonreason`, `togglehud`, `clothes`, `showturfs`, `showlands`, `watchon`, `gpson`, `doublexp`, `couriercooldown`, `pizzacooldown`, `detectivecooldown`, `duty`, `bandana`, `detectiveskill`, `gascan`, `refunded`, `backpack`, `bpcash`, `bpmaterials`, `bppot`, `bpcrack`, `bpmeth`, `bppainkillers`, `bpweapon_0`, `bpweapon_1`, `bpweapon_2`, `bpweapon_3`, `bpweapon_4`, `bpweapon_5`, `bpweapon_6`, `bpweapon_7`, `bpweapon_8`, `bpweapon_9`, `bpweapon_10`, `bpweapon_11`, `bpweapon_12`, `bpweapon_13`, `bpweapon_14`, `bphpammo`, `bppoisonammo`, `bpfmjammo`, `formeradmin`, `deathcooldown`, `hunger`, `hungertimer`, `thirst`, `thirsttimer`, `covid`, `covidtimer`, `totalpatients`, `totalfires`, `rarecooldown`, `customtitle`, `customcolor`, `callsign`, `mask`, `diamonds`, `blindfold`, `rope`, `insurance`, `passport`, `passportname`, `passportlevel`, `passportskin`, `passportphone`, `marriedto`, `newbies`, `chatanim`, `Lottery`, `LotteryB`, `flashlight`, `candy`, `investor`, `bitcoins`, `thiefskill`, `thiefcooldown`, `cocainecooldown`, `gunlicense`, `dirtycash`, `comserv`, `groupleader`, `crew`, `pgroup`, `drugwater`, `drugpot`, `drugcrack`, `drugmuriatic`, `drughydrogen`, `drugbattery`, `drugacetone`, `drugethyl`, `drugsulfuric`, `druglithium`, `drugiodine`, `drugopium`, `drugamphetamine`, `drugbenzodioxol`, `gunlicensedate`, `nationalid`, `firstaid`, `discordname`, `discordtag`, `discordid`, `dcsetup`, `task1`, `task2`, `task3`, `task4`, `task5`, `claimed1`, `claimed2`, `claimed3`, `claimed4`, `claimed5`, `facemask`, `fmtime`, `srfine`, `brfine`, `idfine`, `ipfine`, `pifine`, `ring1`, `ring2`, `ring3`, `pendrive`, `laptop`, `c4bomb`, `robcard`, `robocard`, `medkit`, `repairkit`, `bandage`, `gold`, `suicase`, `refund`, `bizcard`, `housecard`, `normalcarcard`, `normalbikecard`, `sportvehcard`, `rarevehcard`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`) VALUES
(173, 'John_Wick', '08E5412DF1A51A4B886ADAE2DD94F064121A7BD9E61C3B8213B5108F07711090F77486994F90098418560E0B502C186A9B3CBA2918D5692DB1AB26B423B827A2', '2023-09-26 20:29:09', '2023-09-28 08:51:31', '103.42.196.88', 0, 1, 17, 6, 0, 0, 0, -1863.95, -1608.2, 22.59, -1863.26, -1609.46, 21.758, 206.876, 0, 0, 13000, 16303, 0, 1, 2, 10, 2, 0, 'None', 0, 79, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '430269', '0', 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696435360, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 71, 111, 62, 101, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'aswin6354', -1, 763472086021832704, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(174, 'Tg_Sanju', '6977D996FE8C5594C559802E5F3C0AFDBB684CD064DB4946837F31B8A022CA24289968FED3DEABB3117475D4E1116182604E8EEB3CD5F82B37B0CD442229E928', '2023-09-27 23:22:40', '2023-09-29 23:16:58', '49.37.232.2', 0, 1, 20, 7, 0, 0, 0, -194.833, -1337.43, 9.016, -196.74, -1342.38, 7.653, 155.157, 0, 0, 13000, 119788, 2797, 1, 3, 9, 3, 0, 'None', 0, 89.68, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '399772', '0', 11, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696521636, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43, 73, 40, 22, 0, 0, 0, 0, 11663, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 'RC SANJUâ¹â¹â¹', -1, 895965281531334678, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(175, 'Nozy_X', '9B98B839810DC0A7022751E87D9131D0C88ECE2896602475779843DAF1211752DD28CE18C10D8F60B752CE433237F4D307E8A93D15D952034C3F51F404BFEBFC', '2023-09-27 23:37:21', '2023-09-27 23:37:21', '137.97.83.43', 0, 1, 22, 299, 0, 0, 0, 821.522, -1345.45, 14.436, 822.351, -1348.78, 13.526, 161.679, 0, 0, 13000, 2000, 0, 1, 0, 2, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696521905, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 122, 100, 122, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gazzeee_11', -1, 934759465494921236, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(176, 'Tg_Charley', '605D079C3BCEF8A5FAC2FC12E45491DAD14C7172D854EBE2BDA1A2341C56662B5E4C3F0BB71B30693FA500A9741AA1F289DBC13207F4FEA08F4906C33D9672E0', '2023-09-28 01:25:13', '2023-09-30 10:58:41', '157.46.143.74', 0, 1, 21, 185, 0, 0, 0, -1854.98, -1634.18, 22.85, -1855.81, -1629.21, 22.748, 12.478, 0, 0, 12250, 34402, 31696, 3, 7, 23, 19, 0, 'None', 0, 50, 100, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 'None', 0, '768808', '7698', 5, -1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1696484145, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 5, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 30, 2148, -1671.68, 15.086, 4.239, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 12, 28, 76, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1698594577, 1, 0, 'STARLORD', -1, 913746539837538324, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(177, 'Tg_Drago', 'DF6886CC7611D450351C218E71CFAE2CA22C5D67066AEDF36E64A856D87F7923F43C587ECFE3F1953851484053E4E1180FB8208433A31D89E7CE768590EEEF6D', '2023-09-29 10:48:11', '2023-09-29 10:48:11', '157.46.174.195', 1, 1, 18, 299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13000, 2000, 0, 1, 0, 0, 0, 0, 'None', 0, 100, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 'None', 0, '0', '0', -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 'Nobody', 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'No-one', 'None', 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 100, 0, 0, 0, 0, 0, 0, '0', '0', '0', 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'none', -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
(1, 76, 'Ml_Mathen', 521, 0, 0, 0, 0, 0, 'None', 100, 976.721, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(2, 77, 'Mr_Dinkan', 521, 0, 0, 0, 0, 0, 'None', 48, 762.562, 2051.5, -1911.74, 13.143, 68.066, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 79, 'Lsd_Saleo', 521, 0, 0, 0, 0, 0, 'None', 87, 969.802, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 78, 'Sunny_Kuttan', 521, 0, 0, 0, 0, 0, 'None', 89, 998.002, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 81, 'Asg_Jokey', 521, 0, 0, 0, 0, 0, 'None', 97, 933, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6, 83, 'Asg_Loki', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 87, 'Devil_Dude', 521, 0, 0, 0, 0, 0, 'None', 43, 968.198, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(9, 82, 'Tony_Kuttan', 521, 0, 0, 0, 0, 0, 'None', 87, 925.037, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, 88, 'Henry_Fok', 521, 0, 228, 0, 0, 0, 'None', 92, 932.261, 1116.15, -1384.63, 13.341, 326.203, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(11, 80, 'Kotta_Damu', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, 90, 'Chucha_Xxx', 521, 0, 0, 0, 0, 0, 'None', 91, 954.973, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 92, 'Luttappi_Gm', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, 93, 'Noxi_Op', 521, 0, 0, 0, 0, 0, 'None', 68, 919.601, 267.154, 1382.66, 10.145, 144.687, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(16, 91, 'Chekuthan_Lazar', 521, 0, 0, 0, 0, 0, 'None', 99, 868.536, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(17, 94, 'Fafa_Zxz', 521, 0, 0, 0, 0, 0, 'None', 72, 789.746, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(37, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 84, 951.687, -376.886, -1438.44, 26.748, 185.65, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(38, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 100, 1000, -377.272, -1421.02, 26.712, 22.617, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(39, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 100, 993.997, -376.744, -1422.3, 26.741, 15.868, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(40, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2188.41, -1979.97, 14.103, 278.589, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(41, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2191.92, -1979.12, 14.073, 278.561, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(42, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2193.04, -1979.24, 14.065, 114.957, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(43, 0, 'Nobody', 482, 0, 0, 0, 0, 0, 'None', 82, 834.086, 702.151, -1426.64, 13.929, 269.596, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(44, 0, 'Nobody', 579, 0, 0, 0, 0, 0, 'None', 89, 953.332, 701.843, -1423.27, 13.744, 270.967, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(45, 0, 'Nobody', 554, 0, 0, 0, 0, 0, 'None', 99, 821.604, 702.101, -1419.65, 13.89, 270.469, 3, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(46, 0, 'Nobody', 522, 0, 0, 0, 0, 0, 'None', 100, 1000, 698.976, -1431.69, 13.319, 298.308, 0, 3, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(47, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 96, 987.103, 1530.59, -1662.96, 13.104, 13.761, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(48, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 79, 863.509, 1565.71, -1630.51, 13.1, 89.459, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(49, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 73, 754.713, 1553.21, -1628.34, 13.104, 262.868, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(50, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 56, 717.656, 1599.36, -1700.06, 5.613, 91.411, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(51, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 100, 1000, 1599.42, -1703.77, 5.612, 90.923, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(52, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 100, 1000, 1594.76, -1709.89, 5.613, 3.384, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(53, 0, 'Nobody', 596, 0, 0, 0, 0, 0, 'None', 87, 864.595, -715.766, -1007.12, 74.126, 295.31, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(54, 0, 'Nobody', 427, 0, 0, 0, 0, 0, 'None', 92, 1000, 1579.42, -1710.79, 6.022, 355.496, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(55, 0, 'Nobody', 427, 0, 0, 0, 0, 0, 'None', 93, 996, 1574.17, -1709.57, 6.023, 5.724, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(56, 0, 'Nobody', 427, 0, 0, 0, 0, 0, 'None', 95, 999.591, 1570.35, -1709.62, 6.022, 1.512, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(57, 0, 'Nobody', 599, 0, 0, 0, 0, 0, 'None', 88, 935.46, 1564.68, -1711.78, 6.079, 355.548, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(58, 0, 'Nobody', 599, 0, 0, 0, 0, 0, 'None', 100, 1000, 1559, -1710.16, 6.082, 352.226, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(59, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 74, 988.135, -381.786, -1380.38, 22.925, 282.321, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(60, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 95, 995.113, -380.195, -1377.12, 22.916, 276.71, -1, -1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(61, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 100, 1000, -382.832, -1374.43, 23.123, 275.951, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(62, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 100, 1000, -380.761, -1371.39, 23.084, 277.481, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(63, 0, 'Nobody', 478, 0, 0, 0, 0, 0, 'None', 99, 1000, -383.407, -1368.98, 23.284, 277.532, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(64, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 95, 973.398, 2097.87, -1792.82, 12.989, 88.842, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(65, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 89, 924.977, 2097.86, -1794.09, 12.989, 86.972, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(66, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 100, 1000, 2097.84, -1795.35, 12.988, 87.803, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(67, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 100, 1000, 2097.76, -1796.67, 12.988, 89.415, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(68, 0, 'Nobody', 448, 0, 0, 0, 0, 0, 'None', 100, 1000, 2097.79, -1798.19, 12.99, 86.41, 175, 175, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(69, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 62, 932.178, 2435.18, -2078.61, 13.613, 180.541, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(70, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 94, 1000, 2440.44, -2079.06, 13.615, 179.314, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(71, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 100, 1000, 2445.44, -2079.5, 13.613, 178.023, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(72, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 93, 849.901, 2450.42, -2079.5, 13.615, 180, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(73, 0, 'Nobody', 414, 0, 0, 0, 0, 0, 'None', 97, 999.533, 2455.87, -2079.44, 13.64, 175.477, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(74, 0, 'Nobody', 414, 0, 0, 0, 0, 0, 'None', 85, 939.106, 2459.7, -2079.9, 13.621, 178.257, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(75, 0, 'Nobody', 414, 0, 0, 0, 0, 0, 'None', 100, 1000, 2429.17, -2105.32, 13.641, 270.137, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(76, 0, 'Nobody', 498, 0, 0, 0, 0, 0, 'None', 100, 1000, 2429.36, -2107.68, 13.615, 272.129, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(77, 0, 'Nobody', 452, 0, 0, 0, 0, 0, 'None', 100, 1000, 192.712, -2017.23, -0.472, 184.888, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(78, 0, 'Nobody', 452, 0, 0, 0, 0, 0, 'None', 94, 930.635, 225.335, -2015.15, -0.51, 177.659, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(79, 0, 'Nobody', 452, 0, 0, 0, 0, 0, 'None', 97, 852.343, 219.645, -1996.6, -0.44, 273.775, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(80, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 975.456, 1753.06, -1863.78, 13.355, 182.018, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(81, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1759.25, -1863.61, 13.354, 180, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(82, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1765.5, -1863.68, 13.354, 178.509, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(83, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1770.26, -1863.58, 13.354, 179.342, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(84, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1755.58, -1846.79, 13.357, 178.158, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(85, 0, 'Nobody', 420, 0, 0, 0, 0, 0, 'None', 100, 1000, 1758.94, -1846.96, 13.357, 180.492, 6, 6, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(86, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2170.78, -1977.67, 14.097, 272.483, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(87, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2167.93, -1981.62, 14.109, 273.922, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(88, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2168.85, -1985.3, 14.094, 268.98, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(89, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2192.31, -1995.27, 14.093, 359.024, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(90, 0, 'Nobody', 408, 0, 0, 0, 0, 0, 'None', 100, 1000, 2188.13, -1996.49, 14.098, 358.119, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(91, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 90, 974.044, 249.586, 1396.12, 11.605, 270.713, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(92, 0, 'Nobody', 515, 0, 0, 0, 0, 0, 'None', 100, 1000, 248.653, 1420.59, 11.59, 269.788, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(93, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 100, 1000, 281.883, 1424.17, 11.173, 91.508, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(94, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 100, 1000, 281.623, 1440.02, 11.17, 88.778, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(95, 0, 'Nobody', 403, 0, 0, 0, 0, 0, 'None', 94, 1000, 250.892, 1371.78, 11.191, 270.878, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(96, 0, 'Nobody', 403, 0, 0, 0, 0, 0, 'None', 100, 1000, 248.143, 1445.38, 11.193, 271.58, 9, 9, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(97, 0, 'Nobody', 525, 0, 0, 0, 0, 0, 'None', 100, 986.123, 1601.07, -1780.56, 13.336, 179.045, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(98, 0, 'Nobody', 525, 0, 0, 0, 0, 0, 'None', 100, 953.529, 1607.67, -1781.75, 13.369, 180.323, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(99, 0, 'Nobody', 525, 0, 0, 0, 0, 0, 'None', 100, 900.138, 1612.84, -1783.16, 13.38, 177.7, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(100, 0, 'Nobody', 463, 0, 0, 0, 0, 0, 'None', 98, 995.32, 1608.62, -1808.8, 13.001, 356.719, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(101, 0, 'Nobody', 463, 0, 0, 0, 0, 0, 'None', 100, 966.203, 1614.67, -1807.74, 13.033, 357.175, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 4, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(102, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 96, 761.537, 282.363, 1426.33, 11.172, 95.017, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(103, 0, 'Nobody', 514, 0, 0, 0, 0, 0, 'None', 74, 989.157, 281.424, 1421.68, 11.158, 93.315, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(104, 96, 'Marshell_Menny', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(105, 99, 'Derry_Annan', 521, 0, 0, 0, 0, 0, 'None', 24, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(106, 101, 'Mr_Parunth_Vasu', 521, 0, 0, 0, 0, 0, 'None', 30, 678.931, 730.289, -1434.87, 13.106, 259.418, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(107, 103, 'Appu_Kuttan', 521, 0, 0, 0, 0, 0, 'None', 96, 905.1, 1208.29, -1336.67, 13.032, 355.607, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(108, 106, 'Suni_Mon', 521, 0, 638, 0, 0, 0, 'None', 17, 861.689, 705.383, -1424.45, 13.103, 168.327, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(109, 104, 'Sarak_Johny', 521, 0, 0, 0, 0, 0, 'None', 100, 996.916, 1229.97, -1294.62, 12.555, 178.968, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(110, 106, 'Suni_Mon', 509, 12000, 0, 0, 0, 0, 'None', 100, 935, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(111, 107, 'Chandra_Boss', 521, 0, 0, 0, 0, 0, 'None', 54, 251, 1107.21, -1384.93, 13.325, 322.641, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(112, 104, 'Sarak_Johny', 562, 100, 0, 0, 0, 0, 'None', 76, 399.622, 2032.19, 1467.15, 10.425, 208.04, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1078, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(113, 93, 'Noxi_Op', 562, 100, 0, 0, 0, 0, 'None', 69, 251, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(114, 89, 'Tony_Joseph', 521, 0, 0, 0, 0, 0, 'None', 98, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(115, 91, 'Chekuthan_Lazar', 562, 100, 807, 0, 0, 0, 'None', 90, 622.841, -85.169, -1726.32, 10.131, 18.372, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(116, 109, 'Jerry_Op', 521, 0, 0, 0, 0, 0, 'None', 25, 948.231, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(117, 85, 'John_Christopher', 562, 100, 0, 1, 0, 0, '1', 100, 1000, 557.867, -1283.98, 17.0007, 0, 0, 0, 0, 0, 0, 18652, 1, 3, 1, 1, 1147, 0, 1038, 1040, 0, 1010, 1037, 1077, 0, 1087, 1172, 1148, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(118, 111, 'Mr_Mack', 521, 0, 1244, 0, 0, 0, 'None', 0, 393.48, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(119, 2, 'Cruz_Annan', 522, 0, 0, 0, 0, 0, 'None', 30, 928, 1283.47, -1273.88, 13.535, 260.688, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(120, 112, 'Mr_Max', 521, 0, 0, 0, 0, 0, 'None', 76, 947.587, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(121, 97, 'Raju_Annan', 521, 0, 0, 0, 0, 0, 'None', 83, 855.93, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(122, 114, 'Tommy_Shelby', 521, 0, 0, 0, 0, 0, 'None', 82, 616.676, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(123, 86, 'Asg_Noah', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(124, 115, 'Edwin_Moses', 521, 0, 0, 0, 0, 0, 'None', 97, 985, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(125, 105, 'Odiyan_Manikya', 521, 0, 0, 0, 0, 0, 'None', 82, 824.013, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(126, 117, 'Sound_Toma', 521, 0, 0, 0, 0, 0, 'None', 93, 924.817, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(127, 116, 'Pothan_Vaava', 510, 1800, 0, 0, 0, 0, 'None', 100, 737.697, 2062.19, -1919.92, 13.12, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(128, 117, 'Sound_Toma', 510, 1800, 0, 0, 0, 0, 'None', 100, 901.714, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(129, 118, 'Parunth_Ak', 521, 0, 0, 0, 0, 0, 'None', 71, 471.186, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(130, 109, 'Jerry_Op', 510, 1800, 0, 0, 0, 0, 'None', 100, 822, 2097.45, -1806.47, 13.158, 83.173, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(131, 110, 'Micheal_Rayyapan', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(132, 122, 'Pokkiri_Thomas', 521, 0, 0, 0, 0, 0, 'None', 94, 967.064, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(133, 88, 'Henry_Fok', 500, 0, 0, 0, 0, 0, 'None', 92, 800.087, 2504.01, -1647.73, 15.151, 158.49, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(134, 0, 'Nobody', 416, 0, 0, 0, 0, 0, 'None', 100, 1000, 1150.93, -1251.88, 14.842, 186.559, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(135, 0, 'Nobody', 416, 0, 0, 0, 0, 0, 'None', 100, 1000, 1150.86, -1251.33, 14.863, 52.796, -1, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(136, 0, 'Nobody', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 1150.8, -1249.75, 14.392, 175.827, 3, 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(137, 0, 'Nobody', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 1151.06, -1250.71, 14.338, 22.447, 3, 5, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(138, 1, 'Simon_Josh', 587, 700000, 100, 0, 0, 0, 'rjryt', 47, 251, 1307.23, -1495.48, 13.273, 329.823, 1, 1, -1, 0, 0, 18649, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(139, 117, 'Sound_Toma', 560, 0, 0, 1, 0, 0, 'None', 97, 869.806, 1175.67, -1342.28, 19.451, 191.936, 6, 6, 1, 0, 0, 18650, 1, 3, 1, 1, 1138, 0, 1032, 1027, 0, 1010, 1029, 1074, 0, 0, 1170, 1141, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(140, 117, 'Sound_Toma', 411, 0, 100, 0, 0, 0, 'None', 96, 1000, 1175.67, -1342.28, 19.451, 191.936, 1, 1, -1, 0, 0, 18652, 1, 3, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 1078, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(141, 85, 'John_Christopher', 492, 310000, 0, 1, 0, 0, '2255', 100, 1000, 1460.43, -1693.88, 13.137, 180, 1, 1, -1, 0, 0, 18652, 1, 3, 0, 1, 1000, 1004, 1006, 0, 0, 1010, 0, 1085, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(142, 126, 'Parunth_Dude', 521, 0, 0, 0, 0, 0, 'None', 27, 1000, 1488.98, -1737.27, 13.039, 120.474, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(143, 127, 'Aibel_Bejoy', 521, 0, 306, 0, 0, 0, 'None', 61, 530.415, -1826.6, -1668.55, 21.376, 292.865, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(144, 128, 'Sasuke_Uchiha', 521, 0, 0, 0, 0, 0, 'None', 87, 986.953, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(145, 131, 'Asg_Chandru', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(146, 133, 'Asg_Tony', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(147, 132, 'Asg_Usman', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(148, 134, 'Asg_Stalin', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(149, 138, 'Leo_Nardo', 521, 0, 0, 0, 0, 0, 'None', 75, 799.673, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(150, 116, 'Pothan_Vaava', 521, 0, 0, 0, 0, 0, 'None', 52, 762.787, 377.512, -2075.65, 7.4, 106.709, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(151, 123, 'Starlord_Ak', 521, 0, 322, 0, 0, 0, 'None', 91, 870.896, 1515.39, -1657.37, 12.892, 271.153, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(152, 142, 'Cv_Aman', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(153, 142, 'Cv_Aman', 579, 100, 0, 0, 0, 0, 'None', 96, 801.739, 562.397, -1283.85, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(154, 143, 'Sarakk_Annan', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(155, 85, 'John_Christopher', 565, 100, 0, 1, 0, 0, '7', 100, 1000, 1460.17, -1719.32, 12.936, 0.922, 0, 0, 2, 0, 0, 18652, 1, 3, 0, 1, 1049, 0, 1053, 1052, 0, 1010, 1045, 1081, 0, 1087, 1152, 1150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(156, 147, 'Razz_Pq', 521, 0, 0, 0, 0, 0, 'None', 100, 994.796, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(157, 137, 'Zx_Menny', 521, 0, 0, 0, 0, 0, 'None', 74, 596.962, -1639.38, 1207.61, 6.759, 209.41, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(158, 149, 'Steve_Vava', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(159, 150, 'Rexto_Annan', 521, 0, 0, 0, 0, 0, 'None', 65, 537.661, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(160, 107, 'Chandra_Boss', 481, 10000, 0, 0, 0, 0, 'None', 100, 744.987, -1868.56, -1644.44, 21.816, 287.581, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(161, 146, 'Subhiksha_Miri', 521, 0, 219, 0, 0, 0, 'None', 62, 846, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(162, 106, 'Suni_Mon', 500, 1210000, 1747, 0, 0, 0, 'None', 36, 993.423, -331.661, -1398.39, 13.56, 159.586, 1, 1, -1, 0, 0, 18647, 1, 3, 0, 1, 0, 0, 0, 0, 0, 1010, 0, 1080, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(163, 101, 'Mr_Parunth_Vasu', 463, 180000, 0, 0, 0, 0, 'None', 20, 867, 1312.06, -1368.43, 13.111, 347.685, 1, 3, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(164, 127, 'Aibel_Bejoy', 565, 1800000, 1864, 0, 0, 0, 'None', 79, 671.895, 1504.04, -1717.18, 12.955, 353.765, 3, 4, 1, 0, 0, 18652, 1, 3, 0, 1, 1049, 0, 1053, 1051, 0, 1010, 1046, 1077, 0, 1087, 1153, 1151, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(165, 139, 'Jake_Paul', 521, 0, 0, 0, 0, 0, 'None', 88, 972.166, 2103.31, -1809.94, 13.127, 256.95, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(166, 156, 'Sanju_Lal', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(167, 156, 'Sanju_Lal', 550, 0, 0, 0, 0, 0, 'None', 75, 305.166, 1610.29, -1789.85, 13.322, 82.38, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(168, 156, 'Sanju_Lal', 560, 0, 0, 0, 0, 0, 'None', 78, 882.184, 1462.78, -1717.48, 14.296, 82.38, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(169, 157, 'Blind_Kuttappan', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(170, 101, 'Mr_Parunth_Vasu', 554, 650000, 867, 0, 0, 0, 'None', 31, 931, 741.56, -1436.69, 13.629, 276.873, 6, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(171, 116, 'Pothan_Vaava', 413, 480000, 0, 0, 0, 0, 'None', 88, 742.626, 1613.26, -1825.91, 13.789, 265.188, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(172, 160, 'Mr_Dommy', 521, 0, 214, 0, 0, 0, 'None', 98, 961, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(173, 162, 'Sarakk_Dany', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(174, 77, 'Mr_Dinkan', 587, 0, 433, 0, 0, 0, 'None', 79, 886.055, 1523.38, -2541.04, 17.351, 1, 1, 1, -1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(175, 2, 'Cruz_Annan', 587, 0, 1004, 0, 0, 0, 'None', 70, 1000, 1634.65, -1840.24, 13.541, 1.613, 3, 0, -1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1010, 0, 1078, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(176, 167, 'Tg_David', 521, 0, 0, 0, 0, 0, 'None', 95, 864.793, 562.752, -1876.04, 3.486, 155.663, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(177, 169, 'Tg_Sangi', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(178, 166, 'Ammukutty_Carlos', 521, 0, 0, 0, 0, 0, 'None', 48, 954.013, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(179, 168, 'Tg_Wolf', 521, 0, 1147, 0, 0, 0, 'None', 89, 596.649, 1292.18, -1273.34, 13.108, 277.741, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(180, 170, 'Pichathi_Shaji', 521, 0, 470, 0, 0, 0, 'None', 87, 832.964, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(182, 85, 'John_Christopher', 466, 300000, 0, 1, 0, 0, 'None', 100, 1000, 557.867, -1283.98, 17.0007, 0, 3, 0, -1, 0, 0, 18652, 1, 3, 0, 1, 0, 0, 0, 0, 0, 1010, 0, 1078, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(183, 85, 'John_Christopher', 468, 150000, 0, 0, 0, 0, 'None', 81, 1000, 1606.03, -1837.56, 13.17, 269.609, 226, 226, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(184, 165, 'Chekuttan_vasu', 521, 0, 208, 0, 0, 0, 'None', 100, 813.903, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO `vehicles` (`id`, `ownerid`, `owner`, `modelid`, `price`, `tickets`, `locked`, `dlock`, `dlocked`, `plate`, `fuel`, `health`, `pos_x`, `pos_y`, `pos_z`, `pos_a`, `color1`, `color2`, `paintjob`, `interior`, `world`, `neon`, `neonenabled`, `trunk`, `gpsSystem`, `lockSystem`, `mod_1`, `mod_2`, `mod_3`, `mod_4`, `mod_5`, `mod_6`, `mod_7`, `mod_8`, `mod_9`, `mod_10`, `mod_11`, `mod_12`, `mod_13`, `mod_14`, `cash`, `materials`, `pot`, `crack`, `meth`, `painkillers`, `weapon_1`, `weapon_2`, `weapon_3`, `ammo_1`, `ammo_2`, `ammo_3`, `gangid`, `factiontype`, `vippackage`, `job`, `respawndelay`, `pistolammo`, `shotgunammo`, `smgammo`, `arammo`, `rifleammo`, `hpammo`, `poisonammo`, `fmjammo`, `registered`, `siren`, `rank`, `alarm`, `impounded`, `broken`, `burger`, `gascan`, `repairkit`, `water`, `milk`, `pizza`, `pistol`, `dirtycash`, `pistol_ammo`, `brake1`, `brake2`, `brake3`, `engineup`, `methveh`) VALUES
(185, 164, 'Chekuthan_Lazer', 521, 0, 100, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(186, 172, 'Petter_Griffin', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(187, 146, 'Subhiksha_Miri', 410, 320000, 0, 0, 0, 0, 'None', 98, 985.99, 557.867, -1283.98, 17.0007, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(188, 168, 'Tg_Wolf', 471, 320000, 0, 0, 0, 0, 'None', 80, 576.813, -1846.2, -1629.73, 21.275, 7.145, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(189, 173, 'John_Wick', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(190, 97, 'Raju_Annan', 541, 0, 318, 0, 0, 0, 'None', 94, 760.759, -2014.14, -291.507, 35.32, 71.249, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(191, 176, 'Tg_Charley', 521, 0, 2057, 0, 0, 0, 'None', 66, 917.815, -1850.38, -1631.16, 21.434, 346.489, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(192, 176, 'Tg_Charley', 458, 420000, 1471, 0, 0, 0, 'None', 26, 469, 2062.19, -1919.92, 13.12, 0, 0, 0, -1, 0, 0, 18651, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1010, 0, 1074, 0, 1087, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(193, 174, 'Tg_Sanju', 521, 0, 203, 0, 0, 0, 'None', 87, 794, -1869.41, -1630.73, 21.343, 20.543, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(194, 175, 'Nozy_X', 521, 0, 0, 0, 0, 0, 'None', 100, 1000, 0, 2, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(195, 2, 'Cruz_Annan', 413, 0, 0, 0, 0, 0, 'None', 99, 1000, -1366.49, -2296.88, 39.271, 324.262, 1, 1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(196, 77, 'Mr_Dinkan', 413, 0, 0, 0, 0, 0, 'None', 99, 988.453, -1379.99, -2281.13, 39.493, 333.762, 1, 2, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(197, 176, 'Tg_Charley', 413, 480000, 600, 0, 0, 0, 'None', 54, 569, -686.253, -848.964, 105.848, 52.278, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(203, 0, 'Nobody', 579, 0, 0, 0, 0, 0, 'None', 100, 991.072, -2082.11, -917.039, 32.176, 262.633, 233, 233, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(205, 0, 'Nobody', 554, 0, 0, 0, 0, 0, 'None', 99, 985.141, -2085.34, -917.645, 32.176, 112.672, 233, 233, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(206, 0, 'Nobody', 522, 0, 0, 0, 0, 0, 'None', 86, 825.632, -2085.34, -917.645, 32.176, 112.672, 233, 233, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(207, 0, 'Nobody', 482, 0, 0, 0, 0, 0, 'None', 100, 1000, -2084.86, -918.831, 32.176, 145.885, 233, 233, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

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
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `businesses`
--
ALTER TABLE `businesses`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=147;

--
-- AUTO_INCREMENT for table `carstorage`
--
ALTER TABLE `carstorage`
  MODIFY `itemID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `charges`
--
ALTER TABLE `charges`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `clothing`
--
ALTER TABLE `clothing`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `dropped`
--
ALTER TABLE `dropped`
  MODIFY `ID` int(12) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entrances`
--
ALTER TABLE `entrances`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=392;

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
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `garages`
--
ALTER TABLE `garages`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `gasstation`
--
ALTER TABLE `gasstation`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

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
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `insta_msgs`
--
ALTER TABLE `insta_msgs`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `invID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=890;

--
-- AUTO_INCREMENT for table `jobgarage`
--
ALTER TABLE `jobgarage`
  MODIFY `id` tinyint(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `kills`
--
ALTER TABLE `kills`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;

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
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=195;

--
-- AUTO_INCREMENT for table `log_bans`
--
ALTER TABLE `log_bans`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `log_cheat`
--
ALTER TABLE `log_cheat`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=266;

--
-- AUTO_INCREMENT for table `log_contracts`
--
ALTER TABLE `log_contracts`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_faction`
--
ALTER TABLE `log_faction`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `log_gang`
--
ALTER TABLE `log_gang`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `log_give`
--
ALTER TABLE `log_give`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=168;

--
-- AUTO_INCREMENT for table `log_namechanges`
--
ALTER TABLE `log_namechanges`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `log_property`
--
ALTER TABLE `log_property`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT for table `log_punishments`
--
ALTER TABLE `log_punishments`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `log_referrals`
--
ALTER TABLE `log_referrals`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_vip`
--
ALTER TABLE `log_vip`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=130;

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
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `Phone`
--
ALTER TABLE `Phone`
  MODIFY `pID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `phone_contacts`
--
ALTER TABLE `phone_contacts`
  MODIFY `contact_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `publicgarage`
--
ALTER TABLE `publicgarage`
  MODIFY `id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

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
  MODIFY `speedID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `texts`
--
ALTER TABLE `texts`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `UsedVoucher`
--
ALTER TABLE `UsedVoucher`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `uid` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=178;

--
-- AUTO_INCREMENT for table `vehicles`
--
ALTER TABLE `vehicles`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=208;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `vendorID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
