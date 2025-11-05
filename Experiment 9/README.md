# Experiment 9 - Pig Basic Operations

## Problem Statement
Write a Pig Latin script to:
1. Load a text file containing student data (name, marks)
2. Filter students who scored above 70
3. Display their names and marks

## Files
- `students.txt` - Student data (comma-separated: name,marks)
- `pig_basic.pig` - Pig Latin script

## Prerequisites
- Hadoop and Pig installed
- HDFS running

## Execution
```bash
# Start Pig (Grunt shell)
pig

# Or run script directly
pig pig_basic.pig
```

## Note
Make sure the data file is in HDFS or use the correct path. If using local file:
```pig
students = LOAD 'students.txt' USING PigStorage(',')
          AS (name:chararray, marks:int);
```

