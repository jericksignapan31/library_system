-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 28, 2024 at 09:01 AM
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
-- Table structure for table `admin_user_tbl`
--

DROP TABLE IF EXISTS `admin_user_tbl`;

CREATE TABLE IF NOT EXISTS `admin_user_tbl` (
    `ID` int NOT NULL AUTO_INCREMENT,
    `Emp_ID` text NOT NULL,
    `Fname` text NOT NULL,
    `Lname` text NOT NULL,
    `MI` text NOT NULL,
    `Email` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Password` text NOT NULL,
    `profile` text NOT NULL,
    PRIMARY KEY (`ID`)
) ENGINE = MyISAM AUTO_INCREMENT = 2 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

--
-- Dumping data for table `admin_user_tbl`
--

INSERT INTO
    `admin_user_tbl` (
        `ID`,
        `Emp_ID`,
        `Fname`,
        `Lname`,
        `MI`,
        `Email`,
        `Password`,
        `profile`
    )
VALUES (
        1,
        '1234567890',
        'Alberto',
        'Montallana',
        'B',
        'albertmontallana02@gmail.com',
        'lyratrebla0214',
        'unnamed-removebg-preview.png'
    );

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */
;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */
;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */
;