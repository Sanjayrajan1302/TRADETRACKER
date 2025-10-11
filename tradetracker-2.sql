-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Oct 09, 2025 at 12:12 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tradetracker`
--

-- --------------------------------------------------------

--
-- Table structure for table `save_trades`
--

CREATE TABLE `save_trades` (
  `id` int(11) NOT NULL,
  `symbol` varchar(50) DEFAULT NULL,
  `entryPrice` double DEFAULT NULL,
  `exitPrice` double DEFAULT NULL,
  `buyOrSell` varchar(20) DEFAULT NULL,
  `strategy` varchar(100) DEFAULT NULL,
  `positionSize` varchar(50) DEFAULT NULL,
  `exitReason` varchar(255) DEFAULT NULL,
  `rrr` varchar(50) DEFAULT NULL,
  `profitLoss` double DEFAULT NULL,
  `reasons` text DEFAULT NULL,
  `rulesFollowed` varchar(20) DEFAULT NULL,
  `feelingsBefore` text DEFAULT NULL,
  `feelingsDuring` text DEFAULT NULL,
  `feelingsAfter` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `screenshotLink` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `screenshot` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `trades`
--

CREATE TABLE `trades` (
  `id` int(11) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `symbol` varchar(20) DEFAULT NULL,
  `entry_price` float DEFAULT NULL,
  `exit_price` float DEFAULT NULL,
  `profit_loss` float DEFAULT NULL,
  `buy_sell` enum('Buy','Sell') DEFAULT NULL,
  `strategy` varchar(100) DEFAULT NULL,
  `position_size` float DEFAULT NULL,
  `exit_reason` varchar(255) DEFAULT NULL,
  `rrr` float DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `remarks` text DEFAULT NULL,
  `screenshot` varchar(255) DEFAULT '""',
  `reason_for_trade` text DEFAULT NULL,
  `rules_followed` text DEFAULT NULL,
  `feeling_before_trade` text DEFAULT NULL,
  `feeling_during_trade` text DEFAULT NULL,
  `feeling_after_trade` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trades`
--

