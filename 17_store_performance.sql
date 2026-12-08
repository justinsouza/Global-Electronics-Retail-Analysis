-- Calculate revenue and gross profit by store and location
SELECT
    sales_analysis.store_key,
    stores.country,
    stores.state,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(gross_profit), 2) AS total_gross_profit
FROM sales_analysis
INNER JOIN stores
    ON sales_analysis.store_key = stores.store_key
GROUP BY sales_analysis.store_key, stores.country, stores.state
ORDER BY total_revenue DESC;
-- Result: Online sales generated $11.40M in revenue and $6.67M in gross profit
-- Nevada generated the most revenue among physical stores at $1.42M
-- Nine of the top 10 physical stores by revenue are in the United States
-- Northern Territory, Australia generated the least revenue among stores with recorded sales

-- Calculate revenue and gross profit by store country
SELECT
    stores.country,
    COUNT(DISTINCT stores.store_key) AS total_stores,
    ROUND(SUM(revenue), 2) AS total_revenue,
	ROUND(SUM(revenue) / COUNT(DISTINCT stores.store_key), 2) AS revenue_per_store,
    ROUND(SUM(gross_profit), 2) AS total_gross_profit,
    ROUND(SUM(gross_profit) / SUM(revenue) * 100, 2) AS gross_profit_margin
FROM sales_analysis
INNER JOIN stores
    ON sales_analysis.store_key = stores.store_key
WHERE stores.country != 'Online'
GROUP BY stores.country
ORDER BY total_revenue DESC;
-- Result: The United States generated the most revenue and gross profit
-- Canada generated the highest revenue per store at $1.20M
-- The United States ranked second in revenue per store at $1.19M
-- France generated the lowest total revenue and revenue per store
-- Australia had the highest gross profit margin at 59.24%
-- Canada had the lowest gross profit margin at 58.26%
-- Gross profit margins varied by less than one percentage point across countries
-- Revenue per store does not account for store size or opening date

-- Compare online and physical store sales performance
SELECT
    CASE
        WHEN store_key = 0 THEN 'Online'
        ELSE 'Physical Store'
    END AS sales_channel,
    COUNT(DISTINCT order_number) AS total_orders,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(gross_profit), 2) AS total_gross_profit,
    ROUND(SUM(gross_profit) / SUM(revenue) * 100, 2) AS gross_profit_margin,
    ROUND(SUM(revenue) / COUNT(DISTINCT order_number), 2) AS average_order_value
FROM sales_analysis
GROUP BY sales_channel
ORDER BY total_revenue DESC;
-- Result: Physical stores accounted for 79.55% of total revenue
-- Online sales accounted for 20.45% of total revenue
-- Physical stores generated more orders and units sold
-- Gross profit margins were nearly identical across both channels
-- Physical stores had a higher average order value