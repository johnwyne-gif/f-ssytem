-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2025 at 01:09 AM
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
-- Database: `teacher_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `assign_role`
--

CREATE TABLE `assign_role` (
  `role_ID` int(11) NOT NULL,
  `role_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assign_role`
--

INSERT INTO `assign_role` (`role_ID`, `role_name`) VALUES
(1, 'Registrar'),
(2, 'Cashier'),
(3, 'Librarian'),
(4, 'Grade_Evaluator'),
(5, 'ID_Section');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `Department_ID` int(11) NOT NULL,
  `Department_Name` varchar(255) DEFAULT NULL,
  `Department_Code` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`Department_ID`, `Department_Name`, `Department_Code`) VALUES
(4, 'PHOENIX', 'IT&CE'),
(5, 'LA WARRIORS', 'HM&TM&Crim'),
(6, 'YELLOW TYCOONS', 'BSA'),
(7, 'NIGHTANGALE', 'NURSING');

-- --------------------------------------------------------

--
-- Table structure for table `evaluation`
--

CREATE TABLE `evaluation` (
  `Evaluation_ID` int(11) NOT NULL,
  `Instructor_ID` int(11) DEFAULT NULL,
  `Semester` varchar(50) DEFAULT NULL,
  `Academic_Year` varchar(20) DEFAULT NULL,
  `Rating` decimal(3,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `instructor`
--

CREATE TABLE `instructor` (
  `Instructor_ID` int(11) NOT NULL,
  `Last_Name` varchar(255) DEFAULT NULL,
  `First_Name` varchar(255) DEFAULT NULL,
  `Middle_Name` varchar(255) DEFAULT NULL,
  `Gender` varchar(10) DEFAULT NULL,
  `Birth_Date` date DEFAULT NULL,
  `Email` varchar(255) DEFAULT NULL,
  `Contact_Number` varchar(50) DEFAULT NULL,
  `Address` text DEFAULT NULL,
  `Department_ID` int(11) DEFAULT NULL,
  `Date_Hired` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `instructor`
--

INSERT INTO `instructor` (`Instructor_ID`, `Last_Name`, `First_Name`, `Middle_Name`, `Gender`, `Birth_Date`, `Email`, `Contact_Number`, `Address`, `Department_ID`, `Date_Hired`) VALUES
(16, 'Miranda', 'John Wyne', 'berongoy', 'Male', '2005-09-16', 'johnwyne.miranda999@gmail.com', '09602951269', 'sagkahan', 4, '2022-05-04'),
(17, 'Dela Rosa', 'Kathrene Claire', 'Lacerona', 'Female', '2004-11-19', 'kathreneclairelacerona@gmail.com', '09602951263', 'pawing', 4, '0000-00-00'),
(18, 'Dela Rosa', 'Kathrene Claire', 'Lacerona', 'Female', '2004-11-19', 'kathreneclairelacerona@gmail.com', '09602951263', 'pawing', 4, '0000-00-00'),
(19, 'Dela Rosa', 'Kathrene Claire', 'Lacerona', 'Female', '2004-11-19', 'kathreneclairelacerona@gmail.com', '09123455678', 'pawing', 4, '0000-00-00'),
(20, 'asdasasdas', 'adasd', 'adasd', 'Female', '2002-02-22', 'adas@asd.Com', '35412144', 'sadasd', 4, '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `qualification`
--

CREATE TABLE `qualification` (
  `Qualification_ID` int(11) NOT NULL,
  `Instructor_ID` int(11) DEFAULT NULL,
  `Degree` varchar(255) DEFAULT NULL,
  `Institution` varchar(255) DEFAULT NULL,
  `Graduation_Year` year(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `qualification`
--

INSERT INTO `qualification` (`Qualification_ID`, `Instructor_ID`, `Degree`, `Institution`, `Graduation_Year`) VALUES
(16, 16, '', '', '0000'),
(17, 17, '', '', '0000'),
(18, 18, '', '', '0000'),
(19, 19, '', '', '0000'),
(20, 20, '', '', '0000');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `Staff_ID` int(11) NOT NULL,
  `Personnel_Type` varchar(20) NOT NULL,
  `Last_Name` varchar(100) NOT NULL,
  `First_Name` varchar(100) NOT NULL,
  `Middle_Name` varchar(100) DEFAULT NULL,
  `Gender` enum('Male','Female') NOT NULL,
  `Birth_Date` date DEFAULT NULL,
  `Email` varchar(150) DEFAULT NULL,
  `Contact` varchar(20) DEFAULT NULL,
  `Address` text DEFAULT NULL,
  `Date_Hired` date DEFAULT NULL,
  `Position` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`Staff_ID`, `Personnel_Type`, `Last_Name`, `First_Name`, `Middle_Name`, `Gender`, `Birth_Date`, `Email`, `Contact`, `Address`, `Date_Hired`, `Position`) VALUES
(13, 'Staff', 'Miranda', 'John Wyne', 'Berongoy', 'Male', '2005-09-16', 'johnwyne.miranda999@gmai.com', '09602951269', 'sagkahan', '2002-09-15', NULL),
(14, 'Staff', 'Miranda', 'John Wyne', 'Berongoy', 'Male', '2005-09-16', 'johnwyne.miranda999@gmai.com', '09602951269', 'sagkahab', '2022-12-25', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `teaching_load`
--

CREATE TABLE `teaching_load` (
  `TeachingLoad_ID` int(11) NOT NULL,
  `Instructor_ID` int(11) DEFAULT NULL,
  `Subject_Name` varchar(255) DEFAULT NULL,
  `Semester` varchar(50) DEFAULT NULL,
  `Academic_Year` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teaching_load`
