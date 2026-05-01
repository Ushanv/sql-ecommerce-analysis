SELECT * FROM orders;


-- 1. Total sales
SELECT SUM(total_amount) AS total_sales FROM orders;

-- 2. Sales by category
SELECT p.category, SUM(o.total_amount) AS sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category;

-- 3. Top customers
SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC;
