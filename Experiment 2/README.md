# Experiment 2 - Querying Unstructured JSON Data

## Problem Statement
Load a JSON file of product details into MongoDB and write queries to:
1. Display all products in the "Electronics" category
2. Count the total number of items priced above ₹10,000

## Files
- `products.json` - Sample product data in JSON format
- `load_and_query.js` - Mongo Shell script for queries
- `load_and_query.sh` - Bash script to load data and run queries

## Prerequisites
- MongoDB installed and running
- Mongo shell and mongoimport tools installed

## Execution

### Option 1: Using Bash Script (Recommended)
```bash
bash load_and_query.sh
```

### Option 2: Manual Steps
```bash
# Step 1: Import JSON file
mongoimport --db product_db --collection products --file products.json --jsonArray

# Step 2: Run queries
mongo product_db load_and_query.js
```

### Option 3: Interactive Mongo Shell
```bash
mongo
use product_db;

# Load data first (run mongoimport command from terminal)
# Then run queries:
db.products.find({category: "Electronics"})
db.products.countDocuments({price: {$gt: 10000}})
```

## Mongo Shell Commands
```javascript
// Load JSON file (run from command line)
mongoimport --db product_db --collection products --file products.json --jsonArray

// Display electronics products
db.products.find({category: "Electronics"})

// Count items priced above ₹10,000
db.products.countDocuments({price: {$gt: 10000}})
```

