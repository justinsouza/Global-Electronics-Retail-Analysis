-- Create the products table to store product and pricing information
-- Using TEXT because original CSV contains dollar signs
CREATE TABLE products (
    product_key INTEGER PRIMARY KEY,
    product_name TEXT,
    brand TEXT,
    color TEXT,
    unit_cost_usd TEXT,
    unit_price_usd TEXT,
    subcategory_key TEXT,
    subcategory TEXT,
    category_key TEXT,
    category TEXT);

-- Verify the total number of imported product records
SELECT COUNT(*) AS total_products
FROM products;

-- Preview product records to verify data was imported correctly
SELECT
    *
FROM
    products
LIMIT 10;