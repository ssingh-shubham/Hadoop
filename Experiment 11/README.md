# Experiment 11 - Pig Join Operation

## Problem Statement
Load two datasets in Pig:
- `employee_details` (emp_id, name, dept_id)
- `department` (dept_id, dept_name)

Perform a join to display employee names along with their department names.

## Files
- `employee_details.txt` - Employee data (comma-separated)
- `department.txt` - Department data (comma-separated)
- `pig_join.pig` - Pig Latin script with join

## Prerequisites
- Hadoop and Pig installed
- HDFS running

## Execution
```bash
pig pig_join.pig
```

## Expected Output
Employee names paired with their department names.

