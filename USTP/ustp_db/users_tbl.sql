-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 28, 2024 at 09:05 AM
-- Server version: 8.2.0
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";

START TRANSACTION;

SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */
;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */
;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */
;
/*!40101 SET NAMES utf8mb4 */
;

--
-- Database: `ustp_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `users_tbl`
--

DROP TABLE IF EXISTS `users_tbl`;

CREATE TABLE IF NOT EXISTS `users_tbl` (
    `user_ID` int NOT NULL AUTO_INCREMENT,
    `Student_ID` text NOT NULL,
    `Fname` text NOT NULL,
    `Lname` text NOT NULL,
    `MI` text NOT NULL,
    `Address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Email` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Contact_Number` text NOT NULL,
    `Year` text NOT NULL,
    `Course` text NOT NULL,
    `Section` text NOT NULL,
    `Birthdate` text NOT NULL,
    PRIMARY KEY (`user_ID`)
) ENGINE = MyISAM DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */
;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */
;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */
;