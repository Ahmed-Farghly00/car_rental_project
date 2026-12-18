USE car_rental;
SET @start_date = '2026-12-01';
SET @end_date = '2026-12-31';
SET @status_day = '2026-12-12';
SET @customer_id = 1;

-- Report 1: Reservations created within a selected period, with customer/car/office details.
SELECT r.reservation_id, r.reservation_date, r.pickup_date, r.return_date,
       r.reservation_status, r.total_amount,
       c.full_name, c.email, c.phone, c.driving_license_no,
       ca.make, ca.model, ca.car_year, ca.plate_id,
       po.office_name AS pickup_office, ro.office_name AS return_office
FROM reservations r
JOIN customers c ON c.customer_id = r.customer_id
JOIN cars ca ON ca.car_id = r.car_id
JOIN offices po ON po.office_id = r.pickup_office_id
JOIN offices ro ON ro.office_id = r.return_office_id
WHERE r.reservation_date >= @start_date AND r.reservation_date < DATE_ADD(@end_date, INTERVAL 1 DAY)
ORDER BY r.reservation_date, r.reservation_id;

-- Report 2: Actual/expected status of every car on a selected day.
-- Half-open date intervals: pickup day included, return day excluded.
SELECT ca.car_id, ca.make, ca.model, ca.plate_id, o.office_name,
       CASE
         WHEN ca.car_status = 'out_of_service' THEN 'out_of_service'
         WHEN EXISTS (
           SELECT 1 FROM reservations r
           WHERE r.car_id = ca.car_id
             AND r.reservation_status IN ('picked_up','completed')
             AND r.actual_pickup_date <= @status_day
             AND (r.actual_return_date IS NULL OR r.actual_return_date > @status_day)
         ) THEN 'rented'
         WHEN EXISTS (
           SELECT 1 FROM reservations r
           WHERE r.car_id = ca.car_id
             AND r.reservation_status = 'confirmed'
             AND r.pickup_date <= @status_day
             AND r.return_date > @status_day
         ) THEN 'reserved'
         ELSE 'available'
       END AS status_on_selected_day
FROM cars ca JOIN offices o ON o.office_id = ca.office_id
ORDER BY ca.car_id;

-- Report 3: All reservations for one selected customer.
SELECT c.customer_id, c.full_name, c.email, c.phone, c.driving_license_no,
       r.reservation_id, r.reservation_date, r.pickup_date, r.return_date,
       r.reservation_status, ca.make, ca.model, ca.plate_id
FROM customers c
JOIN reservations r ON r.customer_id = c.customer_id
JOIN cars ca ON ca.car_id = r.car_id
WHERE c.customer_id = @customer_id
ORDER BY r.reservation_date;

-- Report 4A: Payment transactions in a selected period.
SELECT p.payment_date, p.payment_id, p.reservation_id, c.full_name,
       p.amount, p.payment_method, p.payment_status
FROM payments p
JOIN reservations r ON r.reservation_id = p.reservation_id
JOIN customers c ON c.customer_id = r.customer_id
WHERE p.payment_date >= @start_date AND p.payment_date < DATE_ADD(@end_date, INTERVAL 1 DAY)
ORDER BY p.payment_date, p.payment_id;

-- Report 4B: Daily totals of successful payments.
SELECT p.payment_date, SUM(p.amount) AS daily_paid_total
FROM payments p
WHERE p.payment_date >= @start_date AND p.payment_date < DATE_ADD(@end_date, INTERVAL 1 DAY)
  AND p.payment_status = 'paid'
GROUP BY p.payment_date ORDER BY p.payment_date;

-- Car search example: change the filters as required. Reservation conflicts are checked separately at booking time.
SET @search_make = NULL; -- Example: 'Toyota'
SET @max_rate = 1500;
SET @search_pickup = '2026-12-20';
SET @search_return = '2026-12-23';
SELECT ca.car_id, ca.make, ca.model, ca.car_year, ca.plate_id, ca.daily_rate,
       ca.transmission, ca.fuel_type, ca.seats, o.office_name
FROM cars ca JOIN offices o ON o.office_id = ca.office_id
WHERE ca.car_status <> 'out_of_service'
  AND (@search_make IS NULL OR ca.make = @search_make)
  AND (@max_rate IS NULL OR ca.daily_rate <= @max_rate)
  AND NOT EXISTS (
    SELECT 1 FROM reservations r
    WHERE r.car_id = ca.car_id
      AND r.reservation_status IN ('confirmed','picked_up')
      AND r.pickup_date < @search_return
      AND r.return_date > @search_pickup
  )
ORDER BY ca.daily_rate;
