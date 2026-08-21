### Delivery & Logistics Analysis
# How efficiently is the e-commerce marketplace delivering orders, and how do delivery delays affect customers?

use ecommerce_analytics1;

# Average Actual Delivery Time  (how many days orders take from purchase to delivery)
SELECT ROUND(AVG(DATEDIFF(DATE(order_delivered_customer_date), DATE(order_purchase_timestamp))), 2) AS average_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;


# Estimated vs Actual Delivery 
SELECT ROUND(AVG(DATEDIFF(
                DATE(order_delivered_customer_date),
                DATE(order_estimated_delivery_date)
                )), 2) AS average_delivery_variance
FROM orders
WHERE order_delivered_customer_date IS NOT NULL AND order_estimated_delivery_date IS NOT NULL;
 

# Late Delivery Rate (KPI)
SELECT
    COUNT(*) AS delivered_orders,
    SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1
	ELSE 0
	END) AS late_orders,
    ROUND(SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1
			 ELSE 0
             END) * 100.0 / COUNT(*),2) AS late_delivery_rate
FROM orders
WHERE order_delivered_customer_date IS NOT NULL AND order_estimated_delivery_date IS NOT NULL;



# Delivery Performance — Early vs On-Time vs Late
SELECT
    CASE WHEN order_delivered_customer_date < order_estimated_delivery_date THEN 'Early'
         WHEN order_delivered_customer_date = order_estimated_delivery_date THEN 'On Time'
         ELSE 'Late'
    END AS delivery_status, COUNT(*) AS order_count
FROM orders
WHERE order_delivered_customer_date IS NOT NULL AND order_estimated_delivery_date IS NOT NULL
GROUP BY
    CASE WHEN order_delivered_customer_date < order_estimated_delivery_date THEN 'Early'
        WHEN order_delivered_customer_date = order_estimated_delivery_date THEN 'On Time'
        ELSE 'Late'
    END
ORDER BY order_count DESC;



# Delivery Performance by Customer State (geographic delivery problems)
SELECT c.customer_state, COUNT(DISTINCT o.order_id) AS delivered_orders,
    ROUND(AVG(DATEDIFF(
                DATE(o.order_delivered_customer_date),
                DATE(o.order_purchase_timestamp)
            )), 2) AS avg_delivery_days
FROM orders o 
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC;


# Late Delivery Rate by State
SELECT c.customer_state, COUNT(*) AS delivered_orders, SUM(CASE WHEN o.order_delivered_customer_date >o.order_estimated_delivery_date THEN 1
                                                           ELSE 0
														   END) AS late_orders,
ROUND(SUM(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1
		  ELSE 0
		  END) * 100.0 / COUNT(*),2) AS late_delivery_rate
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY late_delivery_rate DESC;


# Delivery Time by Product Category
SELECT COALESCE(ct.product_category_name_english, p.product_category_name,'Unknown') AS product_category,
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    ROUND(
        AVG(
            DATEDIFF(
                DATE(o.order_delivered_customer_date),
                DATE(o.order_purchase_timestamp)
            )
        ), 2
    ) AS avg_delivery_days
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY
    COALESCE(
        ct.product_category_name_english,
        p.product_category_name,
        'Unknown'
    )
ORDER BY avg_delivery_days DESC;


# Average Delivery Time by Seller 
SELECT oi.seller_id, COUNT(DISTINCT o.order_id) AS delivered_orders,
    ROUND(AVG(DATEDIFF(
                DATE(o.order_delivered_customer_date),
                DATE(o.order_purchase_timestamp)
            )), 2) AS avg_delivery_days
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY oi.seller_id
HAVING COUNT(DISTINCT o.order_id) >= 10
ORDER BY avg_delivery_days DESC
LIMIT 10;


# Delivery Delay vs Review Score ( Do late deliveries lead to lower customer satisfaction?)
SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
	   ELSE 'On Time / Early'
       END AS delivery_status,
       COUNT(DISTINCT o.order_id) AS orders, ROUND(AVG(r.review_score), 2) AS average_review_score
FROM orders o
JOIN reviews r
ON o.order_id = r.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
         ELSE 'On Time / Early'
         END;
         


# Delivery Master Analysis
SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date, DATEDIFF(
        DATE(o.order_delivered_customer_date),
        DATE(o.order_purchase_timestamp)
    ) AS delivery_days, 
    DATEDIFF(
        DATE(o.order_delivered_customer_date),
        DATE(o.order_estimated_delivery_date)
    ) AS delivery_variance_days,

    CASE WHEN o.order_delivered_customer_date IS NULL THEN 'Not Delivered'
         WHEN o.order_delivered_customer_date < o.order_estimated_delivery_date THEN 'Early'
         WHEN o.order_delivered_customer_date = o.order_estimated_delivery_date THEN 'On Time'
         ELSE 'Late'
    END AS delivery_performance

FROM orders o;