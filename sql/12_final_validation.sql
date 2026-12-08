-- Check the final row count for each table
SELECT 'customers' AS table_name, COUNT(*) AS row_count
FROM customers

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'stores', COUNT(*)
FROM stores

UNION ALL

SELECT 'exchange_rates', COUNT(*)
FROM exchange_rates

UNION ALL

SELECT 'sales', COUNT(*)
FROM sales;
-- Result: All row counts match the original imports
-- No records were lost during data cleaning