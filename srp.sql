-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 07, 2024 at 07:36 AM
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
-- Database: `srp`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `UserName` varchar(100) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `updationDate` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO admin (id, UserName, Password, updationDate) VALUES (1, 'murad', '6ab7eedfd19e056eb3243c1b80fa56bb', '2024-03-10 10:30:57');  

-- --------------------------------------------------------

--
-- Table structure for table `tblclasses`
--

CREATE TABLE `tblclasses` (
  `id` int(11) NOT NULL,
  `ClassName` varchar(80) DEFAULT NULL,
  `ClassNameNumeric` int(4) DEFAULT NULL,
  `Section` varchar(5) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblclasses`
--

INSERT INTO `tblclasses` (`id`, `ClassName`, `ClassNameNumeric`, `Section`, `CreationDate`, `UpdationDate`) VALUES
(1, 'First', 1, 'C', '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(2, 'Second', 2, 'A', '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(4, 'Fourth', 4, 'C', '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(5, 'Sixth', 6, 'A', '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(6, 'Sixth', 6, 'B', '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(7, 'Seventh', 7, 'B', '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(8, 'Eight', 8, 'A', '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(9, 'Tenth', 10, 'A', '2026-04-13 00:00:00', NULL);
-- --------------------------------------------------------

--
-- Table structure for table `tblnotice`
--
CREATE TABLE `tblnotice` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `noticeTitle` varchar(255) DEFAULT NULL,
  `noticeDetails` mediumtext DEFAULT NULL,
  `postingDate` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO tblnotice (`noticeTitle`, `noticeDetails`, `postingDate`) VALUES 
('Result Published Notice', 'The final examination results have been published. Students are requested to check their results through the portal.', '2026-04-13 10:00:00'), 
('Result Correction Notice', 'Students who find any mistake in their results should contact the school office within 3 days.', '2026-04-13 10:15:00'), 
('Marksheet Collection Notice', 'Students can collect their official marksheets from the school office starting from next Monday during office hours.', '2026-04-13 10:30:00'), 
('Re-evaluation Notice', 'Applications for result re-evaluation will be accepted until the end of this week.', '2026-04-13 10:45:00');
-- --------------------------------------------------------

--
-- Table structure for table `tblresult`
--

CREATE TABLE `tblresult` (
  `id` int(11) NOT NULL,
  `StudentId` int(11) DEFAULT NULL,
  `ClassId` int(11) DEFAULT NULL,
  `SubjectId` int(11) DEFAULT NULL,
  `marks` int(11) DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblresult`
--

INSERT INTO `tblresult` (`id`, `StudentId`, `ClassId`, `SubjectId`, `marks`, `PostingDate`, `UpdationDate`) VALUES
(2, 1, 1, 2, 100, '2026-04-13 00:00:00', NULL),
(3, 1, 1, 1, 80, '2026-04-13 00:00:00', NULL),
(4, 1, 1, 5, 78, '2026-04-13 00:00:00', NULL),
(5, 1, 1, 4, 60, '2026-04-13 00:00:00', NULL),
(6, 2, 4, 2, 90, '2026-04-13 00:00:00', NULL),
(7, 2, 4, 1, 75, '2026-04-13 00:00:00', NULL),
(8, 2, 4, 5, 56, '2026-04-13 00:00:00', NULL),
(9, 2, 4, 4, 80, '2026-04-13 00:00:00', NULL),
(10, 4, 7, 2, 54, '2026-04-13 00:00:00', NULL),
(11, 4, 7, 1, 85, '2026-04-13 00:00:00', NULL),
(12, 4, 7, 5, 55, '2026-04-13 00:00:00', NULL),
(13, 4, 7, 7, 65, '2026-04-13 00:00:00', NULL),
(14, 5, 8, 2, 75, '2026-04-13 00:00:00', NULL),
(15, 5, 8, 1, 56, '2026-04-13 00:00:00', NULL),
(16, 5, 8, 5, 52, '2026-04-13 00:00:00', NULL),
(17, 5, 8, 4, 80, '2026-04-13 00:00:00', NULL),
(18, 6, 9, 8, 80, '2026-04-13 00:00:00', NULL),
(19, 6, 9, 8, 70, '2026-04-13 00:00:00', NULL),
(20, 6, 9, 2, 90, '2026-04-13 00:00:00', NULL),
(21, 6, 9, 1, 60, '2026-04-13 00:00:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblstudents`
--

CREATE TABLE `tblstudents` (
  `StudentId` int(11) NOT NULL,
  `StudentName` varchar(100) DEFAULT NULL,
  `RollId` varchar(100) DEFAULT NULL,
  `StudentEmail` varchar(100) DEFAULT NULL,
  `Gender` varchar(10) DEFAULT NULL,
  `DOB` varchar(100) DEFAULT NULL,
  `ClassId` int(11) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL,
  `Status` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblstudents`
--

INSERT INTO `tblstudents` (`StudentId`, `StudentName`, `RollId`, `StudentEmail`, `Gender`, `DOB`, `ClassId`, `RegDate`, `UpdationDate`, `Status`) VALUES
(1, 'Murad', '46456', 'murad@gmail.com', 'Male', '1995-03-03', 1, '2026-04-13 00:00:00', NULL, 1),
(2, '	Arafat', '10861', '	arafat@gmail.com', 'Male', '1995-02-02', 4, '2026-04-13 00:00:00', NULL, 0),
(3, '	Rahi', '2626', '	rahi@gmail.com', 'Male', '2014-08-06', 6, '2026-04-13 00:00:00', NULL, 1),
(4, '	Fahim', '990', '	fahim@gmail.com', 'Male', '2001-02-03', 7, '2026-04-13 00:00:00', NULL, 1),
(5, 'Tanvir', '122', 'tanvir@gmail.com', 'Male', '2002-02-03', 8, '2026-04-13 00:00:00', NULL, 1),
(6, 'Jihad', '12345', 'Jihad@gmail.com', 'Male', '2007-01-12', 9, '2026-04-13 00:00:00', NULL, 1);
-- --------------------------------------------------------

--
-- Table structure for table `tblsubjectcombination`
--

CREATE TABLE `tblsubjectcombination` (
  `id` int(11) NOT NULL,
  `ClassId` int(11) DEFAULT NULL,
  `SubjectId` int(11) DEFAULT NULL,
  `status` int(1) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `Updationdate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblsubjectcombination`
--

INSERT INTO `tblsubjectcombination` (`id`, `ClassId`, `SubjectId`, `status`, `CreationDate`, `Updationdate`) VALUES
(3, 2, 5, 0, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(4, 1, 2, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(5, 1, 4, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(6, 1, 5, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(8, 4, 4, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(10, 4, 1, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(12, 4, 2, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(13, 4, 5, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(14, 6, 1, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(15, 6, 2, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(16, 6, 4, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(17, 6, 6, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(18, 7, 1, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(19, 7, 7, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(20, 7, 2, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(21, 7, 6, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(22, 7, 5, 0, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(23, 8, 1, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(24, 8, 2, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(25, 8, 4, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(26, 8, 6, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(27, 8, 5, 0, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(28, 9, 1, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(29, 9, 2, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(30, 9, 8, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00'),
(31, 9, 8, 1, '2026-04-13 00:00:00', '2026-04-13 00:00:00');
-- --------------------------------------------------------

--
-- Table structure for table `tblsubjects`
--

CREATE TABLE `tblsubjects` (
  `id` int(11) NOT NULL,
  `SubjectName` varchar(100) NOT NULL,
  `SubjectCode` varchar(100) DEFAULT NULL,
  `Creationdate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblsubjects`
--

INSERT INTO `tblsubjects` (`id`, `SubjectName`, `SubjectCode`, `Creationdate`, `UpdationDate`) VALUES
(1, 'Maths', 'MTH01', '2026-04-13 00:00:00', NULL),
(2, 'English', 'ENG11', '2026-04-13 00:00:00', NULL),
(4, 'Science', 'SC1', '2026-04-13 00:00:00', NULL),
(5, 'Music', 'MS', '2026-04-13 00:00:00', NULL),
(6, 'Social Studies', 'SS08', '2026-04-13 00:00:00', NULL),
(7, 'Physics', 'PH03', '2026-04-13 00:00:00', NULL),
(8, 'Chemistry', 'CH65', '2026-04-13 00:00:00', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblclasses`
--
ALTER TABLE `tblclasses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblnotice`
--


--
-- Indexes for table `tblresult`
--
ALTER TABLE `tblresult`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblstudents`
--
ALTER TABLE `tblstudents`
  ADD PRIMARY KEY (`StudentId`);

--
-- Indexes for table `tblsubjectcombination`
--
ALTER TABLE `tblsubjectcombination`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblsubjects`
--
ALTER TABLE `tblsubjects`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblclasses`
--
ALTER TABLE `tblclasses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tblnotice`
--
ALTER TABLE `tblnotice`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tblresult`
--
ALTER TABLE `tblresult`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tblstudents`
--
ALTER TABLE `tblstudents`
  MODIFY `StudentId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tblsubjectcombination`
--
ALTER TABLE `tblsubjectcombination`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `tblsubjects`
--
ALTER TABLE `tblsubjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
