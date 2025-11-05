# Experiment 3 - MongoDB Aggregation Pipeline

## Problem Statement
Use the MongoDB aggregation pipeline to:
- Group employees by department
- Calculate the average salary per department
- Display results in descending order of average salary

## Files
- `employees.json` - Sample employee data (for reference)
- `load_and_aggregate.js` - Mongo Shell script with aggregation pipeline
- `load_and_aggregate.sh` - Bash script wrapper

## Prerequisites
- MongoDB installed and running
- Mongo shell installed

## Execution

### Option 1: Using Bash Script
```bash
bash load_and_aggregate.sh
```

### Option 2: Using Mongo Shell Script
```bash
mongo company_db load_and_aggregate.js
```

### Option 3: Interactive Mongo Shell
```bash
mongo
use company_db;
# Copy and paste commands from load_and_aggregate.js
```

## Mongo Shell Commands
```javascript
// Insert employee data
db.employees.insertMany([
  {name: "John", department: "IT", salary: 60000},
  {name: "Alice", department: "HR", salary: 50000},
  {name: "Bob", department: "IT", salary: 70000},
  {name: "Carol", department: "Finance", salary: 65000},
  // ... more employees
]);

// Aggregation pipeline
db.employees.aggregate([
  {
    $group: {
      _id: "$department",
      averageSalary: {$avg: "$salary"},
      count: {$sum: 1}
    }
  },
  {
    $sort: {averageSalary: -1}
  }
])
```

