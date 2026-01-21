Project Overview

-This project involves setting up a relational database to store, manage, and analyze office sales data. It covers the full lifecycle of data analysis: database schema creation, data cleaning/importing, and executing analytical SQL queries to extract business insights.

-Database Setup
1.Schema Creation: A new database named SalesData was created to house the project.
2.Table Structure: A table named office_sales was designed with specific data types to ensure data integrity:
 a- order_id: VARCHAR(100) (to accommodate alphanumeric IDs like 'CA-2013-111682').
 b- order_date: VARCHAR(50) (initial import) followed by date transformation.
 c- sales: DECIMAL(10, 2) for financial accuracy.
 d- profit: DECIMAL(10, 2).

-Data Import & Troubleshooting
1- The Challenge: Initial imports failed due to a data type mismatch where alphanumeric Order IDs were being imported into an Integer column.
2- The Solution: The table was recreated using VARCHAR for ID and Date fields to allow the MySQL Import Wizard to process the file successfully.

-Key SQL Operations & Analysis
The following analytical tasks were performed on the dataset:

1. Verification & Exploration
 i)  Verified that the total record count in SQL matches the source CSV row count.
 ii) Explored dataset columns and sample values using SELECT * with LIMIT.

2. Performance Analysis (Filtering & Sorting)
 i) Filtered records for specific categories (e.g., 'Technology').
ii) Sorted results using ORDER BY sales DESC to identify high-value transactions.

3. Management Reporting (Aggregations)
 i)  Summary Reports: Created summaries showing total SUM(Sales) and AVG(Profit) grouped by Category and Region.
 ii) Threshold Filtering: Applied the HAVING clause to identify categories with total sales exceeding 10,000.

4. Pattern & Date Range Searching
 i)  Used BETWEEN and STR_TO_DATE to generate reports for specific timeframes.
 ii) Utilized the LIKE operator for pattern matching on customer names.

Final Outputs
SQL Script: All queries are saved in a Sales_Analysis_Project.sql file for reproducibility.
Exported Data: Final query results were exported to CSV format for stakeholder reporting.