-- Calculate revenue and gross profit by product category
SELECT
    category,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(gross_profit), 2) AS total_gross_profit
FROM sales_analysis
GROUP BY category
ORDER BY total_revenue DESC;
-- Result: Computers generated the most revenue and gross profit
-- Computers accounted for approximately 34.6% of total revenue
-- Home Appliances ranked second in revenue and gross profit
-- Games and Toys generated the least revenue and gross profit

-- Calculate gross profit margin by product category
SELECT
    category,
    ROUND(SUM(gross_profit) / SUM(revenue) * 100, 2) AS gross_profit_margin
FROM sales_analysis
GROUP BY category
ORDER BY gross_profit_margin DESC;
-- Result: Music, Movies and Audio Books had the highest gross profit margin at 60.98%
-- Games and Toys had the lowest gross profit margin at 54.73%
-- Computers generated the most revenue but ranked fourth in gross profit margin
-- Gross profit margins were similar across all categories

-- Analyze the top 10 products by revenue
SELECT
    product_key,
    product_name,
    category,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(gross_profit), 2) AS total_gross_profit,
    ROUND(SUM(gross_profit) / SUM(revenue) * 100, 2) AS gross_profit_margin
FROM sales_analysis
GROUP BY product_key, product_name, category
ORDER BY total_revenue DESC
LIMIT 10;
-- Result: Eight of the top 10 products by revenue are computers
-- The WWI Desktop PC2.33 X2330 Black generated the most revenue
-- Several leading products are different colors of the same models
-- The top 10 products by revenue and gross profit are identical
-- All 10 products have a gross profit margin of 66.87% (above the average of 58.58%)
-- The two HDTV products generated high revenue despite selling fewer units