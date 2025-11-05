# Experiment 7 - Hive Joins and Filtering

## Problem Statement
Create two Hive tables:
- `customers` (cust_id, name, city)
- `orders` (order_id, cust_id, amount)

Perform an inner join to find the total order amount per customer.

## Files
- `customers.csv` - Customer data
- `orders.csv` - Order data
- `hive_joins.hql` - HiveQL queries with join

## Prerequisites
- Hadoop and Hive installed
- HDFS running

## Execution
```bash
hive -f hive_joins.hql
```

