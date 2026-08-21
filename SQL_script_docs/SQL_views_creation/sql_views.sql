use ecommerce_analytics1;
SELECT DATABASE();

# Creating the Main Order Analytics View 
CREATE OR REPLACE VIEW vw_order_analysis AS
SELECT o.order_id, o.customer_id, o.order_status, o.order_purchase_timestamp, o.order_approved_at, o.order_delivered_carrier_date,
o.order_delivered_customer_date, o.order_estimated_delivery_date, 
DATEDIFF(DATE(o.order_delivered_customer_date), DATE(o.order_purchase_timestamp)) AS delivery_days,
DATEDIFF(DATE(o.order_delivered_customer_date), DATE(o.order_estimated_delivery_date)) AS delivery_variance_days,
CASE WHEN o.order_delivered_customer_date IS NULL THEN 'Not Delivered'
     WHEN o.order_delivered_customer_date < o.order_estimated_delivery_date THEN 'Early'
     WHEN o.order_delivered_customer_date = o.order_estimated_delivery_date THEN 'On Time'
     ELSE 'Late'
	 END AS delivery_performance
FROM orders o;





SELECT *
FROM vw_order_analysis
where delivery_performance= "ON TIME";

# Creating Product Sales View
CREATE OR REPLACE VIEW vw_product_sales AS
SELECT oi.order_id, oi.order_item_id, oi.product_id, oi.seller_id, oi.shipping_limit_date, oi.price, oi.freight_value, p.product_category_name,
COALESCE(ct.product_category_name_english, p.product_category_name, 'Unknown') AS product_category_english
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
ON p.product_category_name =ct.product_category_name;

SELECT *
FROM vw_product_sales
LIMIT 10;


# Creating Payment Analysis View
CREATE OR REPLACE VIEW vw_payment_analysis AS
SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
FROM payments;       


SELECT *
FROM vw_payment_analysis
LIMIT 10;    

# Creating Customer Analysis View
CREATE OR REPLACE VIEW vw_customer_analysis AS
SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
FROM customers;

SELECT *
FROM vw_customer_analysis
LIMIT 10;


# Creating Seller Analysis View
CREATE OR REPLACE VIEW vw_seller_analysis AS
SELECT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
FROM sellers;

SELECT *
FROM vw_seller_analysis
LIMIT 10;


# Creating Review Analysis View
CREATE OR REPLACE VIEW vw_review_analysis AS
SELECT
    review_pk,
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
FROM reviews;


SELECT *
FROM vw_review_analysis
LIMIT 10;


# Creating a Revenue Summary View
CREATE OR REPLACE VIEW vw_order_revenue AS
SELECT o.order_id, o.customer_id, o.order_status, o.order_purchase_timestamp, ROUND(SUM(p.payment_value), 2) AS order_revenue
FROM orders o
JOIN payments p
ON o.order_id = p.order_id
GROUP BY
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp;
    
    
SELECT *
FROM vw_order_revenue
LIMIT 10;

# Check All Views
SHOW FULL TABLES
WHERE Table_type = 'VIEW';	


SELECT USER();
SELECT CURRENT_USER();


select * from 
vw_order_analysis;
where delivery_performance= "LATE";


SELECT
    delivery_days,
    delivery_variance_days,
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
GROUP BY
    delivery_days,
    delivery_variance_days,
    delivery_performance
ORDER BY
    delivery_days,
    delivery_variance_days;


SHOW CREATE VIEW vw_order_analysis;


SELECT 
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
GROUP BY delivery_performance;

SELECT 
    delivery_variance_days,
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
WHERE delivery_variance_days = 0
GROUP BY delivery_variance_days, delivery_performance;


SELECT 
    delivery_days,
    delivery_variance_days,
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
WHERE delivery_days IS NULL
GROUP BY 
    delivery_days,
    delivery_variance_days,
    delivery_performance;





CREATE OR REPLACE VIEW vw_order_analysis AS
SELECT 
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    DATEDIFF(
        DATE(o.order_delivered_customer_date),
        DATE(o.order_purchase_timestamp)
    ) AS delivery_days,

    DATEDIFF(
        DATE(o.order_delivered_customer_date),
        DATE(o.order_estimated_delivery_date)
    ) AS delivery_variance_days,

   CASE 
    WHEN o.order_delivered_customer_date IS NULL 
         OR o.order_delivered_customer_date = '0000-00-00 00:00:00'
        THEN 'Not Delivered'

    WHEN o.order_delivered_customer_date < o.order_estimated_delivery_date 
        THEN 'Early'

    WHEN o.order_delivered_customer_date = o.order_estimated_delivery_date 
        THEN 'On Time'

    ELSE 'Late'
