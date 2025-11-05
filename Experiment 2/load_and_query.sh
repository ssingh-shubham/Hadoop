#!/bin/bash
# Slip 2 - Querying Unstructured JSON Data
# This script loads JSON data and runs queries

echo "Loading products.json into MongoDB..."
mongoimport --db product_db --collection products --file products.json --jsonArray

echo "Running queries..."
mongo product_db load_and_query.js

