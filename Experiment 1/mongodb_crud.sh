#!/bin/bash
# Slip 1 - MongoDB CRUD Operations
# Run this script: bash mongodb_crud.sh
# Or execute: mongo mongodb_crud.js

mongo --eval "
use student_db;

// 1. Insert five student documents
db.Students.insertMany([
  {name: 'John', dept: 'CS', marks: 85},
  {name: 'Alice', dept: 'IT', marks: 78},
  {name: 'Bob', dept: 'CS', marks: 92},
  {name: 'Carol', dept: 'ECE', marks: 65},
  {name: 'David', dept: 'IT', marks: 88}
]);

print('Inserted 5 student documents');

// 2. Update marks
db.Students.updateOne(
  {name: 'Carol'},
  {\$set: {marks: 75}}
);
print('Updated Carol marks to 75');

// 3. Delete one record
db.Students.deleteOne({name: 'Bob'});
print('Deleted Bob record');

// 4. Display all records
print('\\n=== All Student Records ===');
db.Students.find().pretty();
"

