-- Slip 6 - Hive Sorting and Aggregation
-- Create sales table
CREATE TABLE sales_data (
    region STRING,
    product STRING,
    amount DOUBLE
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY '\t';

-- Load data
LOAD DATA LOCAL INPATH 'sales_data.csv' INTO TABLE sales_data;

-- 1. Calculate total sales per region
SELECT region, SUM(amount) as total_sales
FROM sales_data
GROUP BY region;

-- 2. Sort results by total sales in descending order
SELECT region, SUM(amount) as total_sales
FROM sales_data
GROUP BY region
ORDER BY total_sales DESC;

