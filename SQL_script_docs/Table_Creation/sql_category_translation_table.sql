#creating product category translation table-----
use ecommerce_analytics1;

CREATE TABLE category_translation (
    product_category_name VARCHAR(100) PRIMARY KEY,
    product_category_name_english VARCHAR(100)
);

DESCRIBE category_translation;

#importing data into the table--------
LOAD DATA LOCAL INFILE 'C:/Desktop/Ecommerce_dataset/product_category_name_translation.csv'
INTO TABLE category_translation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SET GLOBAL local_infile = 1;

SHOW GLOBAL VARIABLES LIKE 'local_infile';

#Check duplicates----
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_category_name) AS unique_categories
FROM category_translation;

