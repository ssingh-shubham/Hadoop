// Slip 4 - MongoDB Operations using Mongo Shell
// Connect to MongoDB, insert, retrieve, update and display documents

// 1. Connect to MongoDB and use database
use company_db;

print("Connected to MongoDB");

// 2. Insert 3 employee documents
db.employees.insertMany([
  {name: "John", department: "IT", salary: 60000},
  {name: "Alice", department: "HR", salary: 45000},
  {name: "Bob", department: "Finance", salary: 75000}
]);

print("\nInserted 3 employee documents");

// 3. Retrieve records where salary > 50,000
print("\n=== Employees with salary > 50,000 ===");
db.employees.find({salary: {$gt: 50000}}).forEach(function(emp) {
    print("Name: " + emp.name + ", Department: " + emp.department + ", Salary: ₹" + emp.salary);
});

// 4. Update one record
db.employees.updateOne(
    {name: "Alice"},
    {$set: {salary: 52000}}
);
print("\nUpdated Alice's salary to ₹52,000");

// Print all documents
print("\n=== All Employees ===");
db.employees.find().forEach(function(emp) {
    print("Name: " + emp.name + ", Department: " + emp.department + ", Salary: ₹" + emp.salary);
});

