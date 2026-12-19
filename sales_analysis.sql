-- a) Join customers, orders and products
SELECT c.customer_name, c.region, p.product_name, p.category,
       o.quantity, (o.quantity * p.price) AS total_amount, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
ORDER BY total_amount DESC;

-- b) Total sales per customer
SELECT c.customer_name, c.region,
       SUM(o.quantity * p.price) AS total_spent,
       COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_name, c.region
ORDER BY total_spent DESC;

-- c) Subquery: products above average price
SELECT product_name, category, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- d) SUM and AVG by category
SELECT p.category,
       SUM(o.quantity * p.price) AS total_sales,
       AVG(p.price) AS average_price,
       COUNT(o.order_id) AS total_orders
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- e) Create a view
CREATE VIEW sales_summary AS
SELECT c.customer_name, c.region, p.product_name, p.category,
       o.quantity, (o.quantity * p.price) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

SELECT * FROM sales_summary
ORDER BY total_amount DESC;
