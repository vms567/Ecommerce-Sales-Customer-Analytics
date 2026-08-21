# Seller Performance Analysis
use ecommerce_analytics1;

# Total Number of Sellers (KPI)
SELECT COUNT(DISTINCT seller_id) AS total_sellers
FROM  sellers;

# Sellers by State 
SELECT seller_state, COUNT(DISTINCT seller_id) AS total_sellers
FROM sellers
GROUP BY seller_state
ORDER BY total_sellers DESC;


# Sellers by City (Top 10 seller cities)
SELECT seller_city, seller_state, COUNT(DISTINCT seller_id) AS total_sellers
FROM sellers
GROUP BY seller_city, seller_state
ORDER BY total_sellers DESC
LIMIT 10;


# Top 10 Sellers by Sales
SELECT oi.seller_id, ROUND(SUM(oi.price), 2) AS total_sales
FROM order_items oi
GROUP BY oi.seller_id
ORDER BY total_sales DESC
LIMIT 10;


# Top 10 Sellers by Number of Orders
SELECT oi.seller_id, COUNT(DISTINCT oi.order_id) AS total_orders
FROM order_items oi
GROUP BY oi.seller_id
ORDER BY total_orders DESC
LIMIT 10;


# Seller Sales + Orders
SELECT oi.seller_id, COUNT(DISTINCT oi.order_id) AS total_orders, ROUND(SUM(oi.price), 2) AS total_sales
FROM order_items oi
GROUP BY oi.seller_id
ORDER BY total_sales DESC
LIMIT 10;


# Seller Average Order Value (average sales generated per order for each seller)
SELECT oi.seller_id, COUNT(DISTINCT oi.order_id) AS total_orders, ROUND(SUM(oi.price), 2) AS total_sales, 
ROUND(SUM(oi.price) / COUNT(DISTINCT oi.order_id), 2) AS average_order_value
FROM order_items oi
GROUP BY oi.seller_id
ORDER BY average_order_value DESC
LIMIT 10;


# Seller Freight Revenue( To understand sellers associated with higher shipping costs)
SELECT oi.seller_id, ROUND(SUM(oi.freight_value), 2) AS total_freight
FROM order_items oi
GROUP BY oi.seller_id
ORDER BY total_freight DESC
LIMIT 10;


# Seller Performance by State (gives idea on state-level seller performance view)
SELECT
    s.seller_state,
    COUNT(DISTINCT s.seller_id) AS total_sellers,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_sales
FROM sellers s
JOIN order_items oi
ON s.seller_id = oi.seller_id
GROUP BY s.seller_state
ORDER BY total_sales DESC;


###  Seller Master Performance Table

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(oi.order_item_id) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_sales,
    ROUND(SUM(oi.freight_value), 2) AS total_freight,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT oi.order_id),
        2
    ) AS average_order_value
FROM sellers s
LEFT JOIN order_items oi
ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY total_sales DESC;
