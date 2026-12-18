USE car_rental;

INSERT INTO offices (office_name, city, address, phone) VALUES
('Alexandria Main Office', 'Alexandria', 'Smouha, Alexandria', '034000001'),
('Cairo Office', 'Cairo', 'Nasr City, Cairo', '022000002'),
('Giza Office', 'Giza', 'Dokki, Giza', '023000003');

INSERT INTO customers (full_name, email, phone, driving_license_no, address) VALUES
('Ahmed Ali', 'ahmed@example.com', '01010000001', 'LIC-A1001', 'Alexandria'),
('Mona Hassan', 'mona@example.com', '01010000002', 'LIC-A1002', 'Cairo'),
('Omar Samir', 'omar@example.com', '01010000003', 'LIC-A1003', 'Giza'),
('Salma Adel', 'salma@example.com', '01010000004', 'LIC-A1004', 'Alexandria');

INSERT INTO cars (office_id, model, make, car_year, plate_id, color, transmission, fuel_type, seats, daily_rate, car_status) VALUES
(1, 'Corolla', 'Toyota', 2022, 'ALEX-101', 'White', 'Automatic', 'Petrol', 5, 1200.00, 'available'),
(1, 'Elantra', 'Hyundai', 2021, 'ALEX-102', 'Black', 'Automatic', 'Petrol', 5, 1100.00, 'rented'),
(2, 'Sunny', 'Nissan', 2023, 'CAI-201', 'Silver', 'Automatic', 'Petrol', 5, 950.00, 'available'),
(2, 'Octavia', 'Skoda', 2020, 'CAI-202', 'Blue', 'Automatic', 'Petrol', 5, 1400.00, 'out_of_service'),
(3, 'Tiggo 7', 'Chery', 2022, 'GIZ-301', 'Red', 'Automatic', 'Petrol', 5, 1300.00, 'available'),
(3, 'Civic', 'Honda', 2019, 'GIZ-302', 'Grey', 'Manual', 'Petrol', 5, 1000.00, 'available');

INSERT INTO reservations (customer_id, car_id, pickup_office_id, return_office_id, reservation_date, pickup_date, return_date, actual_pickup_date, actual_return_date, reservation_status, total_amount) VALUES
(1, 2, 1, 2, '2026-12-01', '2026-12-10', '2026-12-14', '2026-12-10', NULL, 'picked_up', 4400.00),
(2, 3, 2, 2, '2026-12-02', '2026-12-05', '2026-12-07', '2026-12-05', '2026-12-07', 'completed', 1900.00),
(3, 1, 1, 1, '2026-12-03', '2026-12-20', '2026-12-23', NULL, NULL, 'confirmed', 3600.00),
(4, 5, 3, 1, '2026-12-04', '2026-12-08', '2026-12-09', '2026-12-08', '2026-12-09', 'completed', 1300.00),
(1, 6, 3, 3, '2026-12-06', '2026-12-25', '2026-12-27', NULL, NULL, 'cancelled', 2000.00);

INSERT INTO payments (reservation_id, payment_date, amount, payment_method, payment_status) VALUES
(1, '2026-12-10', 2200.00, 'card', 'paid'),
(1, '2026-12-12', 2200.00, 'cash', 'paid'),
(2, '2026-12-05', 1900.00, 'card', 'paid'),
(3, '2026-12-03', 1000.00, 'bank_transfer', 'paid'),
(4, '2026-12-08', 1300.00, 'cash', 'paid'),
(5, '2026-12-06', 500.00, 'card', 'refunded');
