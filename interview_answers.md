Interview Questions

1. Difference between WHERE and HAVING
WHERE filters rows before grouping. HAVING filters after grouping and can use aggregate functions like SUM and AVG.

 2. Types of joins
INNER JOIN returns only matching rows. LEFT JOIN returns all rows from the left table. RIGHT JOIN returns all rows from the right table. FULL JOIN returns all rows from both tables.

 3. Average revenue per user
Total revenue divided by the number of distinct customers:
SELECT SUM(quantity * price) / COUNT(DISTINCT customer_id) AS avg_revenue_per_user
FROM orders
JOIN products ON orders.product_id = products.product_id;

 4. Subqueries
A subquery is a query inside another query. I used one to find products above average price:
WHERE price > (SELECT AVG(price) FROM products)

 5. How to optimize a SQL query
Use indexes, select only needed columns instead of SELECT *, filter early with WHERE, and avoid unnecessary joins.

 6. View in SQL
A view is a saved query that works like a virtual table. I created sales_summary to reuse the join query easily.

7. Handling NULL values
NULL means missing data. Use IS NULL or IS NOT NULL to find it, and COALESCE(column, 0) to replace NULL with 0.