INSERT INTO `trades` (`id`, `email`, `symbol`, `entry_price`, `exit_price`, `profit_loss`, `buy_sell`, `strategy`, `position_size`, `exit_reason`, `rrr`, `created_at`, `remarks`, `screenshot`, `reason_for_trade`, `rules_followed`, `feeling_before_trade`, `feeling_during_trade`, `feeling_after_trade`) VALUES
(94, 'zzz@gmail.com', 'xauusd', 12.1, 34.12, 23.34, 'Buy', 'TLBO', 56, 'tp', 1.4, '2025-08-14 09:41:55', 'no mofh', 'uploads/1755164515_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(98, 'zzz@gmail.com', 'E', 344, 354, 200, 'Buy', 'Se', 11, 'TP', 1.4, '2025-08-18 04:02:40', 'Rgegh', 'uploads/1755489760_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(99, 'zzz@gmail.com', 'Sss', 11, 23, -189, 'Sell', 'TLBO', 11, 'SL', 1.2, '2025-08-18 04:04:30', 'Huff	', 'uploads/1755489870_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(100, 'zzz@gmail.com', 'Xauusd', 234, 123, -123, 'Buy', 'DC', 11, 'Tp', 1.6, '2025-08-18 09:56:55', 'Remarks', 'uploads/1755511015_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(101, 'zzz@gmail.com', 'Fdef', 345, 234, -567, 'Buy', 'DC', 11, 'SLP', 1.5, '2025-08-19 08:47:23', 'No remarks', 'uploads/1755593243_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(102, 'ssss12@gmail.com', 'HCL', 123, 127, -80, 'Sell', 'PDH', 20, 'SL', 1.2, '2025-08-21 04:13:37', 'No mistakes , rules followed	', 'uploads/1755749617_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(103, 'zzz@gmail.com', 'GBGUSD', 1.2121, 1.2341, -87, 'Sell', 'DC', 12, 'SL', 1.5, '2025-09-02 06:43:29', 'Early entry	', 'uploads/1756795409_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(104, 'yyy@gmail.com', 'XAUUSD', 3021.23, 3023.34, -876, 'Sell', 'DC', 0, 'SL', 1.3, '2025-09-02 07:44:02', 'Early entry and no rules followed', 'uploads/1756799042_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(105, 'yyy@gmail.com', 'XAUUSD', 3021.23, 3023.34, 345, 'Buy', 'DC', 0, 'SL', 1.3, '2025-09-02 07:54:06', 'Rules followed , no early entry	', 'uploads/1756799646_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(106, 's@gmail.com', 'XAUUSD', 3021.23, 3023.24, -234, 'Sell', 'DC', 0, 'SL', 1.3, '2025-09-02 07:57:14', 'Early entry , greed', 'uploads/1756799834_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(107, 'zzz@gmail.com', 'Hcltech', 1111, 1123, 123, 'Buy', 'DC', 123, 'SL', 1.3, '2025-09-06 04:24:51', 'Rules followed', 'uploads/1757132691_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(108, 'zzz@gmail.com', 'CADJPY', 123, 125, -567, 'Sell', 'DC', 11, 'SL', 1.3, '2025-09-06 07:58:50', '4hy5rhy', 'uploads/1757145530_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(109, 'zzz@gmail.com', 'VE', 123, 120, 234, 'Buy', 'SV', 10, 'TP', 1.4, '2025-09-06 08:42:04', 'Nghndthtdgn	', 'uploads/1757148124_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(110, 'zzz@gmail.com', 'Sss', 456, 458, 234, 'Buy', 'SV', 12, 'SL', 1.6, '2025-09-06 09:08:56', 'Erersgsg', 'uploads/1757149736_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(111, 'zzz@gmail.com', 'XAUUSD', 2234, 2122, -314, 'Buy', 'TLBO', 1, 'TP', 1.2, '2025-09-10 03:17:20', 'No mistakes', 'uploads/1757474240_screenshot.jpg', NULL, NULL, NULL, NULL, NULL),
(112, 'sanjay@gmail.com', 'xauusd', 123, 123, 123, 'Sell', 'sample', 100, '123', 2, '2025-09-10 03:36:43', 'Good setup', 'uploads/1757475403_bashyam.png', NULL, NULL, NULL, NULL, NULL),
(113, 'sanjay@gmail.com', 'xagusd', 123, 123, 123, 'Sell', 'sample', 100, '123', 2, '2025-09-10 03:37:30', 'Good setup', 'uploads/1757475450_bashyam.png', NULL, NULL, NULL, NULL, NULL),
(114, 'sanjay@gmail.com', 'xagusd', 123, 123, 123, 'Sell', 'sample', 100, '123', 2, '2025-09-10 03:47:43', 'Good setup', 'uploads/1757476063_bashyam.png', 'setup match', 'yes', 'calm', 'focused', 'proud'),
(115, 'zzz@gmail.com', 'Nifty', 34, 36, 150, 'Sell', 'DC', 2, 'TP', 1.3, '2025-09-10 03:49:40', 'No mistakes', 'uploads/1757476180_screenshot.jpg', '', '', '', '', ''),
(116, 'sanjay@gmail.com', 'xagusd', 123, 123, 123, 'Sell', 'sample', 100, '123', 2, '2025-09-10 05:04:03', 'Good setup', 'uploads/1757480643_bashyam.png', 'setup match', 'yes', 'calm', 'focused', 'proud'),
(117, 'sanjay@gmail.com', 'xagusd', 123, 123, 123, 'Sell', 'sample', 100, '123', 2, '2025-09-10 05:11:05', 'Good setup', 'uploads/1757481065_bashyam.png', 'setup match', 'yes', 'focused', 'focused', 'satisfied'),
(118, 'zzz@gmail.com', 'Asdf', 35, 45, 239, 'Sell', 'DC', 2, 'TP', 1.3, '2025-09-10 05:21:22', 'NO mistakes', 'uploads/1757481682_screenshot.jpg', 'Setup Match', 'No', 'Calm', 'Focused', 'Regretful'),
(119, 'zzz@gmail.com', 'Eurusd', 2.321, 2.341, -456, 'Sell', 'DC', 0, 'SL', 1.3, '2025-09-30 03:47:25', 'FOMO entry , no confirmation', 'uploads/1759204045_screenshot.jpg', 'FOMO', 'No', 'Overconfident', 'Focused, Fearful', 'Regretful');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT '""',
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(10, 'nithi', 'nithi@gmail.com', '$2y$10$eu4izMfHs3eXtorTjvOtTO13nopsUgZTIUGxSeHwGXL3EXPWTH0pm'),
(15, 'rohit', 'rohittt@gmail.com', '$2y$10$0PtFsftWvFbVXjePfL2/juTePiArxy6hRciuozrLQfqqX0rGCcwSm'),
(16, 'zzz', 'zzz@gmail.com', '$2y$10$MZMiBtaW/PY5zFl5ubjwrOI0f4YXsd87KyZevxPaPNJSCaNBMy3Cy'),
(53, 'a', 'a@gmail.com', '$2y$10$dK575EdsR2nzwRL.Xe9GdOzaQAyi.RXHjmOso6zIclYo.z2mUgapm'),
(54, 'b', 'b@gmail.com', '$2y$10$gh6hC9dU2WNdqbrh5QOrc.5sKl6AGSW3z7y0kfv9i3Inl3vnn7gJW'),
(56, 'mahesh', 'bijjammahesh746@gmail.com', '$2y$10$HVI0.T7FrJAtKYFoSXX0xuYW5aI8W15URC374jpcQEMv5/iSCx2ey'),
(57, 'Sri', 'varshinie@gmail.com', '$2y$10$231AEkzuIqXyqYny8Jmbw.N9BWHiItcyUXORfbtYavGmAqVJm4Ndq'),
(65, 'Sanjay', 'sanjay@gmail.com', '$2y$10$W26PQ4/Zknb91KFzZlBWx.VfrfGQv8w0PSbIJt1uuhNG2xsr/F/Ju'),
(66, 'san', 'test@gmail.com', '$2y$10$QmenHDs5tu2SyzTRYpYsQuv54Dz52n1kgDETrvviVeGaktVNuR7ha'),
(74, 'yyy', 'yyy@gmail.com', '$2y$10$Mb7ONkBFlj4xlHR50J/e.uZrSbUnHIhkobaxNuvlo85.s/kuoFnHq'),
(76, 'san', 'test123@gmail.com', '$2y$10$JRbMa17h8vJS43f0fuYuz.syURj54OykL7rmkU3WTq9DbFiBvhqjm'),
(77, 'san', 'test12345@gmail.com', '$2y$10$aVty7S/ahy5ioSDw0z3HW.saX0DL7ptqprinWFK/0r6qa3mDsd64K'),
(78, 'f', 'f@gmail.com', '$2y$10$ZScUiSF5.rz9BAbG0pqbAemXNpR.vAIXG3EoHkWENUmhmjo4mk2ma');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `save_trades`
--
ALTER TABLE `save_trades`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `trades`
--
ALTER TABLE `trades`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `save_trades`
--
ALTER TABLE `save_trades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `trades`
--
ALTER TABLE `trades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
