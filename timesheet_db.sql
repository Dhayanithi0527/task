-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 07, 2026 at 12:37 PM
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
-- Database: `timesheet_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

CREATE TABLE `companies` (
  `id` int(11) NOT NULL,
  `company_name` varchar(200) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `company_name`, `created_at`) VALUES
(1, 'TVS Supply Chain Solutions', '2026-01-07 08:09:27'),
(2, 'TVS Motor Company', '2026-01-07 08:09:27'),
(3, 'Sundaram Clayton (TVS Group)', '2026-01-07 08:09:27'),
(4, 'TVS Credit Services', '2026-01-07 08:09:27'),
(5, 'TVS Electronics', '2026-01-07 08:09:27'),
(6, 'Sundaram Fasteners', '2026-01-07 08:09:27'),
(7, 'Lucas TVS', '2026-01-07 08:09:27'),
(8, 'Brakes India (TVS)', '2026-01-07 08:09:27'),
(9, 'Sundaram Finance', '2026-01-07 08:09:27'),
(10, 'Wheels India (TVS)', '2026-01-07 08:09:27'),
(11, 'Turbo Energy (TVS)', '2026-01-07 08:09:27'),
(12, 'TVS Training & Services', '2026-01-07 08:09:27'),
(13, 'Axles India (TVS)', '2026-01-07 08:09:27');

-- --------------------------------------------------------

--
-- Table structure for table `employee_names`
--

CREATE TABLE `employee_names` (
  `id` int(11) NOT NULL,
  `employee_name` varchar(200) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee_names`
--

INSERT INTO `employee_names` (`id`, `employee_name`, `created_at`) VALUES
(1, 'Aarav', '2026-01-07 08:10:23'),
(2, 'Vivaan', '2026-01-07 08:10:23'),
(3, 'Aditya', '2026-01-07 08:10:23'),
(4, 'Arjun', '2026-01-07 08:10:23'),
(5, 'Rohan', '2026-01-07 08:10:23'),
(6, 'Kabir', '2026-01-07 08:10:23'),
(7, 'Ananya', '2026-01-07 08:10:23'),
(8, 'Ishita', '2026-01-07 08:10:23'),
(9, 'Diya', '2026-01-07 08:10:23'),
(10, 'Priya', '2026-01-07 08:10:23'),
(11, 'Sneha', '2026-01-07 08:10:23'),
(12, 'Rahul', '2026-01-07 08:10:23'),
(13, 'Vikram', '2026-01-07 08:10:23'),
(14, 'Sanjay', '2026-01-07 08:10:23'),
(15, 'Pooja', '2026-01-07 08:10:23'),
(16, 'Meera', '2026-01-07 08:10:23');

-- --------------------------------------------------------

--
-- Table structure for table `timesheets`
--

CREATE TABLE `timesheets` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `company_id` int(11) DEFAULT NULL,
  `name` varchar(200) DEFAULT NULL,
  `company` varchar(200) DEFAULT NULL,
  `punch_in` varchar(10) DEFAULT NULL,
  `punch_out` varchar(10) DEFAULT NULL,
  `total_hours` decimal(5,2) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `timesheets`
--

INSERT INTO `timesheets` (`id`, `employee_id`, `company_id`, `name`, `company`, `punch_in`, `punch_out`, `total_hours`, `date`, `created_at`) VALUES
(2, 1, 1, 'Arjun', 'TVS Supply Chain Solutions', '10:40', '16:00', 5.33, '2026-01-06', '2026-01-07 09:01:06'),
(3, 1, 1, 'Arjun', 'TVS Supply Chain Solutions', '12:30', '17:00', 4.50, '2026-01-06', '2026-01-07 09:01:29'),
(4, 1, 1, 'Arjun', 'TVS Supply Chain Solutions', '05:10', '07:00', 1.83, '2026-01-07', '2026-01-07 09:04:02'),
(5, 2, 1, 'Vivaan', 'TVS Supply Chain Solutions', '09:30', '12:30', 3.00, '2026-01-07', '2026-01-07 09:04:59'),
(6, 1, 2, 'Aarav', 'TVS Motor Company', '09:30', '15:00', 5.50, '2026-01-06', '2026-01-07 10:12:10');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_names`
--
ALTER TABLE `employee_names`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `timesheets`
--
ALTER TABLE `timesheets`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `employee_names`
--
ALTER TABLE `employee_names`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `timesheets`
--
ALTER TABLE `timesheets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
