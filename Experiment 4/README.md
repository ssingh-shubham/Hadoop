# Experiment 4 - MongoDB Operations using Mongo Shell

## Problem Statement
Using the Mongo Shell:
1. Connect to MongoDB
2. Insert 3 employee documents
3. Retrieve records where salary > 50,000
4. Update one record and print all documents

## Files
- `mongo_operations.js` - Mongo Shell script
- `mongo_operations.sh` - Bash script wrapper

## Prerequisites
- MongoDB installed and running on localhost:27017
- Mongo shell installed

## Execution

### Option 1: Using Bash Script
```bash
bash mongo_operations.sh
```

### Option 2: Using Mongo Shell Script
```bash
mongo company_db mongo_operations.js
```

### Option 3: Interactive Mongo Shell
```bash
mongo
use company_db;
# Copy and paste commands from mongo_operations.js
```

## Mongo Shell Commands
```javascript
use company_db;

// 1. Insert 3 employee documents
db.employees.insertMany([
  {name: "John", department: "IT", salary: 60000},
  {name: "Alice", department: "HR", salary: 45000},
  {name: "Bob", department: "Finance", salary: 75000}
]);

// 2. Retrieve records where salary > 50,000
db.employees.find({salary: {$gt: 50000}});

// 3. Update one record
db.employees.updateOne(
    {name: "Alice"},
    {$set: {salary: 52000}}
);

// 4. Print all documents
db.employees.find().pretty();
```

## Expected Output
- Connection confirmation
- Insert confirmation
- List of employees with salary > 50,000
- Update confirmation
- All employee records

