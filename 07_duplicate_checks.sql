-- Check for duplicate customer IDs
SELECT
    customer_key,
    COUNT(*) AS duplicate_count
FROM
    customers
GROUP BY
    customer_key
HAVING
    COUNT(*) > 1;
-- Using HAVING to filters groups after aggregation
-- Result: No duplicate customer IDs were found

-- Check for duplicate product IDs
SELECT
    product_key,
    COUNT(*) AS duplicate_count
FROM
    products
GROUP BY
    product_key
HAVING
    COUNT(*) > 1;
-- Result: No duplicate product IDs were found

-- Check for duplicate store IDs
SELECT
    store_key,
    COUNT(*) AS duplicate_count
FROM
    stores
GROUP BY
    store_key
HAVING
    COUNT(*) > 1;
-- Result: No duplicate store IDs were found

-- Check for duplicate combinations of date and currency
SELECT
    date,
    currency,
    COUNT(*) AS duplicate_count
FROM
    exchange_rates
GROUP BY
    date,
    currency
HAVING
    COUNT(*) > 1;
-- Result: No duplicate exchange rates were found

-- Check for duplicate combinations of order number and line item
SELECT
    order_number,
    line_item,
    COUNT(*) AS duplicate_count
FROM
    sales
GROUP BY
    order_number,
    line_item
HAVING
    COUNT(*) > 1;
-- Result: No duplicate sale combinations were found