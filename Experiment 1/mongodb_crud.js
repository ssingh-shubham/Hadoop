// Slip 1 - MongoDB CRUD Operations
// Using Mongo Shell

// Connect to database
use student_db;

// 1. Create collection and insert five student documents
db.Students.insertMany([
  {name: "John", dept: "CS", marks: 85},
  {name: "Alice", dept: "IT", marks: 78},
  {name: "Bob", dept: "CS", marks: 92},
  {name: "Carol", dept: "ECE", marks: 65},
  {name: "David", dept: "IT", marks: 88}
]);

print("Inserted 5 student documents");

// 2. Update marks of one student
db.Students.updateOne(
  {name: "Carol"},
  {$set: {marks: 75}}
);
print("Updated Carol's marks to 75");

// 3. Delete one record
db.Students.deleteOne({name: "Bob"});
print("Deleted Bob's record");

// 4. Display all records
print("\n=== All Student Records ===");
db.Students.find().pretty();

