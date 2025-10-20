-- Schema patch for USTP Library Management System
-- Date: 2025-10-20
-- Applies to database: ustp_db

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";

START TRANSACTION;

SET time_zone = "+00:00";

-- 1) Add missing `archieve` flag to books_tbl (used by the app to mark archives)
-- Using VARCHAR to allow '' and 'true'
ALTER TABLE `books_tbl`
ADD COLUMN `archieve` VARCHAR(10) NOT NULL DEFAULT '' AFTER `remarks`;

-- 2) Create minimal borrow_tbl to satisfy joins and queries used by the app
CREATE TABLE IF NOT EXISTS `borrow_tbl` (
    `ID` int NOT NULL AUTO_INCREMENT,
    `student_ID` text NOT NULL,
    `book_ID` text NOT NULL,
    `book_title` text,
    `Status` text NOT NULL,
    `borrow_date` text,
    `due` text,
    PRIMARY KEY (`ID`)
) ENGINE = MyISAM DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

COMMIT;