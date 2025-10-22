-- E-books/Digital Materials Table for Library Management System
-- Date: October 22, 2025
-- Database: ustp_db

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";

START TRANSACTION;

SET time_zone = "+00:00";

-- Create ebooks_tbl
CREATE TABLE IF NOT EXISTS `ebooks_tbl` (
    `ID` int NOT NULL AUTO_INCREMENT,
    `title` text NOT NULL,
    `author` text NOT NULL,
    `isbn` varchar(50) DEFAULT NULL,
    `category` varchar(100) NOT NULL,
    `description` text,
    `file_path` text NOT NULL,
    `file_name` text NOT NULL,
    `file_type` varchar(20) NOT NULL,
    `file_size` varchar(50) NOT NULL,
    `thumbnail` text,
    `publisher` text,
    `year` varchar(10),
    `pages` varchar(10),
    `language` varchar(50) DEFAULT 'English',
    `downloads` int DEFAULT 0,
    `views` int DEFAULT 0,
    `upload_date` datetime DEFAULT CURRENT_TIMESTAMP,
    `status` varchar(20) DEFAULT 'active',
    PRIMARY KEY (`ID`)
) ENGINE = MyISAM DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

-- Insert sample ebook data
INSERT INTO
    `ebooks_tbl` (
        `title`,
        `author`,
        `isbn`,
        `category`,
        `description`,
        `file_path`,
        `file_name`,
        `file_type`,
        `file_size`,
        `thumbnail`,
        `publisher`,
        `year`,
        `pages`,
        `language`,
        `status`
    )
VALUES (
        'Introduction to Computer Science',
        'John Doe',
        '978-0-123456-78-9',
        'Computer Science',
        'A comprehensive guide to computer science fundamentals',
        'uploads/ebooks/sample.pdf',
        'intro_cs.pdf',
        'PDF',
        '2.5 MB',
        'default_ebook.jpg',
        'Tech Publishers',
        '2024',
        '350',
        'English',
        'active'
    );

COMMIT;