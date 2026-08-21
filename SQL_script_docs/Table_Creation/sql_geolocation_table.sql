# creating table geolocation-------
use ecommerce_analytics1;

CREATE TABLE geolocation (
    geolocation_zip_code_prefix INT,
    geolocation_lat DECIMAL(10,7),
    geolocation_lng DECIMAL(10,7),
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);

DESCRIBE geolocation;

# importing data into table------
LOAD DATA LOCAL INFILE 'C:/Desktop/Ecommerce_dataset/olist_geolocation_dataset.csv'
INTO TABLE geolocation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_geolocation_records
FROM geolocation;

