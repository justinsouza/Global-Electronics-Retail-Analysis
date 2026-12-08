-- Calculate overall revenue, cost and gross profit
SELECT
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(cost_of_goods_sold), 2) AS total_cost,
    ROUND(SUM(gross_profit), 2) AS total_gross_profit
FROM sales_analysis;
-- Result: $55.76M in revenue, $23.09M in costs and $32.66M in gross profit

-- Calculate overall gross profit margin
SELECT
    ROUND(SUM(gross_profit) / SUM(revenue) * 100, 2) AS gross_profit_margin
FROM sales_analysis;
-- Result: Overall gross profit margin is 58.58%
-- About $0.59 in gross profit is generated for every dollar of revenue

-- Calculate total orders, units sold and unique customers
SELECT
    COUNT(DISTINCT order_number) AS total_orders,
    SUM(quantity) AS total_units_sold,
    COUNT(DISTINCT customer_key) AS total_customers
FROM sales_analysis;
-- Result: 26,326 orders, 197,757 units sold and 11,887 unique customers

-- Calculate average order value
SELECT
    ROUND(SUM(revenue) / COUNT(DISTINCT order_number), 2) AS average_order_value
FROM sales_analysis;
-- Result: Customers spend about $2,117.89 per order on average

-- Calculate the number of orders placed by each customer to find repeat customer rate
SELECT
    customer_key,
    COUNT(DISTINCT order_number) AS total_orders
FROM sales_analysis
GROUP BY customer_key
ORDER BY total_orders DESC;

-- Calculate the percentage of customers who placed more than one order
WITH customer_orders AS (
    SELECT
        customer_key,
        COUNT(DISTINCT order_number) AS total_orders
    FROM sales_analysis
    GROUP BY customer_key)
SELECT
    COUNT(*) AS total_customers,
    COUNT(CASE WHEN total_orders > 1 THEN 1 END) AS repeat_customers,
    ROUND(COUNT(CASE WHEN total_orders > 1 THEN 1 END) * 100.0
        / COUNT(*), 2) AS repeat_customer_rate
FROM customer_orders;
-- Result: 7,272 of 11,887 customers placed more than one order
-- Overall repeat customer rate is 61.18%