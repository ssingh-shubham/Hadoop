# Experiment 1 - MongoDB CRUD Operations

## Problem Statement
Create a MongoDB collection named Students and perform CRUD operations:
1. Insert five student documents (fields: name, dept, marks)
2. Update marks of one student
3. Delete one record
4. Display all records

## Files
- `mongodb_crud.js` - Mongo Shell script
- `mongodb_crud.sh` - Bash script wrapper

## Prerequisites
- MongoDB installed and running on localhost:27017
- Mongo shell installed

## Execution

### Option 1: Using Mongo Shell Script
```bash
mongo mongodb_crud.js
```

### Option 2: Using Bash Script
```bash
bash mongodb_crud.sh
```

### Option 3: Interactive Mongo Shell
```bash
mongo
```
Then copy and paste the commands from `mongodb_crud.js` into the shell.

## Mongo Shell Commands
```javascript
use student_db;

// 1. Insert five student documents
db.Students.insertMany([
  {name: "John", dept: "CS", marks: 85},
  {name: "Alice", dept: "IT", marks: 78},
  {name: "Bob", dept: "CS", marks: 92},
  {name: "Carol", dept: "ECE", marks: 65},
  {name: "David", dept: "IT", marks: 88}
]);

// 2. Update marks
db.Students.updateOne(
  {name: "Carol"},
  {$set: {marks: 75}}
);

// 3. Delete record
db.Students.deleteOne({name: "Bob"});

// 4. Display all records
db.Students.find().pretty();
```

