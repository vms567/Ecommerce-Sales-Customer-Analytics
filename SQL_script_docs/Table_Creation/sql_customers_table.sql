CREATE DATABASE ecommerce_analytics1;
USE ecommerce_analytics1;
SHOW DATABASES;
SELECT DATABASE();

# checking  and their tables-----
SHOW TABLES;

# creating tables inside------
USE ecommerce_analytics;

CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state VARCHAR(10)
);

DESCRIBE customers;

# verifying customer tablr import----- 
SELECT COUNT(*) AS total_customers
FROM customers;

# Check duplicate customer IDs------
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_customer_ids
FROM customers;

# Check NULL customer IDs-------- 
SELECT COUNT(*) AS null_customer_ids
FROM customers
WHERE customer_id IS NULL;