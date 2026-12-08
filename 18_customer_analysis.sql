-- Calculate customer spending by country
SELECT
    customers.country,
    COUNT(DISTINCT sales_analysis.customer_key) AS total_customers,
    COUNT(DISTINCT order_number) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(revenue) / COUNT(DISTINCT sales_analysis.customer_key), 2) AS revenue_per_customer,
    ROUND(SUM(revenue) / COUNT(DISTINCT order_number), 2) AS average_order_value
FROM sales_analysis
INNER JOIN customers
    ON sales_analysis.customer_key = customers.customer_key
GROUP BY customers.country
ORDER BY total_revenue DESC;
-- Result: The United States had the most customers, orders and revenue
-- US customers spent the most per customer at $5,235.13
-- Australia had the highest average order value at $2,291.15
-- France had the lowest total revenue and revenue per customer
-- The Netherlands had the lowest average order value at $2,010.40

-- Calculate total orders and spending for each customer
WITH customer_purchases AS (
    SELECT
        sales_analysis.customer_key,
        customers.country,
        COUNT(DISTINCT order_number) AS total_orders,
        ROUND(SUM(revenue), 2) AS total_revenue,
        ROUND(SUM(revenue) / COUNT(DISTINCT order_number), 2) AS average_order_value
    FROM sales_analysis
    INNER JOIN customers
        ON sales_analysis.customer_key = customers.customer_key
    GROUP BY
        sales_analysis.customer_key,
        customers.country)
SELECT
    country,
    COUNT(*) AS total_customers,
    COUNT(CASE WHEN total_orders > 1 THEN 1 END) AS repeat_customers,
	ROUND(COUNT(CASE WHEN total_orders > 1 THEN 1 END) * 100.0 / COUNT(*), 2) AS repeat_customer_rate
FROM 
	customer_purchases
GROUP BY 
	country
ORDER BY
	repeat_customer_rate DESC;
-- Result: The United States had the highest repeat customer rate at 69.38%
-- Australia had the lowest repeat customer rate at 37.69%
-- The United States was the only country above the overall rate of 61.18%
-- Australian customers had the highest average order value but the lowest repeat customer rate
-- US customers had the highest spending per customer and repeat customer rate

-- Check the minimum and maximum customer ages at the time of purchase to make age groups
SELECT
    MIN(EXTRACT(YEAR FROM AGE(order_date, birthday))) AS min_age,
    MAX(EXTRACT(YEAR FROM AGE(order_date, birthday))) AS max_age
FROM sales_analysis
INNER JOIN customers
    ON sales_analysis.customer_key = customers.customer_key;

-- Calculate customer age at the time of purchase
WITH customer_ages AS (
    SELECT
        sales_analysis.customer_key,
        order_number,
        revenue,
        EXTRACT(YEAR FROM AGE(order_date, birthday)) AS customer_age 
		-- AGE subrtacts the two dates to find age at date of purchase
    FROM sales_analysis
    INNER JOIN customers
        ON sales_analysis.customer_key = customers.customer_key),

-- Assign customers to age groups
customer_age_groups AS (
    SELECT
        *,
        CASE
            WHEN customer_age < 25 THEN 'Under 25'
            WHEN customer_age < 35 THEN '25-34'
            WHEN customer_age < 45 THEN '35-44'
            WHEN customer_age < 55 THEN '45-54'
            WHEN customer_age < 65 THEN '55-64'
            ELSE '65+'
        END AS age_group
    FROM customer_ages)

-- Calculate customer spending by age group
SELECT
    age_group,
    COUNT(DISTINCT customer_key) AS total_customers,
    COUNT(DISTINCT order_number) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(revenue) / COUNT(DISTINCT customer_key), 2) AS revenue_per_customer,
    ROUND(SUM(revenue) / COUNT(DISTINCT order_number), 2) AS average_order_value
FROM customer_age_groups
GROUP BY age_group
ORDER BY total_revenue DESC;
-- Result: Customers aged 65+ generated the most revenue at $15.43M
-- Customers aged 65+ also had the highest spending per customer
-- Customers aged 25-34 had the highest average order value at $2,162.50
-- Customers under 25 generated the least total revenue
-- Customers under 25 had the second-highest spending per customer
-- Customers aged 45-54 had the lowest spending per customer and order
-- Customers may appear in multiple age groups as they age over time

-- Calculate customer spending by gender
SELECT
    customers.gender,
    COUNT(DISTINCT sales_analysis.customer_key) AS total_customers,
    COUNT(DISTINCT order_number) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(revenue) / COUNT(DISTINCT sales_analysis.customer_key), 2) AS revenue_per_customer,
    ROUND(SUM(revenue) / COUNT(DISTINCT order_number), 2) AS average_order_value
FROM sales_analysis
INNER JOIN customers
    ON sales_analysis.customer_key = customers.customer_key
GROUP BY customers.gender
ORDER BY total_revenue DESC;
-- Result: Male customers generated more revenue than female customers
-- Male customers = 50.82% of total revenue
-- Female customers = 49.18% of total revenue
-- Customer spending pretty even by gender

-- Calculate total orders and spending for each customer
WITH customer_purchases AS (
    SELECT
        customer_key,
        COUNT(DISTINCT order_number) AS total_orders,
        SUM(revenue) AS total_revenue
    FROM sales_analysis
    GROUP BY customer_key),

-- Separate repeat customers from one-time customers
customer_groups AS (
    SELECT
        *,
        CASE
            WHEN total_orders > 1 THEN 'Repeat Customer'
            ELSE 'One-Time Customer'
        END AS customer_type
    FROM customer_purchases)

-- Compare spending by customer type
SELECT
    customer_type,
    COUNT(*) AS total_customers,
    SUM(total_orders) AS total_orders,
    ROUND(SUM(total_revenue), 2) AS total_revenue,
    ROUND(SUM(total_revenue) / COUNT(*), 2) AS revenue_per_customer,
    ROUND(SUM(total_revenue) / SUM(total_orders), 2) AS average_order_value
FROM customer_groups
GROUP BY customer_type
ORDER BY total_revenue DESC;
-- Result: Repeat customers generated 82.39% of total revenue
-- Repeat customers spent nearly three times as much per customer
-- Average order value was pretty equal between both groups