-- Slip 8 - Hive User Defined Functions (UDFs)
-- Create table
CREATE TABLE movies (
    title STRING,
    type STRING,
    release_year INT,
    country STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- Load data
LOAD DATA LOCAL INPATH 'movies.csv' INTO TABLE movies;

-- Note: To create a custom UDF, you need to:
-- 1. Write Java code implementing the UDF
-- 2. Compile and create JAR file
-- 3. Add JAR to Hive
-- ADD JAR /path/to/uppercase-udf.jar;
-- CREATE TEMPORARY FUNCTION uppercase AS 'com.example.UpperCaseUDF';

-- For demonstration, using built-in UPPER function
-- Apply uppercase function on movies table
SELECT UPPER(title) as upper_title, type, release_year
FROM movies;

