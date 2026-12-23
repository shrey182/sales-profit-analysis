CREATE DATABASE retail_sales_analysis;
USE retail_sales_analysis;
SELECT DATABASE();

-- 01_data_audit.sql

SELECT
 COUNT(*) AS total_rows,
 COUNT(DISTINCT order_id) AS unique_orders,
 COUNT(DISTINCT customer_id) AS unique_customers,
 COUNT(DISTINCT product_id) AS unique_products
 FROM superstore;
 
-- Check for Missing or Blank Values
SELECT 
    SUM(CASE WHEN order_id IS NULL OR TRIM(order_id) = '' THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN order_date IS NULL OR TRIM(order_date) = '' THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN customer_id IS NULL OR TRIM(customer_id) = '' THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN postal_code IS NULL OR TRIM(postal_code) = '' THEN 1 ELSE 0 END) AS missing_postal_code,
    SUM(CASE WHEN product_id IS NULL OR TRIM(product_id) = '' THEN 1 ELSE 0 END) AS missing_product_id,
    SUM(CASE WHEN sales IS NULL THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS missing_quantity,
    SUM(CASE WHEN profit IS NULL THEN 1 ELSE 0 END) AS missing_profit
FROM superstore;

-- Check for Duplicates ROWS

SELECT 
    order_id,
    order_date,
    customer_id,
    product_id,
    sales,
    quantity,
    discount,
    profit,
    COUNT(*) AS duplicate_count
FROM superstore
GROUP BY 
    order_id,
    order_date,
    customer_id,
    product_id,
    sales,
    quantity,
    discount,
    profit
HAVING COUNT(*) > 1;

-- Check Date Ranges and Number Limits

SELECT 
    MIN(order_date) AS earliest_order,
    MAX(order_date) AS latest_order,
    MIN(sales) AS min_sales,
    MAX(sales) AS max_sales,
    MIN(quantity) AS min_qty,
    MAX(quantity) AS max_qty,
    MIN(discount) AS min_discount,
    MAX(discount) AS max_discount,
    MIN(profit) AS min_profit,
    MAX(profit) AS max_profit
FROM superstore;
