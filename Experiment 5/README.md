# Experiment 5 - Hive Basic Querying

## Problem Statement
Create a Hive table named `movies` using a CSV file (fields: title, type, release_year, country).
Write HiveQL queries to:
1. Display the number of movies per country
2. Show top 5 recent release years

## Files
- `movies.csv` - Sample movie data
- `hive_queries.hql` - HiveQL queries

## Prerequisites
- Hadoop and Hive installed
- HDFS running

## Execution
```bash
# Start Hive
hive

# Run the queries from hive_queries.hql
# Or execute them individually in Hive shell
```

## Alternative: Direct Hive Commands
```sql
CREATE TABLE movies (
    title STRING,
    type STRING,
    release_year INT,
    country STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

LOAD DATA LOCAL INPATH 'movies.csv' INTO TABLE movies;

SELECT country, COUNT(*) as movie_count
FROM movies
GROUP BY country
ORDER BY movie_count DESC;

SELECT release_year, COUNT(*) as movie_count
FROM movies
GROUP BY release_year
ORDER BY release_year DESC
LIMIT 5;
```

