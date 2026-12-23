USE retail_sales_analysis;

DROP TABLE IF EXISTS superstore_clean;

CREATE TABLE superstore_clean AS
WITH ranked_orders AS (
    SELECT 
        row_id,
        TRIM(order_id) AS order_id,
        STR_TO_DATE(order_date, '%Y-%m-%d') AS order_date,
        STR_TO_DATE(ship_date, '%Y-%m-%d') AS ship_date,
        TRIM(ship_mode) AS ship_mode,
        TRIM(customer_id) AS customer_id,
        TRIM(customer_name) AS customer_name,
        TRIM(segment) AS segment,
        TRIM(country) AS country,
        TRIM(city) AS city,
        TRIM(state) AS state,
        TRIM(postal_code) AS postal_code,
        TRIM(region) AS region,
        TRIM(product_id) AS product_id,
        TRIM(category) AS category,
        TRIM(sub_category) AS sub_category,
        TRIM(product_name) AS product_name,
        sales,
        quantity,
        discount,
        profit,
        ROW_NUMBER() OVER (
            PARTITION BY order_id, order_date, customer_id, product_id, sales, quantity, discount, profit
            ORDER BY row_id
        ) AS row_num
    FROM superstore
)
SELECT 
    row_id,
    order_id,
    order_date,
    ship_date,
    ship_mode,
    customer_id,
    customer_name,
    segment,
    country,
    city,
    state,
    postal_code,
    region,
    product_id,
    category,
    sub_category,
    product_name,
    sales,
    quantity,
    discount,
    profit
FROM ranked_orders
WHERE row_num = 1;

SELECT 
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM superstore_clean;

SELECT 
category,
ROUND(SUM(sales), 2) AS total_sales,
ROUND(SUM(profit), 2) AS total_profit,
ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM superstore_clean
GROUP BY category
ORDER BY total_sales DESC;

SELECT 
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM superstore_clean
GROUP BY category, sub_category
ORDER BY total_profit ASC;

SELECT 
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct,
    ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM superstore_clean
GROUP BY region
ORDER BY total_profit DESC;

SELECT 
    segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM superstore_clean
GROUP BY segment
ORDER BY total_sales DESC;

SELECT 
    MONTH(order_date) AS month_num,
    MONTHNAME(order_date) AS month_name,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_clean
GROUP BY month_num, month_name
ORDER BY month_num ASC;

SELECT 
    CASE 
        WHEN discount = 0 THEN '1. No Discount (0%)'
        WHEN discount <= 0.20 THEN '2. Low (1% - 20%)'
        WHEN discount <= 0.40 THEN '3. Medium (21% - 40%)'
        ELSE '4. High (Over 40%)'
    END AS discount_tier,
    COUNT(*) AS total_items,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM superstore_clean
GROUP BY discount_tier
ORDER BY discount_tier ASC;

SELECT 
    YEAR(order_date) AS order_year,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM superstore_clean
GROUP BY order_year
ORDER BY order_year ASC;