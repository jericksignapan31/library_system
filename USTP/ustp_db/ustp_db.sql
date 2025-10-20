-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 28, 2024 at 08:55 AM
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

-- --------------------------------------------------------

--
-- Table structure for table `books_tbl`
--

DROP TABLE IF EXISTS `books_tbl`;

CREATE TABLE IF NOT EXISTS `books_tbl` (
    `ID` int NOT NULL,
    `accession_no` text NOT NULL,
    `date_received` text NOT NULL,
    `class` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `author` text NOT NULL,
    `title` text NOT NULL,
    `copies` text NOT NULL,
    `available` text NOT NULL,
    `pages` text NOT NULL,
    `year` text NOT NULL,
    `remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE = MyISAM DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

--
-- Dumping data for table `books_tbl`
--

INSERT INTO
    `books_tbl` (
        `ID`,
        `accession_no`,
        `date_received`,
        `class`,
        `author`,
        `title`,
        `copies`,
        `available`,
        `pages`,
        `year`,
        `remarks`
    )
VALUES (
        0,
        'T2024-0001',
        '7/12/2024',
        '',
        'Delantar, Hilbert G.',
        'Automated Vegetable  waste Shredder',
        '10',
        '6',
        '69',
        '2024',
        'Thesis'
    );

-- --------------------------------------------------------

--
-- Table structure for table `sy_tbl`
--

DROP TABLE IF EXISTS `sy_tbl`;

CREATE TABLE IF NOT EXISTS `sy_tbl` (
    `ID` int NOT NULL AUTO_INCREMENT,
    `sy` text NOT NULL,
    `term` text NOT NULL,
    PRIMARY KEY (`ID`)
) ENGINE = MyISAM AUTO_INCREMENT = 3 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

--
-- Dumping data for table `sy_tbl`
--

INSERT INTO
    `sy_tbl` (`ID`, `sy`, `term`)
VALUES (1, '2023-2024', '1st');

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