-- Retail Sales Analysis: business questions answered with SQL (MySQL 8.0)
USE retail_analysis;

-- Q1. Overall performance: total orders, revenue, profit and average order value
SELECT
    COUNT(*) AS total_orders,
    ROUND(SUM(revenue), 0) AS total_revenue,
    ROUND(SUM(profit), 0) AS total_profit,
    ROUND(AVG(revenue), 0) AS avg_order_value
FROM retail_sales;

-- Q2. Which category earns the most revenue?
SELECT
    category,
    COUNT(*) AS orders,
    ROUND(SUM(revenue), 0) AS revenue,
    ROUND(SUM(profit), 0) AS profit
FROM retail_sales
GROUP BY category
ORDER BY revenue DESC;

-- Q3. Top 5 products by revenue
SELECT
    product_name,
    category,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue), 0) AS revenue
FROM retail_sales
GROUP BY product_name, category
ORDER BY revenue DESC
LIMIT 5;

-- Q4. Region-wise performance
SELECT
    region,
    COUNT(*) AS orders,
    ROUND(SUM(revenue), 0) AS revenue,
    ROUND(AVG(revenue), 0) AS avg_order_value
FROM retail_sales
GROUP BY region
ORDER BY revenue DESC;

-- Q5. Monthly revenue trend with month-on-month growth (CTE + LAG window function)
WITH monthly AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(revenue) AS revenue
    FROM retail_sales
    GROUP BY month
)
SELECT
    month,
    ROUND(revenue, 0) AS revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month) * 100, 1
    ) AS mom_growth_percent
FROM monthly
ORDER BY month;

-- Q6. Best-selling product in each category (RANK window function)
WITH product_sales AS (
    SELECT
        category,
        product_name,
        SUM(revenue) AS revenue,
        RANK() OVER (PARTITION BY category ORDER BY SUM(revenue) DESC) AS rnk
    FROM retail_sales
    GROUP BY category, product_name
)
SELECT category, product_name, ROUND(revenue, 0) AS revenue
FROM product_sales
WHERE rnk = 1
ORDER BY revenue DESC;

-- Q7. Does giving a higher discount increase quantity sold?
SELECT
    discount_percent,
    COUNT(*) AS orders,
    ROUND(AVG(quantity), 2) AS avg_quantity,
    ROUND(AVG(revenue), 0) AS avg_revenue,
    ROUND(AVG(profit), 0) AS avg_profit
FROM retail_sales
GROUP BY discount_percent
ORDER BY discount_percent;

-- Q8. Top 10 customers by total spending
SELECT
    customer_id,
    COUNT(*) AS orders,
    ROUND(SUM(revenue), 0) AS total_spent
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;

-- Q9. Repeat customers: how many customers ordered more than once?
SELECT
    COUNT(*) AS repeat_customers
FROM (
    SELECT customer_id
    FROM retail_sales
    GROUP BY customer_id
    HAVING COUNT(*) > 1
) AS repeat_buyers;

-- Q10. City-wise revenue (top 10 cities)
SELECT
    city,
    region,
    COUNT(*) AS orders,
    ROUND(SUM(revenue), 0) AS revenue
FROM retail_sales
GROUP BY city, region
ORDER BY revenue DESC
LIMIT 10;
