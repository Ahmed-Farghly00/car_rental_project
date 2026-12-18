-- Car Rental System | MySQL 8+
-- Run DDL.sql, then DML.sql, then Reports.sql.
CREATE DATABASE IF NOT EXISTS car_rental CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE car_rental;

CREATE TABLE IF NOT EXISTS offices (
    office_id INT AUTO_INCREMENT PRIMARY KEY,
    office_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    driving_license_no VARCHAR(40) NOT NULL UNIQUE,
    address VARCHAR(200),
    password_hash VARCHAR(255) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS admin_users (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS cars (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    office_id INT NOT NULL,
    model VARCHAR(80) NOT NULL,
    make VARCHAR(60) NOT NULL,
    car_year YEAR NOT NULL,
    plate_id VARCHAR(30) NOT NULL UNIQUE,
    color VARCHAR(30),
    transmission VARCHAR(20),
    fuel_type VARCHAR(20),
    seats TINYINT UNSIGNED,
    daily_rate DECIMAL(10,2) NOT NULL,
    car_status ENUM('available','rented','out_of_service') NOT NULL DEFAULT 'available',
    CONSTRAINT fk_cars_office FOREIGN KEY (office_id) REFERENCES offices(office_id),
    CONSTRAINT chk_car_rate CHECK (daily_rate > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    car_id INT NOT NULL,
    pickup_office_id INT NOT NULL,
    return_office_id INT NOT NULL,
    reservation_date DATE NOT NULL,
    pickup_date DATE NOT NULL,
    return_date DATE NOT NULL,
    actual_pickup_date DATE NULL,
    actual_return_date DATE NULL,
    reservation_status ENUM('confirmed','picked_up','completed','cancelled') NOT NULL DEFAULT 'confirmed',
    total_amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_res_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_res_car FOREIGN KEY (car_id) REFERENCES cars(car_id),
    CONSTRAINT fk_res_pickup_office FOREIGN KEY (pickup_office_id) REFERENCES offices(office_id),
    CONSTRAINT fk_res_return_office FOREIGN KEY (return_office_id) REFERENCES offices(office_id),
    CONSTRAINT chk_res_dates CHECK (return_date > pickup_date),
    CONSTRAINT chk_res_amount CHECK (total_amount >= 0),
    CONSTRAINT chk_actual_dates CHECK (actual_return_date IS NULL OR actual_pickup_date IS NOT NULL)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('cash','card','bank_transfer') NOT NULL,
    payment_status ENUM('paid','pending','refunded') NOT NULL DEFAULT 'paid',
    CONSTRAINT fk_payment_reservation FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id),
    CONSTRAINT chk_payment_amount CHECK (amount > 0)
) ENGINE=InnoDB;

CREATE INDEX idx_reservation_dates ON reservations(pickup_date, return_date, reservation_status);
CREATE INDEX idx_reservation_customer ON reservations(customer_id);
CREATE INDEX idx_payment_date ON payments(payment_date, payment_status);
CREATE INDEX idx_car_search ON cars(make, model, car_year, car_status, daily_rate);

-- Demo administrator. Change this password after first login.
INSERT INTO admin_users (full_name, email, password_hash)
SELECT 'System Administrator', 'admin@carrental.local', '$2y$12$v0lUD7pL13zD6yB3e5LiGu7JhIxRMRAW8pFvgxblaHEK.GwneBCzC'
WHERE NOT EXISTS (SELECT 1 FROM admin_users WHERE email = 'admin@carrental.local');
