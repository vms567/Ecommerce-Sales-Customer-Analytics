# Which products and product categories are driving sales, and which ones need attention?
# Revenue by Product Category (which categories generate the most revenue)
SELECT
    COALESCE(ct.product_category_name_english,
             p.product_category_name,
             'Unknown') AS product_category,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS items_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    COALESCE(ct.product_category_name_english,
             p.product_category_name,
             'Unknown')
ORDER BY product_revenue DESC;	



# Top 10 Products by Revenue (Which individual products generate the most revenue)
SELECT
    oi.product_id,
    COALESCE(ct.product_category_name_english,
             p.product_category_name,
             'Unknown') AS product_category,
    ROUND(SUM(oi.price), 2) AS revenue,
    COUNT(*) AS units_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    oi.product_id,
    COALESCE(ct.product_category_name_english,
             p.product_category_name,
             'Unknown')
ORDER BY revenue DESC
LIMIT 10;


# Top 10 Products by Units Sold
SELECT
    oi.product_id,
    COALESCE(ct.product_category_name_english,
             p.product_category_name,
             'Unknown') AS product_category,
    COUNT(*) AS units_sold,
    ROUND(SUM(oi.price), 2) AS revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    oi.product_id,
    COALESCE(ct.product_category_name_english,
             p.product_category_name,
             'Unknown')
ORDER BY units_sold DESC
LIMIT 10;

# Bottom 10 Categories by Revenue
SELECT
    COALESCE(ct.product_category_name_english,
             p.product_category_name,
             'Unknown') AS product_category,
    ROUND(SUM(oi.price), 2) AS revenue,
    COUNT(*) AS items_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    COALESCE(ct.product_category_name_english,
             p.product_category_name,
             'Unknown')
ORDER BY revenue ASC
LIMIT 10;


# Average Product Price by Category
SELECT
    COALESCE(ct.product_category_name_english,
             p.product_category_name,
             'Unknown') AS product_category,
    ROUND(AVG(oi.price), 2) AS average_price,
    COUNT(*) AS items_sold,
    ROUND(SUM(oi.price), 2) AS revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    COALESCE(ct.product_category_name_english,
             p.product_category_name,
             'Unknown')
ORDER BY average_price DESC;
