# How is the e-commerce business performing overall?--------
# Total Revenue
SELECT 
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM payments;

# Total Orders (placed by customers)
SELECT 
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;


# Total Customers
SELECT 
    COUNT(DISTINCT customer_id) AS total_customers
FROM customers;

# Total Products Sold(we will get count of number of individual items purchased)
SELECT 
    COUNT(*) AS total_items_sold
FROM order_items;

# Average Order Value (AOV) -KPI
SELECT 
    ROUND(
        SUM(p.payment_value) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM payments p
JOIN orders o
    ON p.order_id = o.order_id;
    
# Revenue by Year (tells which years generated the most revenue
SELECT
    YEAR(o.order_purchase_timestamp) AS order_year,
    ROUND(SUM(p.payment_value), 2) AS revenue
FROM orders o
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY YEAR(o.order_purchase_timestamp)
ORDER BY order_year;

# Monthly Revenue Trend
SELECT
    YEAR(o.order_purchase_timestamp) AS order_year,
    MONTH(o.order_purchase_timestamp) AS order_month,
    ROUND(SUM(p.payment_value), 2) AS revenue
FROM orders o
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY
    order_year,
    order_month;
    
# Orders by Month 
SELECT
    YEAR(order_purchase_timestamp) AS order_year,
    MONTH(order_purchase_timestamp) AS order_month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp)
ORDER BY
    order_year,
    order_month;
    
# Revenue by Order Status (help us understand how much business is associated with different delivery status)
SELECT
    o.order_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(p.payment_value), 2) AS revenue
FROM orders o
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY o.order_status
ORDER BY revenue DESC;
