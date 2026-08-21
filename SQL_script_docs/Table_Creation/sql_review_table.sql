# creating reviews table-----
use ecommerce_analytics1;

CREATE TABLE reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME,
    PRIMARY KEY (review_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

describe reviews;

#impoting data into table -------
LOAD DATA LOCAL INFILE 'C:/Desktop/Ecommerce_dataset/olist_order_reviews_dataset.csv'
INTO TABLE reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

#verifying import-------
SELECT COUNT(*) AS total_reviews
FROM reviews;

TRUNCATE TABLE reviews;

# Remove the incorrect primary key----
ALTER TABLE reviews
DROP PRIMARY KEY;

#Add a new unique ID------
ALTER TABLE reviews
ADD COLUMN review_pk INT AUTO_INCREMENT PRIMARY KEY FIRST;

# Importing the Reviews again------
LOAD DATA LOCAL INFILE 'C:/Desktop/Ecommerce_dataset/olist_order_reviews_dataset.csv'
INTO TABLE reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
);

# now verify the import-------
SELECT COUNT(*) AS total_reviews
FROM reviews;

SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT review_id) AS unique_review_ids
FROM reviews;

#Checking review scores-------
SELECT 
    MIN(review_score) AS minimum_score,
    MAX(review_score) AS maximum_score,
    COUNT(*) AS total_reviews
FROM reviews;


#Check relationship with Orders-------
SELECT COUNT(*) AS invalid_order_ids
FROM reviews r
LEFT JOIN orders o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL;

SHOW WARNINGS LIMIT 20;

SELECT COUNT(*) AS invalid_order_ids
FROM reviews r
LEFT JOIN orders o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL;

TRUNCATE TABLE reviews;

LOAD DATA LOCAL INFILE 'C:/Desktop/Ecommerce_dataset/olist_order_reviews_dataset.csv'
INTO TABLE reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
);

SHOW WARNINGS LIMIT 20;



