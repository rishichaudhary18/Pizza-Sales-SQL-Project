# Pizza Sales SQL Analysis
Author: Rishi Raj
Database: MySQL (8.0+ recommended)

## Overview
This project contains 13 optimized SQL queries used to analyze a Pizza Sales dataset.  
The queries are grouped into:  
- Basic (1–5)
- Intermediate (6–10)
- Advanced (11–13)

The analysis includes:
- Total revenue
- Best-selling pizzas
- Category-wise performance
- Hourly order patterns
- Cumulative revenue
- Percentage contribution by category

## Folder Structure
- SQL/basic_queries.sql  
- SQL/intermediate_queries.sql  
- SQL/advanced_queries.sql  

## Requirements
- MySQL 8.0+
- CSV tables: `orders`, `order_details`, `pizzas`, `pizza_types`

## How to Use
1. Import CSVs into MySQL database named **pizzahut**.
2. Run scripts in this order:
   - basic_queries.sql  
   - intermediate_queries.sql  
   - advanced_queries.sql  

## Additional Notes
- Replace table/column names if your dataset is different.
- All monetary values are rounded to 2 decimals.
