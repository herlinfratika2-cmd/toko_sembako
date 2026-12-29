CREATE DATABASE IF NOT EXISTS toko_sembako;
USE toko_sembako;
CREATE TABLE IF NOT EXISTS barang (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  harga INT NOT NULL,
  stok INT NOT NULL,
  satuan VARCHAR(20) NOT NULL
);
CREATE USER IF NOT EXISTS 'toko'@'localhost' IDENTIFIED BY 'toko123';
CREATE USER IF NOT EXISTS 'toko'@'127.0.0.1' IDENTIFIED BY 'toko123';
GRANT ALL ON toko_sembako.* TO 'toko'@'localhost';
GRANT ALL ON toko_sembako.* TO 'toko'@'127.0.0.1';