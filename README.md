E-commerce SQL Analysis
 Objective
Analyze e-commerce sales data using SQL to identify top-selling products, best customers, and revenue by category and region.

Tools Used
- MySQL
- SQL: JOIN, GROUP BY, SUM, AVG, COUNT, subqueries, and views

 Dataset
Three tables were used: customers, products, and orders.

 Queries Performed
- Joined customers, orders, and products to calculate total amount per order
- Calculated total spent per customer
- Used a subquery to find products priced above the average price
- Used SUM and AVG to find total sales and average price by category
- Created a view called sales_summary for reusable reporting

 Key Insights
- Electronics was the top category with total sales of 8,600,000
- Laptop and Smartphone were the only products above the average price
- The highest single orders were Laptop purchases of 2,500,000

Files
- sales_analysis.sql contains all queries
- Screenshots folder contains query results
