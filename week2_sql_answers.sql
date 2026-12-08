-- SkillNexis Week 2: SQL for Data Analysis
-- The supplied assignment asks for SELECT, WHERE, GROUP BY, ORDER BY,
-- SUM, AVG, COUNT, JOINs, subqueries, CASE statements, top customers,
-- and average order values.
-- This script uses SQLite-compatible SQL and a small sample database.

CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT
);

CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date TEXT,
    order_amount REAL,
    status TEXT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Customers VALUES
(1, 'Asha', 'Chennai'),
(2, 'Ravi', 'Coimbatore'),
(3, 'Meena', 'Madurai'),
(4, 'Kiran', 'Salem'),
(5, 'Divya', 'Trichy');

INSERT INTO Orders VALUES
(101, 1, '2026-01-05', 1200, 'Completed'),
(102, 2, '2026-01-06', 2500, 'Completed'),
(103, 1, '2026-01-10', 1500, 'Completed'),
(104, 3, '2026-01-12', 800, 'Pending'),
(105, 4, '2026-01-15', 600, 'Completed'),
(106, 2, '2026-01-20', 2000, 'Completed'),
(107, 5, '2026-01-22', 900, 'Completed'),
(108, 3, '2026-01-25', 1800, 'Completed');

-- 1. SELECT: display all customers
SELECT * FROM Customers;

-- 2. WHERE: display completed orders only
SELECT * FROM Orders
WHERE status = 'Completed';

-- 3. ORDER BY: highest-value orders first
SELECT * FROM Orders
ORDER BY order_amount DESC;

-- 4. GROUP BY + SUM + COUNT: total spending and number of orders per customer
SELECT c.customer_id, c.customer_name,
       COUNT(o.order_id) AS total_orders,
       SUM(o.order_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- 5. AVG: average order value
SELECT AVG(order_amount) AS average_order_value
FROM Orders;

-- 6. JOIN: show each order with its customer name
SELECT o.order_id, c.customer_name, o.order_date,
       o.order_amount, o.status
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date;

-- 7. LEFT JOIN: show all customers, including customers with no orders
SELECT c.customer_name, o.order_id, o.order_amount
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_name;

-- 8. SUBQUERY: customers whose total spending is above the average order amount
SELECT c.customer_name
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.order_amount) > (SELECT AVG(order_amount) FROM Orders);

-- 9. CASE: classify each order by value
SELECT order_id, order_amount,
       CASE
           WHEN order_amount >= 2000 THEN 'High'
           WHEN order_amount >= 1000 THEN 'Medium'
           ELSE 'Low'
       END AS order_value_category
FROM Orders;

-- 10. ASSIGNMENT: top customers by total spending
SELECT c.customer_name,
       SUM(o.order_amount) AS total_spent,
       COUNT(o.order_id) AS number_of_orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 3;

-- 11. ASSIGNMENT: average order value for each customer
SELECT c.customer_name,
       AVG(o.order_amount) AS average_order_value
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY average_order_value DESC;
