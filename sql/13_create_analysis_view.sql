-- Check the date range of sales
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM sales;
-- Result: Sales data covers January 2016 through February 2021
-- 2021 is an incomplete year

-- Create a reusable view for sales and profitability analysis
-- Using VIEW to make a reusable "template" table without storing duplicate data
CREATE VIEW sales_analysis AS
SELECT
    sales.*,
    products.product_name,
    products.brand,
    products.category,
    products.subcategory,
    products.unit_price_usd,
    products.unit_cost_usd,
    sales.quantity * products.unit_price_usd AS revenue,
    sales.quantity * products.unit_cost_usd AS cost_of_goods_sold,
    sales.quantity * (products.unit_price_usd - products.unit_cost_usd) AS gross_profit
FROM sales
INNER JOIN products
    ON sales.product_key = products.product_key;

-- Validate the row count and calculated columns in the sales analysis view
-- Subtract non-NULL values from the total row count to identify missing values
SELECT
    COUNT(*) AS total_rows,
    COUNT(*) - COUNT(revenue) AS missing_revenue,
    COUNT(*) - COUNT(cost_of_goods_sold) AS missing_cost,
    COUNT(*) - COUNT(gross_profit) AS missing_profit,
    COUNT(CASE WHEN revenue <= 0 THEN 1 END) AS invalid_revenue,
    COUNT(CASE WHEN cost_of_goods_sold <= 0 THEN 1 END) AS invalid_cost,
    COUNT(CASE WHEN gross_profit < 0 THEN 1 END) AS negative_profit,
    COUNT(CASE WHEN gross_profit != revenue - cost_of_goods_sold
        THEN 1 END) AS incorrect_profit
FROM sales_analysis;
-- Result: All sales records are retained and financial calculations are valid