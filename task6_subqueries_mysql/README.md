# Task 6 — Subqueries and Nested Queries (MySQL)

## **Objective**
The goal of Task 6 is to demonstrate the ability to:
- Use **scalar subqueries** in the `SELECT` clause.
- Use **correlated subqueries** in the `WHERE` clause with `IN`, `EXISTS`, and `NOT EXISTS`.
- Use **subqueries in the FROM clause** (derived tables).
- Combine subqueries with aggregate functions like `AVG()`, `MAX()`, `COUNT()`.
- Write advanced filtering queries using nested logic.

---

## **Dataset**
For this task, a **sample database** `task6_lab` is created containing:
- **departments** — department information.
- **employees** — employees with name, salary, department.
- **customers** — customer list.
- **categories** — product categories.
- **products** — products with price and category.
- **orders** — order header table.
- **order_items** — products and quantities per order.

This dataset simulates a small e-commerce environment to test subquery logic.

---

## **Queries Implemented**
The SQL file contains the following queries:

### **Step 1 — Database and Sample Data Creation**
- Creates schema `task6_lab`.
- Creates and populates all 7 tables with sample data.
- Provides realistic relationships via primary and foreign keys.

### **Step 2 — Scalar Subquery in SELECT**
- Displays each employee’s salary alongside the company-wide average salary.

### **Step 3 — Subquery in WHERE (comparison)**
- Lists employees earning more than the average salary.

### **Step 4 — Subquery in WHERE with IN**
- Finds customers who have placed at least one order.

### **Step 5 — Subquery in WHERE with EXISTS (correlated)**
- Retrieves customers who have placed at least one order using correlated subquery.

### **Step 6 — Subquery in WHERE with NOT EXISTS**
- Lists customers who have **never** placed an order.

### **Step 7 — Subquery in FROM (Derived Table)**
- Lists employees earning more than the average salary of their department.

### **Step 8 — Correlated Subquery by Category**
- Finds products priced above the average price of their category.

### **Step 9 — Second Highest Salary**
- Retrieves the second highest salary from the employees table.

### **Step 10 — Departments with More than 2 Employees**
- Finds departments having more than 2 employees using `EXISTS` and `HAVING`.

### **Step 11 — Product(s) with Maximum Price**
- Retrieves the most expensive product(s) in the products table.

### **Step 12 — Customers Who Ordered Only Electronics**
- Lists customers who have ordered exclusively from the "Electronics" category.

---

## **How to Run**

### **Requirements**
- MySQL Server 8.0+ installed.
- MySQL Workbench (or any MySQL client).

### **Steps**
1. Open **MySQL Workbench** and connect to your MySQL server.
2. Open `task6_subqueries_mysql.sql`.
3. Run **Step 1** (Database and Sample Data Creation) first to set up the environment.
4. Run each query from **Step 2 to Step 12** individually:
   - Highlight the query.
   - Click the **lightning bolt with cursor** button to execute only the selected query.
5. Compare the output with the **Expected Result** comments in the `.sql` file.

---

## **Expected Outputs (Highlights)**

- **Step 2:** Shows all employees with salary + company average.
- **Step 3:** Filters employees earning above the company average.
- **Step 4 & 5:** Show the same customer list (Priya, Arjun, Neha).
- **Step 6:** Returns "Rohan" only (never ordered).
- **Step 7:** Lists above-department-average earners.
- **Step 8:** Shows premium-priced products in each category.
- **Step 9:** Displays the second highest salary value.
- **Step 11:** Shows "Laptop" as most expensive product.
- **Step 12:** Shows only customers who purchased **only Electronics**.

---

## **Files in Repository**
- **`task6_subqueries_mysql.sql`** — contains all queries from Step 1 to Step 12, with comments.
- **`README.md`** — this file; explains objectives, dataset, queries, and execution steps.

---

## **Author Notes**
- Queries are written for **MySQL 8.0+**.
- Designed to be modular — each query runs independently after Step 1.
- Can be extended with additional subquery practice (`ANY`, `ALL`, window functions, CTEs).
