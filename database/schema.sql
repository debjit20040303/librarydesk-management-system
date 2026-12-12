-- MySQL 8.0.16+. Creates a separate database; never deletes existing data.
CREATE DATABASE IF NOT EXISTS librarydesk CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE librarydesk;
CREATE TABLE IF NOT EXISTS books (
 id INT AUTO_INCREMENT PRIMARY KEY,
 title VARCHAR(150) NOT NULL,
 author VARCHAR(120) NOT NULL,
 genre VARCHAR(60) NOT NULL,
 isbn VARCHAR(20) NOT NULL UNIQUE,
 copies INT NOT NULL CHECK(copies > 0)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS members (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 joined_on DATE NOT NULL DEFAULT (CURRENT_DATE)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS loans (
 id INT AUTO_INCREMENT PRIMARY KEY,
 book_id INT NOT NULL,
 member_id INT NOT NULL,
 issued_on DATE NOT NULL,
 due_on DATE NOT NULL,
 returned_on DATE DEFAULT NULL,
 CHECK(due_on >= issued_on),
 CHECK(returned_on IS NULL OR returned_on >= issued_on),
 FOREIGN KEY(book_id) REFERENCES books(id) ON DELETE RESTRICT,
 FOREIGN KEY(member_id) REFERENCES members(id) ON DELETE RESTRICT,
 INDEX idx_book_return (book_id, returned_on),
 INDEX idx_due_return (due_on, returned_on)
) ENGINE=InnoDB;
