-- Slip 10 - Pig Grouping and Aggregation
-- Load sales data
sales = LOAD 'sales_data.txt' USING PigStorage('\t')
        AS (category:chararray, product:chararray, amount:double);

-- Group by category and calculate average
grouped_sales = GROUP sales BY category;

avg_sales = FOREACH grouped_sales
            GENERATE group as category, AVG(sales.amount) as avg_amount;

-- Display results
DUMP avg_sales;

