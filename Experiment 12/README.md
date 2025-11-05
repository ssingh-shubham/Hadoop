# Experiment 12 - Pig Sorting and Filtering

## Problem Statement
Write a Pig script to load movie dataset and:
1. Filter only "TV Shows"
2. Sort them by release year in descending order
3. Display the top 10 results

## Files
- `movies.txt` - Movie data (comma-separated: title, type, release_year, rating)
- `pig_sorting.pig` - Pig Latin script

## Prerequisites
- Hadoop and Pig installed
- HDFS running

## Execution
```bash
pig pig_sorting.pig
```

## Expected Output
Top 10 TV Shows sorted by release year (newest first).

