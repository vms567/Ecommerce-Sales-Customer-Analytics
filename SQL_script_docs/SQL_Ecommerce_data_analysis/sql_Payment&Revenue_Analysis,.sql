# Payment & Revenue Analysis,
# understand how customers pay, how much they pay, and whether payment behavior differs across the business.
 
use ecommerce_analytics1;
 
# Payment Method Distribution
SELECT payment_type, COUNT(*) AS payment_transactions, ROUND(SUM(payment_value), 2) AS total_payment_value
FROM payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;


# Payment Method by Number of Orders (Which payment method is used across the largest number of order)
SELECT payment_type, COUNT(DISTINCT order_id) AS total_orders, ROUND(SUM(payment_value), 2) AS total_value
FROM payments
GROUP BY payment_type
ORDER BY total_orders DESC;

# Average Payment Value by Payment Type
SELECT payment_type, ROUND(AVG(payment_value), 2) AS average_payment_value, COUNT(*) AS transactions
FROM payments
GROUP BY payment_type
ORDER BY average_payment_value DESC;

### Credit Card Installment Analysis (How many installments do customers typically choose?)
SELECT
    payment_installments,
    COUNT(*) AS transactions,
    ROUND(SUM(payment_value), 2) AS total_value
FROM payments
WHERE payment_type = 'credit_card'
GROUP BY payment_installments
ORDER BY payment_installments;


# Most Popular Installment Option (Top 5 installment choices)
SELECT payment_installments, COUNT(*) AS transactions
FROM payments
WHERE payment_type = 'credit_card'
GROUP BY payment_installments
ORDER BY transactions DESC
LIMIT 5;


# Revenue by Payment Method — Percentage Contribution
SELECT payment_type, ROUND(SUM(payment_value), 2) AS revenue, 
ROUND(SUM(payment_value) * 100 /(SELECT SUM(payment_value) FROM payments), 2) AS revenue_percentage
FROM payments
GROUP BY payment_type
ORDER BY revenue DESC;


# Monthly Payment Revenue
SELECT YEAR(o.order_purchase_timestamp) AS order_year, MONTH(o.order_purchase_timestamp) AS order_month,
ROUND(SUM(p.payment_value), 2) AS revenue
FROM payments p
JOIN orders o
ON p.order_id = o.order_id
GROUP BY YEAR(o.order_purchase_timestamp), MONTH(o.order_purchase_timestamp)
ORDER BY order_year, order_month;


# High-Value Orders
SELECT p.order_id, ROUND(SUM(p.payment_value), 2) AS order_value
FROM payments p
GROUP BY p.order_id
ORDER BY order_value DESC
LIMIT 10;

# Payment Value Distribution (Let's understand the overall transaction distribution)
SELECT
    MIN(payment_value) AS minimum_payment,
    ROUND(AVG(payment_value), 2) AS average_payment,
    MAX(payment_value) AS maximum_payment,
    ROUND(SUM(payment_value), 2) AS total_payment
FROM payments;


# Payment Master Summary
SELECT
    payment_type,
    COUNT(*) AS transactions,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(payment_value), 2) AS total_revenue,
    ROUND(AVG(payment_value), 2) AS average_payment,
    MAX(payment_installments) AS max_installments
FROM payments
GROUP BY payment_type
ORDER BY total_revenue DESC;


