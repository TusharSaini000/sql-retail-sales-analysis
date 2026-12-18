-- Retail Sales Analysis: table structure
-- Database: MySQL 8.0
-- Import data/retail_sales.csv into this table (Table Data Import Wizard in MySQL Workbench).

CREATE DATABASE IF NOT EXISTS retail_analysis;
USE retail_analysis;

CREATE TABLE IF NOT EXISTS retail_sales (
    order_id         INT PRIMARY KEY,
    order_date       DATE,
    customer_id      VARCHAR(20),
    category         VARCHAR(50),
    product_name     VARCHAR(100),
    region           VARCHAR(20),
    city             VARCHAR(50),
    quantity         INT,
    unit_price       DECIMAL(10,2),
    discount_percent INT,
    revenue          DECIMAL(12,2),
    profit           DECIMAL(12,2)
);
