# Experiment 6 - Hive Sorting and Aggregation

## Problem Statement
Use a Hive dataset `sales_data` with fields (region, product, amount).
Write queries to:
1. Calculate total sales per region
2. Sort results by total sales in descending order

## Files
- `sales_data.csv` - Sales data (tab-separated)
- `hive_aggregation.hql` - HiveQL queries

## Prerequisites
- Hadoop and Hive installed
- HDFS running

## Execution
```bash
hive -f hive_aggregation.hql
```

## Note
The CSV file uses tab (`\t`) as delimiter to match the Hive table definition.

