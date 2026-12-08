-- Check for products with zero or negative costs or prices
SELECT *
FROM products
WHERE unit_cost_usd <= 0
    OR unit_price_usd <= 0;
-- Result: No zero or negative product costs or prices found

-- Check for zero or negative sales quantities
SELECT *
FROM sales
WHERE quantity <= 0;
-- Result: No zero or negative sales quantities found

-- Check for zero or negative exchange rates
SELECT *
FROM exchange_rates
WHERE exchange <= 0;
-- Result: No zero or negative exchange rates found

-- Check for delivery dates that occur before order dates
SELECT *
FROM sales
WHERE delivery_date < order_date;
-- Result: No delivery dates occur before order dates

-- Check for zero or negative store sizes
SELECT *
FROM stores
WHERE square_meters <= 0;
-- Result: No zero or negative store sizes

-- Check for orders placed before store opened
SELECT *
FROM sales
JOIN stores
    ON sales.store_key = stores.store_key
WHERE sales.order_date < stores.open_date;
-- Result: No orders were placed before the corresponding store opened

-- Check for orders placed before the customer's date of birth
SELECT *
FROM sales
JOIN customers
    ON sales.customer_key = customers.customer_key
WHERE sales.order_date < customers.birthday;
-- Result: No orders were placed before a customer's date of birth

-- Check for products with a selling price below their unit cost 
-- Not necessarily invalid but checking since I am analyzing profitability
SELECT *
FROM products
WHERE unit_price_usd < unit_cost_usd;
-- Result: No products have a selling price below their unit cost