Analyzing and Formatting PostgreSQL Sales Data
================================================

Overview:
This project demonstrates how to clean, format, and analyze retail sales data using pure SQL in PostgreSQL.
We use a Superstore dataset to identify top-performing products, regions, and handle missing values (e.g., quantity per order).

Goals:
1. Create structured PostgreSQL tables.
2. Load and clean raw CSV data.
3. Format inconsistent data fields (names, numbers, dates).
4. Analyze KPIs such as top products, top customers, and regional performance.
5. Handle missing quantity data through SQL-based imputation.

Folder Structure:
postgresql_sales_analysis/
│
├── data/
│   └── superstore_sales.csv
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_load_data.sql
│   ├── 03_data_cleaning.sql
│   ├── 04_data_formatting.sql
│   ├── 05_analysis_queries.sql
│   └── 06_imputation_query.sql
│
├── report/
│   └── project_summary.txt
│
├── README.md
└── README.txt

Example Queries:
1. Top 10 Products by Sales:
   SELECT product_name, SUM(sales) AS total_sales
   FROM sales
   GROUP BY product_name
   ORDER BY total_sales DESC
   LIMIT 10;

2. Impute Missing Quantity:
   UPDATE sales
   SET quantity = (
       SELECT ROUND(AVG(quantity))
       FROM sales AS s2
       WHERE s2.product_id = sales.product_id
   )
   WHERE quantity IS NULL;

Expected Output:
- Cleaned and formatted sales table in PostgreSQL
- Analytical insights such as top-performing products and categories
- Missing quantities imputed based on product averages

Tools Used:
- PostgreSQL (SQL-based analysis)
- CSV dataset (Superstore sales data)
- SQL scripts for ETL and analysis


