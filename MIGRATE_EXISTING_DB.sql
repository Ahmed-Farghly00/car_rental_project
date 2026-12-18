-- OPTIONAL: Use ONLY if you already imported the previous version of DDL.sql.
-- If you are creating a fresh database, do not run this file; use the new DDL.sql instead.
USE car_rental;

ALTER TABLE customers ADD COLUMN password_hash VARCHAR(255) NULL;

CREATE TABLE IF NOT EXISTS admin_users (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO admin_users (full_name, email, password_hash)
SELECT 'System Administrator', 'admin@carrental.local', '$2y$12$v0lUD7pL13zD6yB3e5LiGu7JhIxRMRAW8pFvgxblaHEK.GwneBCzC'
WHERE NOT EXISTS (SELECT 1 FROM admin_users WHERE email = 'admin@carrental.local');

-- The old constraints may allow zero-day reservations or zero-value payments.
-- For a clean, fully updated schema, export your existing data and recreate the DB using DDL.sql.
