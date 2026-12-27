-- SQL_Practise_question_50.sql

-- Topic: Duplicate Detection + GROUP BY + HAVING + COUNT()

-- Problem:
-- An e-commerce company wants to identify customers who have
-- registered using the same name.
-- The analytics team needs to detect duplicate customer names.

-- Table: customers

-- Columns:
-- customer_id   | INTEGER
-- customer_name | VARCHAR
-- email         | VARCHAR
-- city          | VARCHAR
-- signup_date   | DATE
-- phone         | VARCHAR

-- Write a query to:
-- 1. Identify customer names appearing more than once.
-- 2. Display each duplicate customer name.
-- 3. Count how many times each name appears.
-- 4. Return only duplicate names.
-- 5. Sort the output by duplicate_count in descending order.

-- Expected Output:
-- customer_name  | duplicate_count
-- Neha Kulkarni  | 3
-- Rahul Sharma   | 2
-- Amit Patil     | 2

-- Write your complete SQL query below.
SELECT customer_name,
	COUNT(*) AS Total_customer_count
FROM customers
GROUP BY customer_name
HAVING COUNT(*)>1;

