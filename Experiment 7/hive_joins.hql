-- Slip 7 - Hive Joins and Filtering
-- Create tables
CREATE TABLE customers (
    cust_id INT,
    name STRING,
    city STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

CREATE TABLE orders (
    order_id INT,
    cust_id INT,
    amount DOUBLE
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- Load data
LOAD DATA LOCAL INPATH 'customers.csv' INTO TABLE customers;
LOAD DATA LOCAL INPATH 'orders.csv' INTO TABLE orders;

-- Inner join to find total order amount per customer
SELECT c.name, SUM(o.amount) as total_amount
FROM customers c
JOIN orders o ON c.cust_id = o.cust_id
GROUP BY c.name
ORDER BY total_amount DESC;

