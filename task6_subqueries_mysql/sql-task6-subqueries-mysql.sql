CREATE DATABASE IF NOT EXISTS task6_lab;
USE task6_lab;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE departments (
  department_id INT PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
  employee_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  salary DECIMAL(10,2) NOT NULL,
  department_id INT,
  FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments VALUES
(1,'Sales'),(2,'Engineering'),(3,'HR');

INSERT INTO employees VALUES
(1,'Alice',  90000,2),
(2,'Bob',    60000,1),
(3,'Carol', 120000,2),
(4,'Dan',    50000,3),
(5,'Eve',   110000,2),
(6,'Frank',  70000,1);

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE categories (
  category_id INT PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  category_id INT,
  price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
  order_id INT,
  product_id INT,
  quantity INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Priya'),(2,'Arjun'),(3,'Neha'),(4,'Rohan');

INSERT INTO categories VALUES
(1,'Electronics'),(2,'Grocery'),(3,'Books');

INSERT INTO products VALUES
(1,'Laptop',      1, 1000.00),
(2,'Phone',       1,  800.00),
(3,'Headphones',  1,  150.00),
(4,'Rice',        2,   20.00),
(5,'Olive Oil',   2,   25.00),
(6,'Novel',       3,   12.00),
(7,'Textbook',    3,   60.00);

INSERT INTO orders VALUES
(1,1,'2025-01-10'),
(2,1,'2025-02-15'),
(3,2,'2025-03-05'),
(4,3,'2025-04-20');

INSERT INTO order_items VALUES
(1,1,1,1000.00),
(2,2,1, 800.00), (2,3,2,150.00),
(3,4,5,  20.00), (3,5,2, 25.00),
(4,6,3,  12.00);

SELECT 
    e.name,
    e.salary,
    (SELECT AVG(salary) FROM employees) AS company_avg_salary
FROM employees e;

-- Step 3: Employees earning more than the company average salary
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Step 4: Customers who have placed at least one order
SELECT name
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);

-- Step 5: Customers who have placed at least one order (EXISTS version)
SELECT c.name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- Step 6: Customers who have never placed an order
SELECT c.name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- Step 7: Employees whose salary is above their department's average
SELECT e.name, e.department_id, e.salary, d.dept_avg
FROM employees e
JOIN (
    SELECT department_id, AVG(salary) AS dept_avg
    FROM employees
    GROUP BY department_id
) AS d
    ON d.department_id = e.department_id
WHERE e.salary > d.dept_avg
ORDER BY e.department_id, e.salary DESC;

-- Step 8: Products priced above their own category's average price
SELECT p.product_name, p.price, p.category_id
FROM products p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category_id = p.category_id
)
ORDER BY p.category_id, p.price DESC;

-- Step 9: Find the second highest salary in the company
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- Step 10: Departments with more than 2 employees (EXISTS version)
SELECT DISTINCT e1.department_id
FROM employees e1
WHERE EXISTS (
    SELECT 1
    FROM employees e2
    WHERE e2.department_id = e1.department_id
    GROUP BY e2.department_id
    HAVING COUNT(*) > 2
)
ORDER BY e1.department_id;

-- Step 11: Find product(s) with the maximum price
SELECT product_name, price
FROM products
WHERE price = (SELECT MAX(price) FROM products);

-- Step 12: Customers who ordered ONLY Electronics (category_id = 1)
-- Must have at least one order, and all products are in Electronics category
SELECT c.name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    JOIN products p ON p.product_id = oi.product_id
    WHERE o.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM orders o2
    JOIN order_items oi2 ON oi2.order_id = o2.order_id
    JOIN products p2 ON p2.product_id = oi2.product_id
    WHERE o2.customer_id = c.customer_id
      AND p2.category_id <> 1
);



