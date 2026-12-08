-- Create the sales table to store customer transactions
CREATE TABLE sales (
    order_number INTEGER,
    line_item INTEGER,
    order_date DATE,
    delivery_date DATE,
    customer_key INTEGER,
    store_key INTEGER,
    product_key INTEGER,
    quantity INTEGER,
    currency_code TEXT,
    PRIMARY KEY (order_number, line_item));
	-- Create primary key from order number and line item

-- Verify the total number of imported sales records
SELECT COUNT(*) AS total_sales
FROM sales;

-- Preview sales records to verify data was imported correctly
SELECT
    *
FROM
    sales
LIMIT 10;