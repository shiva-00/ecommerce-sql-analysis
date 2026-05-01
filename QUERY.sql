USE olist_ecommerce;
SELECT 
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp
FROM orders
LIMIT 10;

Select order_status,
    count(*) AS Total_Orders
From orders
GROUP BY order_status
ORDER BY Total_Orders DESC;

Select 
    ROUND(SUM(payment_value), 2) AS Total_Revenue,
    Count(Distinct order_id) AS Total_Orders,
    Round(AVG(payment_value), 2) AS Average_Revenue
FROM order_payments
Where payment_value >0;

-- Query 4: Revenue by Payment Type
SELECT 
    payment_type,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_revenue,
    ROUND(AVG(payment_value), 2) AS avg_payment
FROM order_payments
WHERE payment_value > 0
GROUP BY payment_type
ORDER BY total_revenue DESC;

-- Query 5: Top 10 Categories by Revenue
-- Query 5: Top 10 Categories by Revenue (Optimized)
-- Query 5: Top 10 Categories by Revenue
SELECT 
    t.product_category_name_english AS category,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS total_revenue,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN product_category_translation t ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;

-- Query 6: Monthly Revenue Trend
SELECT 
    DATE_FORMAT(orders.order_purchase_timestamp, '%Y-%m') AS month,
    COUNT(DISTINCT orders.order_id) AS total_orders,
    ROUND(SUM(order_payments.payment_value), 2) AS monthly_revenue
FROM orders
JOIN order_payments 
    ON orders.order_id = order_payments.order_id
WHERE orders.order_status = 'delivered'
AND order_payments.payment_value > 0
GROUP BY month
ORDER BY month;

-- Query 7: Top 10 States by Orders and Revenue
SELECT 
    customers.customer_state AS state,
    COUNT(DISTINCT orders.order_id) AS total_orders,
    ROUND(SUM(order_payments.payment_value), 2) AS total_revenue
FROM orders
JOIN customers 
    ON orders.customer_id = customers.customer_id
JOIN order_payments 
    ON orders.order_id = order_payments.order_id
WHERE order_payments.payment_value > 0
GROUP BY state
ORDER BY total_orders DESC
LIMIT 10;

-- Query 8: Average Review Score by Category
-- Query 8: Average Review Score Overall and by Score
SELECT 
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;

-- Query 10: Running Total Revenue by Month (Window Function)
-- Query 10: Running Total Revenue by Month (Window Function)
SELECT 
    DATE_FORMAT(orders.order_purchase_timestamp, '%Y-%m') AS month,
    COUNT(DISTINCT orders.order_id) AS monthly_orders,
    ROUND(SUM(order_payments.payment_value), 2) AS monthly_revenue,
    ROUND(SUM(SUM(order_payments.payment_value)) OVER (
        ORDER BY DATE_FORMAT(orders.order_purchase_timestamp, '%Y-%m')
    ), 2) AS running_total
FROM orders
JOIN order_payments ON orders.order_id = order_payments.order_id
WHERE orders.order_status = 'delivered'
AND order_payments.payment_value > 0
GROUP BY month
ORDER BY month;