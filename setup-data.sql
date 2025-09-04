-- Note: Directory creation happens in setup-script.sh before this runs

-- Create Iceberg schema with explicit location
CREATE SCHEMA IF NOT EXISTS iceberg.sales_data_i 
WITH (location = 'file:///tmp/hive-warehouse/sales_data');

CREATE TABLE IF NOT EXISTS iceberg.sales_data_i.customers_i (
    customer_id BIGINT,
    customer_name VARCHAR,
    email VARCHAR,
    created_date DATE
);

CREATE TABLE IF NOT EXISTS iceberg.sales_data_i.orders_i (
    order_id BIGINT,
    customer_id BIGINT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);

-- Insert sample data into Iceberg tables
INSERT INTO iceberg.sales_data_i.customers_i VALUES 
(1, 'John Doe', 'john@example.com', DATE '2024-01-01'),
(2, 'Jane Smith', 'jane@example.com', DATE '2024-01-02'),
(3, 'Bob Johnson', 'bob@example.com', DATE '2024-01-03');

INSERT INTO iceberg.sales_data_i.orders_i VALUES 
(101, 1, DATE '2024-01-15', 299.99),
(102, 2, DATE '2024-01-16', 149.50),
(103, 1, DATE '2024-01-17', 89.99),
(104, 3, DATE '2024-01-18', 199.99);

-- Create Hive schema with explicit location
CREATE SCHEMA IF NOT EXISTS hive.legacy_data_h
WITH (location = 'file:///tmp/hive-warehouse/legacy_data');

CREATE TABLE IF NOT EXISTS hive.legacy_data_h.old_customers_h (
    customer_id BIGINT,
    customer_name VARCHAR,
    phone VARCHAR
) WITH (format = 'TEXTFILE');

CREATE TABLE IF NOT EXISTS hive.legacy_data_h.old_orders_h (
    order_id BIGINT,
    customer_id BIGINT,
    order_value DOUBLE
) WITH (format = 'TEXTFILE');

-- Insert data into Hive tables
INSERT INTO hive.legacy_data_h.old_customers_h VALUES 
(1001, 'Legacy Customer 1', '555-0001'),
(1002, 'Legacy Customer 2', '555-0002');

INSERT INTO hive.legacy_data_h.old_orders_h VALUES 
(2001, 1001, 500.00),
(2002, 1002, 750.00);

SHOW TABLES FROM hive.legacy_data_h;
SHOW TABLES FROM iceberg.sales_data_i;
