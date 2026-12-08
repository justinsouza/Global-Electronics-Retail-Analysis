-- Calculate annual revenue and gross profit
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(gross_profit), 2) AS total_gross_profit
FROM sales_analysis
GROUP BY year
ORDER BY year;
-- Result: Revenue and gross profit increased from 2016 to 2019
-- Both peaked in 2019 before declining significantly in 2020
-- 2021 contains incomplete annual data

-- Calculate gross profit margin by year
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    ROUND(SUM(gross_profit) / SUM(revenue) * 100, 2) AS gross_profit_margin
FROM sales_analysis
GROUP BY year
ORDER BY year;
-- Result: Annual gross profit margins remained between 58.37% and 59.12%
-- The decline in gross profit in 2020 was driven by lower revenue

-- Calculate year-over-year revenue growth
-- Create a CTE to calculate total revenue for each year
WITH annual_revenue AS (
    SELECT
        EXTRACT(YEAR FROM order_date) AS year,
        SUM(revenue) AS total_revenue
    FROM sales_analysis
    -- Exclude 2021 because it is an incomplete year
    WHERE order_date < '2021-01-01'
    GROUP BY year)
-- Compare current year revenue with previous year revenue
SELECT
    a.year,
    ROUND(a.total_revenue, 2) AS total_revenue,
    ROUND(b.total_revenue, 2) AS previous_year_revenue,
    -- Calculate the percentage change in revenue
    ROUND((a.total_revenue - b.total_revenue)
        / b.total_revenue * 100, 2) AS yoy_growth
-- Use "a" to represent the current year
FROM annual_revenue AS a
-- Join the CTE to itself using "b" to represent the previous year
LEFT JOIN annual_revenue AS b
	-- Match each year with the previous year
    ON a.year = b.year + 1
-- Sort results by year
ORDER BY a.year;
-- Result: Revenue growth peaked in 2018 at 72.32%
-- Revenue declined by 49.11% in 2020
-- 2021 was excluded because it is an incomplete year

-- Calculate revenue and gross profit by calendar month
SELECT
    EXTRACT(MONTH FROM order_date) AS month,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(gross_profit), 2) AS total_gross_profit
FROM sales_analysis
WHERE order_date < '2021-01-01'
GROUP BY month
ORDER BY month;
-- Result: December, February and January generated the most revenue
-- April generated the least revenue across all calendar months
-- Need to investigate why rev is low in April

-- Calculate April revenue by year
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    COUNT(DISTINCT order_number) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales_analysis
WHERE EXTRACT(MONTH FROM order_date) = 4
GROUP BY year
ORDER BY year;
-- Result: April sales were low in all five years
-- The reason for low April sales is still unknown

-- Calculate the number of days with sales in April by year
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    COUNT(DISTINCT order_date) AS sales_days
FROM sales_analysis
WHERE EXTRACT(MONTH FROM order_date) = 4
GROUP BY year
ORDER BY year;
-- Result: April has only 5 to 7 days with recorded sales each year
-- Less recorded sales days can explain the low April revenue
-- Not sure whether sales data is missing or no sales occurred on other days

-- Count the number of days with sales by calendar month
SELECT
    EXTRACT(MONTH FROM order_date) AS month,
    COUNT(DISTINCT order_date) AS sales_days
FROM sales_analysis
WHERE order_date < '2021-01-01'
GROUP BY month
ORDER BY month;
-- Result: March and April have the fewest days with sales
-- That explains the lower revenue in both months
-- Still can't be sure it is a demand issue or if there is missing data