END AS delivery_performance

FROM orders o;



SELECT 
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
GROUP BY delivery_performance;


SELECT 
    delivery_variance_days,
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
WHERE delivery_variance_days = 0
GROUP BY delivery_variance_days, delivery_performance;



SELECT 
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
WHERE order_delivered_customer_date IS NULL;


SELECT 
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
WHERE order_delivered_customer_date IS NULL
GROUP BY delivery_performance;


	select * from 
	vw_order_analysis;
    
    
    
    
    CREATE OR REPLACE VIEW vw_order_analysis AS
SELECT 
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    CASE 
        WHEN o.order_delivered_customer_date IS NULL
             OR o.order_delivered_customer_date = '0000-00-00 00:00:00'
        THEN NULL
        ELSE DATEDIFF(
            DATE(o.order_delivered_customer_date),
            DATE(o.order_purchase_timestamp)
        )
    END AS delivery_days,

    CASE 
        WHEN o.order_delivered_customer_date IS NULL
             OR o.order_delivered_customer_date = '0000-00-00 00:00:00'
        THEN NULL
        ELSE DATEDIFF(
            DATE(o.order_delivered_customer_date),
            DATE(o.order_estimated_delivery_date)
        )
    END AS delivery_variance_days,

    CASE 
        WHEN o.order_delivered_customer_date IS NULL
             OR o.order_delivered_customer_date = '0000-00-00 00:00:00'
        THEN 'Not Delivered'

        WHEN o.order_delivered_customer_date < o.order_estimated_delivery_date
        THEN 'Early'

        WHEN o.order_delivered_customer_date = o.order_estimated_delivery_date
        THEN 'On Time'

        ELSE 'Late'
    END AS delivery_performance

FROM orders o;




SELECT 
    delivery_days,
    delivery_variance_days,
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
WHERE delivery_performance = 'Not Delivered'
GROUP BY 
    delivery_days,
    delivery_variance_days,
    delivery_performance;
    
    
    
    SELECT 
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
GROUP BY delivery_performance;

SELECT 
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
GROUP BY delivery_performance;


SELECT 
    COUNT(*) AS on_time_orders
FROM vw_order_analysis
WHERE delivery_performance = 'On Time';


select * from vw_order_analysis;



CREATE OR REPLACE VIEW vw_order_analysis AS
SELECT 
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    -- Delivery days: Purchase date to actual delivery date
    CASE 
        WHEN o.order_delivered_customer_date IS NULL
             OR o.order_delivered_customer_date = '0000-00-00 00:00:00'
        THEN NULL
        ELSE DATEDIFF(
            DATE(o.order_delivered_customer_date),
            DATE(o.order_purchase_timestamp)
        )
    END AS delivery_days,

    -- Delivery variance: Actual delivery date vs estimated delivery date
    CASE 
        WHEN o.order_delivered_customer_date IS NULL
             OR o.order_delivered_customer_date = '0000-00-00 00:00:00'
        THEN NULL
        ELSE DATEDIFF(
            DATE(o.order_delivered_customer_date),
            DATE(o.order_estimated_delivery_date)
        )
    END AS delivery_variance_days,

    -- Delivery performance
    CASE
        WHEN o.order_delivered_customer_date IS NULL
             OR o.order_delivered_customer_date = '0000-00-00 00:00:00'
        THEN 'Not Delivered'

        WHEN DATEDIFF(
            DATE(o.order_delivered_customer_date),
            DATE(o.order_estimated_delivery_date)
        ) < 0
        THEN 'Early'

        WHEN DATEDIFF(
            DATE(o.order_delivered_customer_date),
            DATE(o.order_estimated_delivery_date)
        ) = 0
        THEN 'On Time'

        ELSE 'Late'
    END AS delivery_performance

FROM orders o;



SELECT 
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
GROUP BY delivery_performance;


SELECT 
    delivery_variance_days,
    delivery_performance,
    COUNT(*) AS order_count
FROM vw_order_analysis
WHERE delivery_variance_days = 0
GROUP BY delivery_variance_days, delivery_performance;


