-- Complete schema fix for books_tbl
-- Run this in phpMyAdmin to add all missing columns
-- Database: ustp_db

USE `ustp_db`;

-- Add thumbnail column
ALTER TABLE `books_tbl`
ADD COLUMN IF NOT EXISTS `thumbnail` TEXT NULL AFTER `ID`;

-- Add classification column
ALTER TABLE `books_tbl`
ADD COLUMN IF NOT EXISTS `classification` TEXT NULL AFTER `date_received`;

-- Add edition column
ALTER TABLE `books_tbl`
ADD COLUMN IF NOT EXISTS `edition` TEXT NULL AFTER `title`;

-- Add volume column
ALTER TABLE `books_tbl`
ADD COLUMN IF NOT EXISTS `volume` TEXT NULL AFTER `edition`;

-- Add sourceoffund column
ALTER TABLE `books_tbl`
ADD COLUMN IF NOT EXISTS `sourceoffund` TEXT NULL AFTER `pages`;

-- Add costprice column
ALTER TABLE `books_tbl`
ADD COLUMN IF NOT EXISTS `costprice` TEXT NULL AFTER `sourceoffund`;

-- Add published column
ALTER TABLE `books_tbl`
ADD COLUMN IF NOT EXISTS `published` TEXT NULL AFTER `costprice`;

-- Add archieve column if not exists
ALTER TABLE `books_tbl`
ADD COLUMN IF NOT EXISTS `archieve` VARCHAR(10) NOT NULL DEFAULT '' AFTER `remarks`;

-- Fix ID as primary key with auto-increment (only if needed)
-- First, add primary key if it doesn't exist
-- ALTER TABLE `books_tbl` ADD PRIMARY KEY (`ID`);
-- Then enable auto-increment
-- ALTER TABLE `books_tbl` MODIFY COLUMN `ID` INT NOT NULL AUTO_INCREMENT;