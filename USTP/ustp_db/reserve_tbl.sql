-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jan 06, 2025 at 08:40 AM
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
-- Table structure for table `reserve_tbl`
--

DROP TABLE IF EXISTS `reserve_tbl`;

CREATE TABLE IF NOT EXISTS `reserve_tbl` (
    `ID` int NOT NULL AUTO_INCREMENT,
    `student_ID` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `book_ID` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `accession_no` text NOT NULL,
    `book_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `author` text NOT NULL,
    `edition` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `thumbnail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `reserve_date` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `due` text NOT NULL,
    `status` text NOT NULL,
    PRIMARY KEY (`ID`)
) ENGINE = MyISAM AUTO_INCREMENT = 10 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */
;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */
;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */
;