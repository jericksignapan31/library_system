-- Schema patch (B) for USTP Library Management System
-- Date: 2025-10-20
-- Purpose: Align books_tbl schema with code (thumbnail, classification, edition, volume, sourceoffund, costprice, published)

START TRANSACTION;

-- Add missing columns if they do not exist
ALTER TABLE `books_tbl`
ADD COLUMN IF NOT EXISTS `thumbnail` TEXT NULL AFTER `ID`,
ADD COLUMN IF NOT EXISTS `classification` TEXT NULL AFTER `date_received`,
ADD COLUMN IF NOT EXISTS `edition` TEXT NULL AFTER `title`,
ADD COLUMN IF NOT EXISTS `volume` TEXT NULL AFTER `edition`,
ADD COLUMN IF NOT EXISTS `sourceoffund` TEXT NULL AFTER `pages`,
ADD COLUMN IF NOT EXISTS `costprice` TEXT NULL AFTER `sourceoffund`,
ADD COLUMN IF NOT EXISTS `published` TEXT NULL AFTER `costprice`;

-- Ensure ID is a proper auto-increment primary key
ALTER TABLE `books_tbl` MODIFY COLUMN `ID` INT NOT NULL;

-- Add primary key if not present and enable auto-increment
ALTER TABLE `books_tbl` ADD PRIMARY KEY (`ID`);

ALTER TABLE `books_tbl`
MODIFY COLUMN `ID` INT NOT NULL AUTO_INCREMENT;

COMMIT;