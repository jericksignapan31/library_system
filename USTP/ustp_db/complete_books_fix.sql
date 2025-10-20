-- Complete schema fix for books_tbl - adds ALL missing columns
-- Run this in phpMyAdmin with ustp_db database selected

-- Add all missing columns to books_tbl
ALTER TABLE `books_tbl`
ADD COLUMN IF NOT EXISTS `thumbnail` TEXT NULL AFTER `ID`,
ADD COLUMN IF NOT EXISTS `classification` TEXT NULL AFTER `date_received`,
ADD COLUMN IF NOT EXISTS `edition` TEXT NULL AFTER `title`,
ADD COLUMN IF NOT EXISTS `volume` TEXT NULL AFTER `edition`,
ADD COLUMN IF NOT EXISTS `sourceoffund` TEXT NULL AFTER `pages`,
ADD COLUMN IF NOT EXISTS `costprice` TEXT NULL AFTER `sourceoffund`,
ADD COLUMN IF NOT EXISTS `published` TEXT NULL AFTER `costprice`,
ADD COLUMN IF NOT EXISTS `archieve` VARCHAR(10) NOT NULL DEFAULT '' AFTER `remarks`;