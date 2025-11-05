// Slip 2 - Querying Unstructured JSON Data
// Using Mongo Shell

// Connect to database
use product_db;

// Note: First import the JSON file using mongoimport command line tool:
// mongoimport --db product_db --collection products --file products.json --jsonArray

print("=== Loading and Querying Products ===");

// 1. Display all products in the "Electronics" category
print("\n=== Electronics Products ===");
db.products.find({category: "Electronics"}).forEach(function(product) {
    print("Product: " + product.name + ", Price: ₹" + product.price);
});

// 2. Count total number of items priced above ₹10,000
var count = db.products.countDocuments({price: {$gt: 10000}});
print("\n=== Items priced above ₹10,000: " + count + " ===");
db.products.find({price: {$gt: 10000}}).forEach(function(item) {
    print(item.name + ": ₹" + item.price);
});

