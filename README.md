Retail Sales Analysis Using PostgreSQL
1. Project Overview
- Analyzed retail transaction data using PostgreSQL.
- Explored sales performance, customer patterns, product categories, and transaction timing.
  
2. Project Objectives
- Inspect and clean the retail sales dataset.
- Analyze sales by product category and customer group.
- Identify high-value transactions and top-spending customers.
- Examine monthly sales trends and transaction timing.
  
3. Tools and Technologies
- PostgreSQL
- SQL
- pgAdmin

4. Dataset Description
- Transaction-level retail sales dataset.
- Each row represents a recorded sales transaction.
- Data includes customer, product, date, time, and sales information.

5. Dataset Columns
- transaction_id – Unique transaction identifier
- sale_date – Transaction date
- sale_time – Transaction time
- customer_id – Customer identifier
- gender – Customer gender
- age – Customer age
- category – Product category
- price_per_unit – Price per unit
- quantity – Number of units
- cogs – Cost of goods sold
- total_sale – Total sale amount

6. Data Cleaning
- Checked for missing (NULL) values.
- Removed records with missing values in selected columns.
- Standardized gender values (M to Male, F to Female).
- Reviewed the records after cleaning.
  
7. SQL Concepts Used
- SELECT, WHERE, DISTINCT
- ORDER BY, GROUP BY, HAVING
- INSERT/UPDATE/DELETE
- Aggregate functions: SUM(), COUNT(), AVG()
- COUNT(DISTINCT)
- CASE statements
- Common Table Expressions (CTEs)
- Window functions: RANK()
- LIMIT
  
8. Business Questions
- Retrieve sales transactions for November 5, 2022.
- Find Clothing transactions with quantity greater than 2 in November 2022.
- Calculate sales revenue and transaction count by category.
- Find the average age of Beauty customers.
- Identify transactions with total sales of at least 1,000.
- Compare transaction counts by gender and category.
- Identify the best-selling month in each year.
- Find the top five customers by total sales.
- Count unique customers by category.
- Analyze transactions by time-of-day shift.
  
9. Additional Validation
- Counted total records.
- Calculated overall sales.
- Checked for duplicate transaction IDs.
  
10. Key Findings
- Electronics recorded the highest category sales: 313,810.
- Average age of Beauty customers: 40.39 years.
- Customer ID 3 recorded the highest total sales: 38,440.
- December was the best-selling month in both 2022 and 2023.
- Evening recorded the highest transaction count: 1,062.
- Clothing had the highest number of unique customers: 149.
  
11. Business Value
- Supports sales performance analysis.
- Helps identify customer purchasing patterns.
- Provides insights for marketing and customer retention.
- Supports seasonal inventory and operational planning.
  
12. Conclusion
- The project demonstrates the use of PostgreSQL and SQL to clean, analyze, and validate retail sales data.
- The findings provide insights into sales trends, customer behaviour, and transaction patterns.

author-manjimapreman
