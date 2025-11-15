-- BAIS SQLite Coding Challenge 
-- Tool: VS Code + SQLTools (SQLite) connected to bais_sqlite_lab.db
-- I validated results by running each query and checking sample rows and aggregates.


-- TASK 1: Top 5 Customers by Total Spend

SELECT
  c.first_name || ' ' || c.last_name AS customer_name,
  SUM(oi.quantity * oi.unit_price) AS total_spend
FROM customers AS c
JOIN orders AS o
  ON c.id = o.customer_id
JOIN order_items AS oi
  ON o.id = oi.order_id
GROUP BY c.id
ORDER BY total_spend DESC
LIMIT 5;


-- TASK 2: Total Revenue by Product Category


-- TASK 3: Employees Earning Above Department Average


-- TASK 4: Cities with the Most Loyal Customers