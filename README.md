# SQL Retail Sales Analysis

A SQL project analysing 600 retail orders (Jan–Jun 2026) to answer common business questions about revenue, categories, regions, customers and discounts.

**Tools:** MySQL 8.0 · SQL (aggregations, GROUP BY, CTEs, window functions)

## Dataset

`data/retail_sales.csv` — 600 orders with order date, customer, category, product, region, city, quantity, unit price, discount, revenue and profit. This is a practice dataset created for learning and portfolio purposes.

## How to run

1. Run `sql/schema.sql` in MySQL Workbench to create the database and table.
2. Import `data/retail_sales.csv` into the `retail_sales` table (Table Data Import Wizard).
3. Run the queries in `sql/analysis_queries.sql` one by one.

## Questions answered

1. Overall orders, revenue, profit and average order value
2. Revenue and profit by category
3. Top 5 products by revenue
4. Region-wise performance
5. Monthly revenue trend with month-on-month growth (CTE + `LAG()`)
6. Best-selling product in each category (`RANK()`)
7. Effect of discount on quantity, revenue and profit
8. Top 10 customers by spending
9. Number of repeat customers
10. Top 10 cities by revenue

## Key findings

- Total revenue was **₹10,61,697** from 600 orders, with profit of **₹3,63,163** and an average order value of **₹1,769**.
- **Electronics** was the top category by revenue (₹2,86,272), followed by Home & Kitchen and Sports. Beauty contributed the least.
- The **North** region generated the highest revenue (₹3,54,184), about one-third of total sales.
- The single best-selling product was the **Mixer Grinder** (₹1,33,946), ahead of Smart Watch and Cricket Bat.
- Monthly revenue dipped in February, then recovered and peaked in **June (₹2,23,627)**, the strongest month in the period.

## Author

**Tushar Saini** — Data Analyst / MIS Executive, Jaipur
📧 ts8004161@gmail.com
