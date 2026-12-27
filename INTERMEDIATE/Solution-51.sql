-- SQL_Practise_question_51.sql

-- Topic: Set Operators (UNION, UNION ALL, INTERSECT, EXCEPT)

-- Difficulty: Intermediate

-- Problem:
-- An e-commerce company wants to compare customer records
-- across its customer and order databases.
-- The analytics team needs to identify common and unique customer IDs.

-- Table 1: customers

-- Columns:
-- customer_id   | INTEGER
-- customer_name | VARCHAR
-- email         | VARCHAR
-- city          | VARCHAR
-- signup_date   | DATE
-- phone         | VARCHAR

-- Table 2: orders

-- Columns:
-- order_id     | INTEGER
-- customer_id  | INTEGER
-- order_date   | DATE
-- order_amount | NUMERIC
-- order_status | VARCHAR
-- coupon_code  | VARCHAR

-- Write a query to:

-- 1. Find customer IDs present in both customers and orders using INTERSECT.
-- 2. Find customer IDs present in customers but not in orders using EXCEPT.
-- 3. Combine customer IDs from both tables using UNION.
-- 4. Combine customer IDs from both tables using UNION ALL.
-- 5. Sort each result in ascending order.

-- Expected Output:
-- Part 1: Common customer IDs
-- customer_id

-- Part 2: Customers without orders
-- customer_id

-- Part 3: All unique customer IDs
-- customer_id

-- Part 4: All customer IDs including duplicates
-- customer_id

-- Write your complete SQL queries below.
SELECT customer_id FROM customers
INTERSECT
SELECT customer_id FROM orders
ORDER BY customer_id ASC
LIMIT 20;

SELECT customer_id FROM customers
EXCEPT
SELECT customer_id FROM orders
ORDER BY customer_id ASC
LIMIT 20;

SELECT customer_id FROM customers
UNION
SELECT customer_id FROM orders
ORDER BY customer_id ASC
LIMIT 20;

SELECT customer_id FROM customers
UNION ALL
SELECT customer_id FROM orders
ORDER BY customer_id ASC
LIMIT 20;
