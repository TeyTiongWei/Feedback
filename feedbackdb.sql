-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 14, 2024 at 05:18 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `feedbackdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `food_donations`
--

CREATE TABLE `food_donations` (
  `ID` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Email Address` varchar(255) NOT NULL,
  `Home Address` varchar(255) NOT NULL,
  `Food Description` text NOT NULL,
  `Quantity` int(11) NOT NULL,
  `Weight` varchar(20) NOT NULL,
  `Expiry Date` date DEFAULT NULL,
  `Pickup Date` date NOT NULL,
  `Pickup Time` time NOT NULL,
  `Status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `food_donations`
--

INSERT INTO `food_donations` (`ID`, `Username`, `Email Address`, `Home Address`, `Food Description`, `Quantity`, `Weight`, `Expiry Date`, `Pickup Date`, `Pickup Time`, `Status`) VALUES
(1, 'aaron123', 'aaron123@gmail.com', 'No. 15, Lorong PJU 7/19A, Mutiara Damansara, 47810 Petaling Jaya', 'Canned vegetables', 10, 'cans', '2025-03-12', '2024-12-20', '15:00:00', 'Approved'),
(2, 'Charlie White', 'charliewhite@gmail.com', 'No. 17, Jalan SS6/18, Kelana Jaya, 47301 Petaling Jaya', 'Rice', 5, 'kilograms', '2025-02-16', '2024-12-23', '12:30:00', 'Pending'),
(3, 'EthanArnold', 'ethan@gmail.com', 'No. 7, Jalan SS19/2B, Damansara Jaya, 47400 Petaling Jaya', 'Coffee', 4, 'packets', '0000-00-00', '2024-12-20', '12:00:00', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `ID` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `Email Address` varchar(255) NOT NULL,
  `Home Address` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`ID`, `Username`, `Password`, `Email Address`, `Home Address`) VALUES
(1, 'admin', '$2y$10$JrGk7P40Mf/y7WhViKYmduUzmJ.JEnZtiWM0BNSRGv7CctmZbbZEK', 'admin@gmail.com', 'Lot 9, Jalan 17/28, Section 17, 46400 Petaling Jaya,'),
(2, 'aaron123', '$2y$10$dkTH/jeg6HT/SW./L6T7RuSu8RSRw3cmkdqpJ7LcHgT3BYMSmmQg2', 'aaron123@gmail.com', 'No. 15, Lorong PJU 7/19A, Mutiara Damansara, 47810 Petaling Jaya'),
(3, 'bobbynewman', '$2y$10$aOJUey9XgORHzxba7Z9dnunKF3MKtQntWSLVgCM9G1Ypf72qySW0K', 'bobbynewman@gmail.com', 'Unit 3A-1, Menara Tropicana, Jalan Tropicana Selatan 1, Tropicana, 47410 Petaling Jaya'),
(4, 'Charlie White', '$2y$10$5vX7TFmKNKBFIXxdiyn8wOv6.BZ6M6W4Fi8oCk5tB7QqrePzi1ROG', 'charliewhite@gmail.com', 'No. 17, Jalan SS6/18, Kelana Jaya, 47301 Petaling Jaya'),
(6, 'EthanArnold', '$2y$10$EU0nHQxXaaWt.GwIfJTivu82B0r5z4rEIbeHX8CVX1WxoM9ay/ZJi', 'ethanarnold@gmail.com', 'No. 7, Jalan SS19/2B, Damansara Jaya, 47400 Petaling Jaya'),
(9, 'FelixTan', '$2y$10$YmCAJdbmPd/gtP6beZPZ6eEdHN76stjNhajhJzRfMRHsTDeAVMZmS', 'felixtan@gmail.com', 'No. 7, Jalan SS19/2B, Damansara Jaya, 47400 Petaling Jaya');

-- --------------------------------------------------------

--
-- Table structure for table `volunteer_history`
--

CREATE TABLE `volunteer_history` (
  `ID` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Description` text NOT NULL,
  `Requirements` text NOT NULL,
  `Location` varchar(255) NOT NULL,
  `Opening Hours` varchar(100) NOT NULL,
  `Status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `volunteer_history`
--

INSERT INTO `volunteer_history` (`ID`, `Username`, `Name`, `Description`, `Requirements`, `Location`, `Opening Hours`, `Status`) VALUES
(1, 'aaron123', 'Dapur Kasih', 'Help with chopping, slicing, and prepping ingredients for meals that will be served to those in need.', 'No experience needed, but familiarity with kitchen tools is a plus.', 'No. 23, Jalan SS2/75, Taman Bahagia, 47301 Petaling Jaya', 'Monday-Friday, 9 AM - 5 PM', 'Pending'),
(2, 'aaron123', 'Dapur Prihatin', 'Assist head cooks in preparing hot meals, stirring dishes, and\r\nensuring food is properly cooked.', 'Basic cooking experience preferred but not required.', 'No. 42, Jalan PJS 11/22, Bandar Sunway, 47500 Petaling Jaya', 'Monday-Sunday, 10 AM - 10 PM', 'Pending'),
(3, 'bobbynewman', 'Dapur Prihatin', 'Assist head cooks in preparing hot meals, stirring dishes, and\r\nensuring food is properly cooked.', 'Basic cooking experience preferred but not required.', 'No. 42, Jalan PJS 11/22, Bandar Sunway, 47500 Petaling Jaya', 'Monday-Sunday, 10 AM - 10 PM', 'Pending'),
(4, 'EthanArnold', 'Dapur Prihatin', 'Assist head cooks in preparing hot meals, stirring dishes, and\r\nensuring food is properly cooked.', 'Basic cooking experience preferred but not required.', 'No. 42, Jalan PJS 11/22, Bandar Sunway, 47500 Petaling Jaya', 'Monday-Sunday, 10 AM - 10 PM', 'Rejected');

-- --------------------------------------------------------

--
-- Table structure for table `volunteer_opportunities`
--

CREATE TABLE `volunteer_opportunities` (
  `ID` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Description` text NOT NULL,
  `Requirements` text NOT NULL,
  `Location` varchar(255) NOT NULL,
  `Opening Hours` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `volunteer_opportunities`
