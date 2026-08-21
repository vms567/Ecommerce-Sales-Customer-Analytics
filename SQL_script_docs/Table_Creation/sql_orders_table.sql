use ecommerce_analytics1;
# creating orders table ------

CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50) NOT NULL,
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

# verifying the structure-----
DESCRIBE orders;

truncate table orders;
select * from orders;

#Enable local file loading-----
SET GLOBAL local_infile = 1;

# Enable local_infile in MySQL Workbench
SHOW GLOBAL VARIABLES LIKE 'local_infile';

LOAD DATA LOCAL INFILE 'C:/Desktop/Ecommerce_dataset/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select count(*) from orders;

# Checking duplicate Order IDs------- 
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_order_ids
FROM orders;

# Checking NULL Order IDs
SELECT COUNT(*) AS null_order_ids
FROM orders
WHERE order_id IS NULL;

#Checking customer relationship
SELECT COUNT(*) AS invalid_customer_ids
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;



