
-- FSD-020: ER Diagram and Database Normalization
-- Database: Service Booking Portal

CREATE DATABASE IF NOT EXISTS service_booking_portal;

USE service_booking_portal;

-- 1. Roles Table
CREATE TABLE roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE
);

-- 2. Users Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES roles(role_id)
);

-- 3. Services Table
CREATE TABLE services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL
);

-- 4. Bookings Table
CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    service_id INT NOT NULL,
    booking_date DATE NOT NULL,
    booking_time TIME NOT NULL,
    booking_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

-- 5. Booking Status History Table
CREATE TABLE booking_status_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    status VARCHAR(30) NOT NULL,
    changed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    remarks VARCHAR(255),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

-- Sample Data

INSERT INTO roles (role_name)
VALUES ('Customer'), ('Admin');

INSERT INTO users (name, email, phone, role_id)
VALUES ('Arun', 'arun@example.com', '9876543210', 1);

INSERT INTO services (service_name, description, price)
VALUES ('Plumbing', 'Home plumbing service', 500.00);

INSERT INTO bookings
(user_id, service_id, booking_date, booking_time, booking_status)
VALUES (1, 1, '2026-12-15', '10:00:00', 'Pending');

INSERT INTO booking_status_history (booking_id, status, remarks)
VALUES (1, 'Pending', 'Booking created');

-- Test 1: Trace customer booking and service
SELECT
    u.name AS customer_name,
    b.booking_id,
    s.service_name,
    b.booking_date,
    b.booking_status
FROM bookings b
JOIN users u ON b.user_id = u.user_id
JOIN services s ON b.service_id = s.service_id;

-- Test 2: View booking status history
SELECT
    b.booking_id,
    h.status,
    h.changed_at,
    h.remarks
FROM booking_status_history h
JOIN bookings b ON h.booking_id = b.booking_id;

-- Test 3: Count bookings for each service
SELECT
    s.service_name,
    COUNT(b.booking_id) AS total_bookings
FROM services s
LEFT JOIN bookings b ON s.service_id = b.service_id
GROUP BY s.service_id, s.service_name;
