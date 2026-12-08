-- Verify that we are connected to the correct database
SELECT current_database();
-- Create the customers table to store customer demographics
CREATE TABLE customers (
    customer_key INTEGER PRIMARY KEY,
    gender TEXT,
    name TEXT,
    city TEXT,
    state_code TEXT,
    state TEXT,
    zip_code TEXT,
    country TEXT,
    continent TEXT,
    birthday DATE);
-- Verify the total number of imported customer data
SELECT COUNT(*) AS total_customers
FROM customers;
-- Preview customer data to verify data was imported correctly
SELECT
	*
FROM 
	customers
LIMIT 10;