--

INSERT INTO `teaching_load` (`TeachingLoad_ID`, `Instructor_ID`, `Subject_Name`, `Semester`, `Academic_Year`) VALUES
(1, 16, 'ITP', '2nd', '2025-2026');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `User_ID` int(11) NOT NULL,
  `Email` varchar(255) DEFAULT NULL,
  `Password` varchar(255) DEFAULT NULL,
  `Role` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`User_ID`, `Email`, `Password`, `Role`) VALUES
(1, 'admin@gmail.com', '12345', 'admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assign_role`
--
ALTER TABLE `assign_role`
  ADD PRIMARY KEY (`role_ID`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`Department_ID`);

--
-- Indexes for table `evaluation`
--
ALTER TABLE `evaluation`
  ADD PRIMARY KEY (`Evaluation_ID`),
  ADD KEY `Instructor_ID` (`Instructor_ID`);

--
-- Indexes for table `instructor`
--
ALTER TABLE `instructor`
  ADD PRIMARY KEY (`Instructor_ID`),
  ADD KEY `Department_ID` (`Department_ID`);

--
-- Indexes for table `qualification`
--
ALTER TABLE `qualification`
  ADD PRIMARY KEY (`Qualification_ID`),
  ADD KEY `Instructor_ID` (`Instructor_ID`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`Staff_ID`);

--
-- Indexes for table `teaching_load`
--
ALTER TABLE `teaching_load`
  ADD PRIMARY KEY (`TeachingLoad_ID`),
  ADD KEY `Instructor_ID` (`Instructor_ID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`User_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assign_role`
--
ALTER TABLE `assign_role`
  MODIFY `role_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `Department_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `evaluation`
--
ALTER TABLE `evaluation`
  MODIFY `Evaluation_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `instructor`
--
ALTER TABLE `instructor`
  MODIFY `Instructor_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `qualification`
--
ALTER TABLE `qualification`
  MODIFY `Qualification_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `Staff_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `teaching_load`
--
ALTER TABLE `teaching_load`
  MODIFY `TeachingLoad_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `User_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `evaluation`
--
ALTER TABLE `evaluation`
  ADD CONSTRAINT `evaluation_ibfk_1` FOREIGN KEY (`Instructor_ID`) REFERENCES `instructor` (`Instructor_ID`) ON DELETE CASCADE;

--
-- Constraints for table `instructor`
--
ALTER TABLE `instructor`
  ADD CONSTRAINT `instructor_ibfk_1` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`) ON DELETE SET NULL;

--
-- Constraints for table `qualification`
--
ALTER TABLE `qualification`
  ADD CONSTRAINT `qualification_ibfk_1` FOREIGN KEY (`Instructor_ID`) REFERENCES `instructor` (`Instructor_ID`) ON DELETE CASCADE;

--
-- Constraints for table `teaching_load`
--
ALTER TABLE `teaching_load`
  ADD CONSTRAINT `teaching_load_ibfk_1` FOREIGN KEY (`Instructor_ID`) REFERENCES `instructor` (`Instructor_ID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
