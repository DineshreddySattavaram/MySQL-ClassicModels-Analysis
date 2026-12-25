# MySQL ClassicModels Analysis

## Project Overview
This project contains SQL assignments and analysis performed on the ClassicModels database and custom practice databases using MySQL. It covers data filtering, joins, aggregations, database design, views, stored procedures, functions, and triggers.

## Tools Used
- MySQL Workbench
- MySQL

## SQL Concepts Covered
- Filtering with WHERE, BETWEEN, LIKE, IS NOT NULL
- Sorting with ORDER BY
- CASE WHEN statements
- Aggregate Functions: SUM, COUNT, MIN, MAX, AVG
- GROUP BY and HAVING
- JOINs: INNER JOIN, LEFT JOIN, RIGHT JOIN, CROSS JOIN, Self Join, Full Outer Join using UNION
- Subqueries
- Window Functions: DENSE_RANK(), LAG()
- Common Table Expressions (CTE) for YoY Analysis
- Table Creation with Constraints: PRIMARY KEY, UNIQUE, NOT NULL, DEFAULT, CHECK, FOREIGN KEY, AUTO_INCREMENT
- ALTER TABLE
- Views
- Stored Procedures with IN, OUT, INOUT parameters
- User Defined Functions (UDF)
- Triggers (BEFORE INSERT)
- Exception Handling in Procedures
- String Functions: CONCAT, TRIM, SUBSTR, INSTR
- Date Functions: YEAR(), QUARTER(), MONTHNAME()

## Key Business Problems Solved
- Customers with credit limit between 50,000 and 100,000 sorted by highest credit limit
- Unique product lines ending with 'Cars'
- Shipped orders with NULL comments replaced by '-'
- Employee job title abbreviations using CASE
- Year-wise minimum payment amount
- Year and quarter-wise unique customers and total orders
- Sales person-wise unique customer count
- Product-wise total quantity ordered, stock in hand, and leftover quantity
- Customers who have not placed any orders
- Second highest quantity ordered for each order
- Product lines where buy price is greater than average buy price
- Year-wise and month-wise order count with YoY % change
- Customer level classification: Platinum / Gold / Silver using Stored Procedure
- Country and year-wise total payments in K format using Stored Procedure
- Age calculation in years and months using UDF

## Database Design Practice
Created tables with constraints for:
- Journey, Vendor, Movies
- Suppliers, Product, Stock with Foreign Keys
- Laptop and Colours for CROSS JOIN
- Project table for Self Join (Employee-Manager)
- Facility table with ALTER TABLE
- University table for string cleaning
- Emp_EH for Exception Handling
- Emp_BIT for Trigger implementation

## File Included
- `DineshAssignment.sql` - Complete SQL queries

## Author
Dinesh Reddy Sattavaram
Aspiring Data Analyst | SQL | Power BI | Tableau | Excel
GitHub: @sattavaramdineshreddy
