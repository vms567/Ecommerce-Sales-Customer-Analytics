# creating products table----
use ecommerce_analytics1;


CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

DESCRIBE products;

# Importing the Products data------
LOAD DATA LOCAL INFILE 'C:/Desktop/Ecommerce_dataset/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

#Verifying the import---------
SELECT COUNT(*) AS total_products
FROM products;

# Check duplicate Product IDs--------
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_id) AS unique_product_ids
FROM products;

# Check NULL Product IDs-------
SELECT COUNT(*) AS null_product_ids
FROM products
WHERE product_id IS NULL;

# Checking the Products → Order Items relationship-----
SELECT COUNT(*) AS invalid_product_ids
FROM order_items o
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;
