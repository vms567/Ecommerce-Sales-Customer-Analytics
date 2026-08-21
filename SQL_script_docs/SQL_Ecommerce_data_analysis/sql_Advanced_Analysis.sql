### Advanced SQL
# op 10 Product Categories by Revenue Using a CTE
use ecommerce_analytics1;

WITH category_sales AS (
    SELECT COALESCE(ct.product_category_name_english, p.product_category_name,'Unknown') AS product_category,
	SUM(oi.price) AS revenue
    FROM order_items oi
    JOIN products p
	ON oi.product_id = p.product_id
    LEFT JOIN category_translation ct
	ON p.product_category_name = ct.product_category_name
    GROUP BY COALESCE(ct.product_category_name_english, p.product_category_name,'Unknown')
) 
SELECT product_category, ROUND(revenue, 2) AS revenue
FROM category_sales
ORDER BY revenue DESC
LIMIT 10;



# Rank Product Categories
WITH category_sales AS (
    SELECT COALESCE(ct.product_category_name_english, p.product_category_name, 'Unknown') AS product_category,
	SUM(oi.price) AS revenue
    FROM order_items oi
    JOIN products p
	ON oi.product_id = p.product_id
    LEFT JOIN category_translation ct
	ON p.product_category_name = ct.product_category_name
    GROUP BY COALESCE(ct.product_category_name_english, p.product_category_name,'Unknown')
)
SELECT product_category, ROUND(revenue, 2) AS revenue,
RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM category_sales
ORDER BY revenue_rank;



# Top 3 Categories
WITH category_sales AS (
    SELECT COALESCE(ct.product_category_name_english, p.product_category_name,'Unknown') AS product_category,
	SUM(oi.price) AS revenue
    FROM order_items oi
    JOIN products p
	ON oi.product_id = p.product_id
    LEFT JOIN category_translation ct
	ON p.product_category_name = ct.product_category_name
    GROUP BY COALESCE(ct.product_category_name_english, p.product_category_name,'Unknown')
),
ranked_categories AS (
    SELECT product_category, revenue,
	RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
    FROM category_sales)
SELECT product_category, ROUND(revenue, 2) AS revenue, revenue_rank
FROM ranked_categories
WHERE revenue_rank <= 3
ORDER BY revenue_rank;



# Top 3 Products Within Each Category
WITH product_sales AS (
    SELECT p.product_id, COALESCE(ct.product_category_name_english, p.product_category_name,'Unknown') AS product_category,
    SUM(oi.price) AS revenue
    FROM order_items oi
    JOIN products p
    ON oi.product_id = p.product_id
    LEFT JOIN category_translation ct
	ON p.product_category_name = ct.product_category_name
    GROUP BY p.product_id, COALESCE(ct.product_category_name_english, p.product_category_name,'Unknown')),
ranked_products AS (
    SELECT product_id, product_category, revenue,
    ROW_NUMBER() OVER (PARTITION BY product_category ORDER BY revenue DESC) AS product_rank
    FROM product_sales)
SELECT product_category, product_id, ROUND(revenue, 2) AS revenue, product_rank
FROM ranked_products
WHERE product_rank <= 3
ORDER BY product_category, product_rank;


# Monthly Revenue Growth (let's calculate month-over-month revenue)
WITH monthly_sales AS (
    SELECT DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS month, SUM(p.payment_value) AS revenue
    FROM orders o
    JOIN payments p
	ON o.order_id = p.order_id
    GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
)
SELECT month, ROUND(revenue, 2) AS revenue, ROUND(LAG(revenue) OVER (ORDER BY month),2) AS previous_month_revenue
FROM monthly_sales
ORDER BY month;


# Month-over-Month Growth % (let's calculate the actual percentage growth)
WITH monthly_sales AS (
    SELECT DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS month, SUM(p.payment_value) AS revenue
    FROM orders o
    JOIN payments p
	ON o.order_id = p.order_id
    GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
),
monthly_comparison AS (
    SELECT month, revenue, LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue
    FROM monthly_sales)
SELECT month, ROUND(revenue, 2) AS revenue, ROUND(previous_month_revenue, 2) AS previous_month_revenue,
ROUND((revenue - previous_month_revenue)* 100.0/ NULLIF(previous_month_revenue, 0),2) AS mom_growth_percentage
FROM monthly_comparison
ORDER BY month;



# Running Total Revenue
WITH monthly_sales AS (
    SELECT DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month, SUM(p.payment_value) AS revenue
    FROM orders o
    JOIN payments p
	ON o.order_id = p.order_id
    GROUP BY DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m')
)
SELECT month, ROUND(revenue, 2) AS monthly_revenue,
ROUND(SUM(revenue) OVER (ORDER BY month),2) AS cumulative_revenue 
FROM monthly_sales
ORDER BY month;



# Revenue Contribution % (let's calculate each category's contribution to total product revenue)
WITH category_sales AS (
    SELECT COALESCE(ct.product_category_name_english, p.product_category_name, 'Unknown') AS product_category, SUM(oi.price) AS revenue
    FROM order_items oi
    JOIN products p
	ON oi.product_id = p.product_id
    LEFT JOIN category_translation ct
	ON p.product_category_name = ct.product_category_name
    GROUP BY COALESCE(ct.product_category_name_english, p.product_category_name, 'Unknown')
)
SELECT product_category, ROUND(revenue, 2) AS revenue,
ROUND(revenue * 100.0 /SUM(revenue) OVER (),2) AS revenue_percentage
FROM category_sales
ORDER BY revenue DESC;



# Top 10 Customers by Revenue Using RANK()
WITH customer_sales AS (
    SELECT c.customer_unique_id, SUM(p.payment_value) AS revenue
    FROM customers c
    JOIN orders o
	ON c.customer_id = o.customer_id
    JOIN payments p
	ON o.order_id = p.order_id
    GROUP BY c.customer_unique_id),
ranked_customers AS (
    SELECT customer_unique_id, revenue,
    RANK() OVER (ORDER BY revenue DESC) AS customer_rank
    FROM customer_sales)
SELECT customer_unique_id, ROUND(revenue, 2) AS revenue, customer_rank
FROM ranked_customers
WHERE customer_rank <= 10
ORDER BY customer_rank;



# Above-Average Sellers (identify sellers whose sales are above the overall seller average)
WITH seller_sales AS (
    SELECT seller_id, SUM(price) AS revenue
    FROM order_items
    GROUP BY seller_id),
seller_average AS (
    SELECT AVG(revenue) AS average_seller_revenue
    FROM seller_sales
)
SELECT ss.seller_id, ROUND(ss.revenue, 2) AS seller_revenue, ROUND(sa.average_seller_revenue, 2) AS average_seller_revenue
FROM seller_sales ss
CROSS JOIN seller_average sa
WHERE ss.revenue > sa.average_seller_revenue
ORDER BY ss.revenue DESC;