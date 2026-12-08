-- Find missing values in the customers table
SELECT
    COUNT(*) - COUNT(customer_key) AS missing_customer_key,
    COUNT(*) - COUNT(gender) AS missing_gender,
    COUNT(*) - COUNT(name) AS missing_name,
    COUNT(*) - COUNT(city) AS missing_city,
    COUNT(*) - COUNT(state_code) AS missing_state_code,
    COUNT(*) - COUNT(state) AS missing_state,
    COUNT(*) - COUNT(zip_code) AS missing_zip_code,
    COUNT(*) - COUNT(country) AS missing_country,
    COUNT(*) - COUNT(continent) AS missing_continent,
    COUNT(*) - COUNT(birthday) AS missing_birthday
FROM
    customers;
-- Result: No NULL values were identified in the customers table

-- Find missing values in the products table
SELECT
    COUNT(*) - COUNT(product_key) AS missing_product_key,
    COUNT(*) - COUNT(product_name) AS missing_product_name,
    COUNT(*) - COUNT(brand) AS missing_brand,
    COUNT(*) - COUNT(color) AS missing_color,
    COUNT(*) - COUNT(unit_cost_usd) AS missing_unit_cost,
    COUNT(*) - COUNT(unit_price_usd) AS missing_unit_price,
    COUNT(*) - COUNT(subcategory_key) AS missing_subcategory_key,
    COUNT(*) - COUNT(subcategory) AS missing_subcategory,
    COUNT(*) - COUNT(category_key) AS missing_category_key,
    COUNT(*) - COUNT(category) AS missing_category
FROM
    products;
-- Result: No NULL values were identified in the products table

-- Find missing values in the stores table
SELECT
    COUNT(*) - COUNT(store_key) AS missing_store_key,
    COUNT(*) - COUNT(country) AS missing_country,
    COUNT(*) - COUNT(state) AS missing_state,
    COUNT(*) - COUNT(square_meters) AS missing_square_meters,
    COUNT(*) - COUNT(open_date) AS missing_open_date
FROM
    stores;

-- Identify the store with a missing square_meters value
SELECT
    *
FROM
    stores
WHERE
    square_meters IS NULL;
-- Result: One missing value was identified in square_meters
-- Kepp the missing value because an online store has no physical location

-- Check for missing values in the exchange rates table
SELECT
    COUNT(*) - COUNT(date) AS missing_date,
    COUNT(*) - COUNT(currency) AS missing_currency,
    COUNT(*) - COUNT(exchange) AS missing_exchange
FROM
    exchange_rates;
-- No missing values found in the exchange rates table

-- Check for missing values in the sales table
SELECT
    COUNT(*) - COUNT(order_number) AS missing_order_number,
    COUNT(*) - COUNT(line_item) AS missing_line_item,
    COUNT(*) - COUNT(order_date) AS missing_order_date,
    COUNT(*) - COUNT(delivery_date) AS missing_delivery_date,
    COUNT(*) - COUNT(customer_key) AS missing_customer_key,
    COUNT(*) - COUNT(store_key) AS missing_store_key,
    COUNT(*) - COUNT(product_key) AS missing_product_key,
    COUNT(*) - COUNT(quantity) AS missing_quantity,
    COUNT(*) - COUNT(currency_code) AS missing_currency_code
FROM
    sales;

-- Check which stores have missing delivery dates
SELECT
    store_key,
    COUNT(*) AS missing_delivery_dates
FROM
    sales
WHERE
    delivery_date IS NULL
GROUP BY
    store_key
ORDER BY
    store_key;
-- Found 49,719 missing delivery dates
-- All missing delivery dates belong to physical stores
-- Keep NULL values because in-store purchases most likely don't require delivery