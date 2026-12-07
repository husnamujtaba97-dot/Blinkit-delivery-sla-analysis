-- Blinkit Delivery SLA Diagnostic: Stage 1 database setup
-- Practice data only: these are simulated records, not actual Blinkit data.

CREATE DATABASE IF NOT EXISTS blinkit_sla;
USE blinkit_sla;

DROP TABLE IF EXISTS deliveries;

CREATE TABLE deliveries (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    city VARCHAR(50) NOT NULL,
    cluster VARCHAR(30) NOT NULL,
    store_id VARCHAR(40) NOT NULL,
    product_category VARCHAR(50) NOT NULL,
    order_hour TINYINT NOT NULL,
    delivery_minutes DECIMAL(5,1) NULL,
    order_status VARCHAR(20) NOT NULL,
    delivery_partner_id VARCHAR(30) NOT NULL,
    distance_km DECIMAL(5,1) NOT NULL,
    order_value DECIMAL(10,2) NOT NULL
);

-- Import the CSV using MySQL Workbench:
-- 1. In the SCHEMAS panel, expand blinkit_sla.
-- 2. Right-click Tables and choose Table Data Import Wizard.
-- 3. Select blinkit_sla_practice_dataset.csv.
-- 4. Select the existing 'deliveries' table (do not create a second table).
-- 5. Confirm column mapping and finish.

-- Verify the import:
SELECT COUNT(*) AS total_rows FROM deliveries;
SELECT * FROM deliveries LIMIT 10;

-- Check the delivered-order KPI definition:
SELECT
    COUNT(*) AS delivered_orders,
    SUM(CASE WHEN delivery_minutes <= 10 THEN 1 ELSE 0 END) AS on_time_orders,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_minutes <= 10 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS on_time_percentage
FROM deliveries
WHERE order_status = 'Delivered';
