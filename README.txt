CAR RENTAL SYSTEM - PROJECT PACKAGE
===================================

TECHNOLOGY
- PHP 8+
- MySQL 8+
- HTML, CSS and JavaScript
- Recommended local environment: XAMPP (Apache + MySQL + PHP)

INSTALLATION
1. Install and open XAMPP. Start Apache and MySQL.
2. Open http://localhost/phpmyadmin
3. Import DDL.sql first. This creates the car_rental database and all tables.
4. Import DML.sql second. This inserts the demonstration offices, customers, cars, reservations and payments.
   IMPORTANT: Run DML.sql only once on a fresh database, otherwise duplicate unique values will be inserted.
5. Copy the car_rental_project folder into XAMPP's htdocs directory.
6. Open config.php and set DB_HOST, DB_NAME, DB_USER and DB_PASS to your local MySQL settings.
7. Visit http://localhost/car_rental_project/

DEMO ADMIN LOGIN
Email: admin@carrental.local
Password: Admin123!
Change this password before any real deployment. The password is stored as a password hash in the database.

CUSTOMER LOGIN
Use Create account to register a new customer. Existing sample customers in DML.sql do not have passwords, so they cannot log in until they register with a new email or an administrator adds a password hash.

FEATURES
- Customer registration and login
- Search/filter cars by make, daily rate, city and rental dates
- Reservation creation with date-overlap validation
- Customer reservation history
- Payment record creation (demo only; no real card/bank processing)
- Admin dashboard
- Manage offices, add cars and update car status
- Update reservation status, pickup and return dates
- Review/update payment status
- Reservations, daily payments and car-status reports

IMPORTANT SCOPE / DEMO NOTES
- The payment page records a payment row as Pending. It does not connect to a payment gateway.
- The website is a local academic demonstration. Before production use, add HTTPS, stronger role/permission management, audit logs, rate limiting, backups, and robust transaction/locking around booking.
- DML.sql contains sample records with fixed December 2026 dates for repeatable demonstration. Use the date filters in the website/report pages accordingly.
- Reservation return_date is treated as an exclusive date boundary: a car returned on a date may be booked by another customer starting that same date, subject to the actual handover process.

SQL FILE ORDER
1. DDL.sql
2. DML.sql
3. Reports.sql (optional standalone report queries)

UPDATING AN EARLIER VERSION
If you already imported the previous project DDL into a database, do not assume re-importing the new DDL will alter existing tables. Back up your data first. You may run MIGRATE_EXISTING_DB.sql to add customer password hashes and the admin account. For all updated constraints, the cleanest approach for a class demo is to export any data you need and recreate the database using the new DDL.sql, then run DML.sql once.
