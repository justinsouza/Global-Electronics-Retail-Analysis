-- Review product costs and prices before cleaning
SELECT
    unit_cost_usd,
    unit_price_usd
FROM
    products
LIMIT 10;

-- Remove dollar signs and commas and convert costs and prices to numeric values
ALTER TABLE products
    ALTER COLUMN unit_cost_usd TYPE NUMERIC
    USING CAST(REPLACE(REPLACE(unit_cost_usd, '$', ''), ',', '') AS NUMERIC),
    ALTER COLUMN unit_price_usd TYPE NUMERIC
    USING CAST(REPLACE(REPLACE(unit_price_usd, '$', ''), ',', '') AS NUMERIC);
-- USING defines how existing values are converted when changing a column's data type

-- Check that costs and prices are now numeric
SELECT
    unit_cost_usd,
    unit_price_usd
FROM
    products
LIMIT 10;

-- Check the data types of all columns
SELECT
    table_name,
    column_name,
    data_type
FROM
    information_schema.columns
WHERE
    table_schema = 'public' -- limits the results to public schema
ORDER BY
    table_name,
    ordinal_position; -- keeps columns in their original order within table
-- Result: All five tables have correct data types