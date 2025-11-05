// Slip 3 - MongoDB Aggregation Pipeline
// Group employees by department and calculate average salary per department
// Display results in descending order of average salary

// Connect to database
use company_db;

// Insert employee data
db.employees.insertMany([
  {name: "John", department: "IT", salary: 60000},
  {name: "Alice", department: "HR", salary: 50000},
  {name: "Bob", department: "IT", salary: 70000},
  {name: "Carol", department: "Finance", salary: 65000},
  {name: "David", department: "HR", salary: 55000},
  {name: "Eva", department: "IT", salary: 75000},
  {name: "Frank", department: "Finance", salary: 60000},
  {name: "Grace", department: "Marketing", salary: 58000},
  {name: "Henry", department: "IT", salary: 80000},
  {name: "Ivy", department: "Marketing", salary: 55000}
]);

print("Inserted employee data");

// Aggregation pipeline
print("\n=== Average Salary by Department (Descending Order) ===");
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
]).forEach(function(result) {
    print("Department: " + result._id);
    print("  Average Salary: ₹" + result.averageSalary.toFixed(2));
    print("  Employee Count: " + result.count);
    print();
});

