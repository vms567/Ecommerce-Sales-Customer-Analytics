# creating sellers table-------
use ecommerce_analytics1;

CREATE TABLE sellers (
    seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state VARCHAR(10)
);

# verifying the table structure----
DESCRIBE sellers;

#Importing the Sellers CSV data ----- 
LOAD DATA LOCAL INFILE 'C:/Desktop/Ecommerce_dataset/olist_sellers_dataset.csv'
INTO TABLE sellers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

# Verifying the import------ 
SELECT COUNT(*) AS total_sellers
FROM sellers;

# Check duplicate seller IDs--------
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT seller_id) AS unique_seller_ids
FROM sellers;

# Check NULL seller IDs -------
SELECT COUNT(*) AS null_seller_ids
FROM sellers
WHERE seller_id IS NULL;

# Checking the relationship with Order Items-------
SELECT COUNT(*) AS invalid_seller_ids
FROM order_items oi
LEFT JOIN sellers s
    ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;