--

INSERT INTO `volunteer_opportunities` (`ID`, `Name`, `Description`, `Requirements`, `Location`, `Opening Hours`) VALUES
(1, 'Dapur Kasih', 'Help with chopping, slicing, and prepping ingredients for meals that will be served to those in need.', 'No experience needed, but familiarity with kitchen tools is a plus.', 'No. 23, Jalan SS2/75, Taman Bahagia, 47301 Petaling Jaya', 'Monday-Friday, 9 AM - 6 PM'),
(2, 'Dapur Prihatin', 'Assist head cooks in preparing hot meals, stirring dishes, and\r\nensuring food is properly cooked.', 'Basic cooking experience preferred but not required.', 'No. 42, Jalan PJS 11/22, Bandar Sunway, 47500 Petaling Jaya', 'Monday-Sunday, 10 AM - 10 PM'),
(3, 'Soup Kitchen', 'Help package cooked meals into containers for distribution to local shelters and food pantries.', 'No prior experience is needed.', 'No. 88, Jalan SS4/12, Taman Mayang, 47301 Petaling Jaya', 'Monday-Friday, 9AM - 5PM');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `food_donations`
--
ALTER TABLE `food_donations`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `Username` (`Username`),
  ADD UNIQUE KEY `Email Address` (`Email Address`);

--
-- Indexes for table `volunteer_history`
--
ALTER TABLE `volunteer_history`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `volunteer_opportunities`
--
ALTER TABLE `volunteer_opportunities`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `food_donations`
--
ALTER TABLE `food_donations`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `volunteer_history`
--
ALTER TABLE `volunteer_history`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `volunteer_opportunities`
--
ALTER TABLE `volunteer_opportunities`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
