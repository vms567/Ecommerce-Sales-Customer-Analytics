# creating the payments table--------
use ecommerce_analytics1;

CREATE TABLE payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(30),
    payment_installments INT,
    payment_value DECIMAL(10,2),
    PRIMARY KEY (order_id, payment_sequential),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

Describe payments;

# importing the data into table-------
LOAD DATA LOCAL INFILE 'C:/Desktop/Ecommerce_dataset/olist_order_payments_dataset.csv'
INTO TABLE payments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

# verifying the data imort----
SELECT COUNT(*) AS total_payments
FROM payments;

#Check composite key-----
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CONCAT(order_id, '-', payment_sequential)) AS unique_payment_records
FROM payments;

#Checking relationship with Orders------
SELECT COUNT(*) AS invalid_order_ids
FROM payments p
LEFT JOIN orders o
    ON p.order_id = o.order_id
WHERE o.order_id IS NULL;
