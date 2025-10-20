-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jan 06, 2025 at 08:38 AM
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
-- Table structure for table `notification_tbl`
--

DROP TABLE IF EXISTS `notification_tbl`;

CREATE TABLE IF NOT EXISTS `notification_tbl` (
    `id` int NOT NULL AUTO_INCREMENT,
    `student_ID` text NOT NULL,
    `book_ID` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `message` varchar(255) NOT NULL,
    `notification` text NOT NULL,
    `status` text NOT NULL,
    `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 12 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

--
-- Dumping data for table `notification_tbl`
--

INSERT INTO
    `notification_tbl` (
        `id`,
        `student_ID`,
        `book_ID`,
        `message`,
        `notification`,
        `status`,
        `created_at`
    )
VALUES (
        11,
        '02-19-1502',
        '15',
        'Your reservation was removed due to expiration.',
        'Reservation',
        'read',
        '2025-01-05 04:19:45'
    ),
    (
        10,
        '02-19-1502',
        '20',
        'Your reservation was removed due to expiration.',
        'Reservation',
        'read',
        '2025-01-05 00:52:57'
    );

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */
;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */
;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */
;