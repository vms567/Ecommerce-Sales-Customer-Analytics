### Customer Satisfaction Analysis
# How satisfied are customers, and what factors are associated with low ratings?

use ecommerce_analytics1;
# Overall Average Review Score (KPI)
SELECT
    ROUND(AVG(review_score), 2) AS average_review_score
FROM reviews;


# Review Score Distribution
SELECT
    review_score,
    COUNT(*) AS review_count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM reviews),
        2
    ) AS percentage
FROM reviews
GROUP BY review_score
ORDER BY review_score;


# Positive vs Negative Reviews
SELECT
    CASE
        WHEN review_score >= 4 THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        ELSE 'Negative'
    END AS review_category,
    COUNT(*) AS review_count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM reviews),
        2
    ) AS percentage
FROM reviews
GROUP BY
    CASE
        WHEN review_score >= 4 THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        ELSE 'Negative'
    END
ORDER BY review_count DESC;



# Reviews by Product Category
SELECT COALESCE(ct.product_category_name_english, p.product_category_name,'Unknown') AS product_category,
    COUNT(DISTINCT r.review_id) AS review_count, ROUND(AVG(r.review_score), 2) AS average_rating
FROM reviews r
JOIN order_items oi
ON r.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
ON p.product_category_name = ct.product_category_name
GROUP BY COALESCE(ct.product_category_name_english, p.product_category_name, 'Unknown')
ORDER BY average_rating DESC;



# Lowest-Rated Product Categories
SELECT COALESCE(ct.product_category_name_english, p.product_category_name, 'Unknown') AS product_category,
    COUNT(DISTINCT r.review_id) AS review_count, ROUND(AVG(r.review_score), 2) AS average_rating
FROM reviews r
JOIN order_items oi
ON r.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
ON p.product_category_name = ct.product_category_name
GROUP BY COALESCE(ct.product_category_name_english, p.product_category_name, 'Unknown')
HAVING COUNT(DISTINCT r.review_id) >= 20
ORDER BY average_rating ASC
LIMIT 10;



# Review Score by Customer State
SELECT c.customer_state, COUNT(DISTINCT r.review_id) AS reviews, ROUND(AVG(r.review_score), 2) AS average_rating
FROM reviews r
JOIN orders o
ON r.order_id = o.order_id
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY average_rating ASC;



# Seller Rating (10 lowest-rated sellers among sellers with at least 20 reviews)
SELECT oi.seller_id, COUNT(DISTINCT r.review_id) AS reviews, ROUND(AVG(r.review_score), 2) AS average_rating
FROM reviews r
JOIN order_items oi
ON r.order_id = oi.order_id
GROUP BY oi.seller_id
HAVING COUNT(DISTINCT r.review_id) >= 20
ORDER BY average_rating ASC
LIMIT 10;


# Top-Rated Sellers
SELECT oi.seller_id, COUNT(DISTINCT r.review_id) AS reviews, ROUND(AVG(r.review_score), 2) AS average_rating
FROM reviews r
JOIN order_items oi
ON r.order_id = oi.order_id
GROUP BY oi.seller_id
HAVING COUNT(DISTINCT r.review_id) >= 20
ORDER BY average_rating DESC
LIMIT 10;




# Delivery Performance vs Review Score
SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
            WHEN o.order_delivered_customer_date <= o.order_estimated_delivery_date THEN 'On Time / Early'
            ELSE 'Not Delivered'
      END AS delivery_status,
     COUNT(DISTINCT r.review_id) AS reviews, ROUND(AVG(r.review_score), 2) AS average_rating
FROM orders o
JOIN reviews r
ON o.order_id = r.order_id
GROUP BY
    CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
         WHEN o.order_delivered_customer_date <= o.order_estimated_delivery_date THEN 'On Time / Early'
         ELSE 'Not Delivered'
    END;
    
    
    
    

# Review Comments Availability ( check how many reviews actually contain written comments)

SELECT CASE WHEN review_comment_message IS NULL OR TRIM(review_comment_message) = '' THEN 'No Comment'
	   ELSE 'Has Comment'
       END AS comment_status, COUNT(*) AS review_count
FROM reviews
GROUP BY CASE WHEN review_comment_message IS NULL OR TRIM(review_comment_message) = '' THEN 'No Comment'
         ELSE 'Has Comment'
    END; 

