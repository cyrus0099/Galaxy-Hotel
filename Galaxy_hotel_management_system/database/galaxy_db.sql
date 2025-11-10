CREATE DATABASE IF NOT EXISTS galaxy_db;
USE galaxy_db;

drop database galaxy_db;

CREATE TABLE IF NOT EXISTS tbl_login (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    log_uname VARCHAR(50) NOT NULL UNIQUE,
    log_pass VARCHAR(255) NOT NULL,
    log_fname VARCHAR(100) NOT NULL,
    log_cnum VARCHAR(15) NOT NULL,
    log_email VARCHAR(100) NOT NULL,
    log_squest VARCHAR(255) NOT NULL,
    log_sqans VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

select * from tbl_login;

CREATE TABLE IF NOT EXISTS types (
    typeid INT AUTO_INCREMENT PRIMARY KEY,
    type VARCHAR(100) NOT NULL UNIQUE,
    type_price INT NOT NULL
);

select * from types;

CREATE TABLE IF NOT EXISTS room (
    roomid INT AUTO_INCREMENT PRIMARY KEY,
    roomnumber VARCHAR(20) NOT NULL UNIQUE,
    roomtype VARCHAR(100) NOT NULL,
    price int NOT NULL,
    status ENUM('Available', 'Occupied') DEFAULT 'Available',
    FOREIGN KEY (roomtype) REFERENCES types(type) ON UPDATE CASCADE
);

select * from room;

CREATE TABLE IF NOT EXISTS client (
    clientid INT AUTO_INCREMENT PRIMARY KEY,
    roomno VARCHAR(20) NOT NULL,
    Fullname VARCHAR(255) NOT NULL,
    Cnumber VARCHAR(15) NOT NULL,
    Address TEXT NOT NULL,
    GovType ENUM('Driver License', 'Phil Health', 'NBI', 'Passport', 'National ID') NOT NULL,
    GovID VARCHAR(50) NOT NULL,
    CheckIN DATE NOT NULL,
    CheckOUT DATE NOT NULL,
    Rprice INT NOT NULL,
    Paid INT DEFAULT 0,
    Discount int DEFAULT 0,
    TOTAL INT NOT NULL,
    Stat ENUM('Checked IN', 'Checked OUT') DEFAULT 'Checked IN',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (roomno) REFERENCES room(roomnumber) ON UPDATE CASCADE
);

select * from room