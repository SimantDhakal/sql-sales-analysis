-- SQL Sales Analysis — practice queries
-- Portfolio project by Simant Dhakal (December 2026). Synthetic data only.
-- Tables:
--   orders(order_id, order_date, city, customer_segment, product_id, quantity, unit_price)
--   products(product_id, product_name, category)
-- Revenue for an order line is quantity * unit_price.

-- 1. Total revenue and number of orders (headline KPIs)
SELECT
    COUNT(DISTINCT order_id) AS order_count,
    SUM(quantity * unit_price) AS total_revenue
FROM orders;

-- 2. Revenue by month
SELECT
    DATE_TRUNC('month', order_date) AS order_month,
    SUM(quantity * unit_price) AS revenue,
    COUNT(DISTINCT order_id) AS orders
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY order_month;

-- 3. Revenue by city (highest first)
SELECT
    city,
    SUM(quantity * unit_price) AS revenue,
    COUNT(DISTINCT order_id) AS orders
FROM orders
GROUP BY city
ORDER BY revenue DESC;

-- 4. Top products by quantity sold (JOIN to products for the product name)
SELECT
    p.product_name,
    p.category,
    SUM(o.quantity) AS units_sold,
    SUM(o.quantity * o.unit_price) AS revenue
FROM orders o
JOIN products p ON p.product_id = o.product_id
GROUP BY p.product_name, p.category
ORDER BY units_sold DESC
LIMIT 10;

-- 5. Top products by revenue (JOIN)
SELECT
    p.product_name,
    SUM(o.quantity * o.unit_price) AS revenue
FROM orders o
JOIN products p ON p.product_id = o.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10;

-- 6. Average order value by customer segment
-- (revenue per order, averaged within each segment)
SELECT
    customer_segment,
    COUNT(DISTINCT order_id) AS orders,
    SUM(quantity * unit_price) / COUNT(DISTINCT order_id) AS average_order_value
FROM orders
GROUP BY customer_segment
ORDER BY average_order_value DESC;

-- 7. Revenue by product category and city (SUMIFS-style aggregation with WHERE)
SELECT
    o.city,
    p.category,
    SUM(o.quantity * o.unit_price) AS revenue
FROM orders o
JOIN products p ON p.product_id = o.product_id
WHERE o.quantity > 0 AND o.unit_price > 0
GROUP BY o.city, p.category
ORDER BY o.city, revenue DESC;

-- 8. Data-cleaning check: orders with missing or invalid values
SELECT *
FROM orders
WHERE order_id IS NULL
   OR order_date IS NULL
   OR city IS NULL OR TRIM(city) = ''
   OR customer_segment IS NULL
   OR product_id IS NULL
   OR quantity IS NULL OR quantity <= 0
   OR unit_price IS NULL OR unit_price < 0;

-- 9. Data-cleaning check: duplicate order_id values
SELECT
    order_id,
    COUNT(*) AS row_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY row_count DESC;

-- 10. Order-size classification with CASE
SELECT
    order_id,
    city,
    quantity * unit_price AS order_value,
    CASE
        WHEN quantity * unit_price >= 500 THEN 'Large'
        WHEN quantity * unit_price >= 100 THEN 'Medium'
        ELSE 'Small'
    END AS order_size
FROM orders
ORDER BY order_value DESC;
