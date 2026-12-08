-- Check for sales with no matching customer
SELECT sales.*
FROM sales
LEFT JOIN customers -- to keep all sales records 
    ON sales.customer_key = customers.customer_key 
WHERE customers.customer_key IS NULL;
-- Result: All sales have a matching customer

-- Check for sales with no matching product
SELECT sales.*
FROM sales
LEFT JOIN products
    ON sales.product_key = products.product_key
WHERE products.product_key IS NULL;
-- Result: All sales have a matching product

-- Check for sales with no matching store
SELECT sales.*
FROM sales
LEFT JOIN stores
    ON sales.store_key = stores.store_key
WHERE stores.store_key IS NULL;
-- Result: All sales have a matching store

-- Check for sales with no matching exchange rate
SELECT sales.*
FROM sales
LEFT JOIN exchange_rates
    ON sales.order_date = exchange_rates.date
    AND sales.currency_code = exchange_rates.currency
WHERE exchange_rates.date IS NULL;
-- Result: All sales have a matching exchange rate
-- All table relationships have been validated