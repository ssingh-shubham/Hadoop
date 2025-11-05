# Experiment 8 - Hive User Defined Functions (UDFs)

## Problem Statement
Create a Hive UDF to convert movie titles to uppercase.
Apply the UDF on a table `movies` to display all titles in uppercase form.

## Files
- `movies.csv` - Movie data
- `hive_udf.hql` - HiveQL queries (using built-in UPPER function)
- `UpperCaseUDF.java` - Example Java UDF implementation

## Prerequisites
- Hadoop and Hive installed
- Java JDK for custom UDF development
- HDFS running

## Execution

### Option 1: Using Built-in UPPER Function
```bash
hive -f hive_udf.hql
```

### Option 2: Using Custom UDF
```bash
# Compile Java UDF
javac -cp $HIVE_HOME/lib/hive-exec-*.jar UpperCaseUDF.java

# Create JAR
jar cf uppercase-udf.jar UpperCaseUDF.class

# In Hive shell:
ADD JAR /path/to/uppercase-udf.jar;
CREATE TEMPORARY FUNCTION uppercase AS 'UpperCaseUDF';
SELECT uppercase(title) as upper_title, type, release_year FROM movies;
```

## Note
The example uses built-in UPPER function for simplicity. For a custom UDF, follow the Java implementation provided.

