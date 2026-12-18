-- Retail Sales Analysis | SQLite
-- Import data/retail_sales.csv as a table named retail_sales.
-- In SQLite, dates are stored as ISO text (YYYY-MM-DD).

-- 1. Inspect the dataset
SELECT * FROM retail_sales LIMIT 10;

-- 2. Check row count and date range
SELECT COUNT(*) AS total_rows,
       MIN(order_date) AS first_order,
       MAX(order_date) AS last_order
FROM retail_sales;

-- 3. Check missing values in important columns
SELECT
  SUM(CASE WHEN order_id IS NULL OR TRIM(order_id) = '' THEN 1 ELSE 0 END) AS missing_order_id,
  SUM(CASE WHEN customer_id IS NULL OR TRIM(customer_id) = '' THEN 1 ELSE 0 END) AS missing_customer_id,
  SUM(CASE WHEN product_name IS NULL OR TRIM(product_name) = '' THEN 1 ELSE 0 END) AS missing_product
FROM retail_sales;

-- 4. Revenue and profit by product category
SELECT category,
       SUM(quantity * unit_price) AS revenue,
       SUM(quantity * (unit_price - unit_cost)) AS profit
FROM retail_sales
GROUP BY category
ORDER BY revenue DESC;

-- 5. Monthly revenue trend
SELECT strftime('%Y-%m', order_date) AS month,
       SUM(quantity * unit_price) AS revenue
FROM retail_sales
GROUP BY month
ORDER BY month;

-- 6. Top 5 products by revenue
SELECT product_name,
       SUM(quantity) AS units_sold,
       SUM(quantity * unit_price) AS revenue
FROM retail_sales
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 5;

-- 7. Best-performing cities
SELECT city,
       COUNT(DISTINCT order_id) AS orders,
       SUM(quantity * unit_price) AS revenue
FROM retail_sales
GROUP BY city
ORDER BY revenue DESC;

-- 8. Payment method preference
SELECT payment_method,
       COUNT(*) AS order_lines,
       SUM(quantity * unit_price) AS revenue
FROM retail_sales
GROUP BY payment_method
ORDER BY order_lines DESC;

-- 9. Average order value (one row per order in this dataset)
SELECT ROUND(AVG(order_revenue), 2) AS average_order_value
FROM (
  SELECT order_id, SUM(quantity * unit_price) AS order_revenue
  FROM retail_sales
  GROUP BY order_id
);

-- 10. Highest profit products
SELECT product_name,
       SUM(quantity * (unit_price - unit_cost)) AS total_profit
FROM retail_sales
GROUP BY product_name
ORDER BY total_profit DESC;
