-- Reconstructed from SQL queries in server.js; not an original database export.
CREATE DATABASE IF NOT EXISTS cravebites_db CHARACTER SET utf8mb4;
USE cravebites_db;
CREATE TABLE IF NOT EXISTS user_login (
 id INT AUTO_INCREMENT PRIMARY KEY,
 user_name VARCHAR(100) NOT NULL UNIQUE,
 password VARCHAR(255) NOT NULL,
 Email VARCHAR(255) NOT NULL
);
CREATE TABLE IF NOT EXISTS orders (
 order_id VARCHAR(80) PRIMARY KEY,
 user_id INT NULL,
 amount DECIMAL(12,2) NOT NULL,
 payment_method VARCHAR(50),
 transaction_id VARCHAR(150),
 status VARCHAR(50) NOT NULL,
 created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (user_id) REFERENCES user_login(id)
);
CREATE TABLE IF NOT EXISTS order_items (
 id INT AUTO_INCREMENT PRIMARY KEY,
 order_id VARCHAR(80) NOT NULL,
 product_name VARCHAR(255) NOT NULL,
 price DECIMAL(12,2) NOT NULL,
 quantity INT NOT NULL,
 FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
CREATE TABLE IF NOT EXISTS contact_submissions (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(150) NOT NULL,
 email VARCHAR(255) NOT NULL,
 message TEXT NOT NULL
);
