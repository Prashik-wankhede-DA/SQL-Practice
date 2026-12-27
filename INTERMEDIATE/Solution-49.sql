-- SQL_Practise_question_49.sql

-- Topic: String Functions
-- Difficulty: Intermediate

-- Problem:
-- A company stores customer information in a database.
-- The data analytics team wants to standardize customer names
-- and email addresses before generating reports.

-- Table: customers
-- Columns:
-- customer_id (INTEGER)
-- customer_name (VARCHAR)
-- email (VARCHAR)
-- city (VARCHAR)
-- signup_date (DATE)
-- phone (VARCHAR)

-- Example Input:
-- customer_id | customer_name | email           | city
-- 101         | Rahul Sharma  | RAHUL@GMAIL.COM | Mumbai
-- 102         | Priya Patil   | PRIYA@GMAIL.COM | Pune
-- 103         | Amit Verma    | AMIT@GMAIL.COM  | Delhi

-- Write a query to:
-- 1. Display customer_id.
-- 2. Remove leading and trailing spaces from customer_name using TRIM().
-- 3. Convert customer_name into uppercase using UPPER().
-- 4. Convert email addresses into lowercase using LOWER().
-- 5. Extract the first five characters of customer_name using SUBSTRING().
-- 6. Replace spaces in customer_name with underscores using REPLACE().
-- 7. Combine cleaned customer_name and city using CONCAT(), separated by a hyphen.
-- 8. Sort the output by customer_id in ascending order.

-- Expected Output:
-- customer_id | cleaned_name | upper_name  | lower_email     | name_prefix | formatted_name | customer_location
-- 101         | Rahul Sharma | RAHUL SHARMA| rahul@gmail.com | Rahul       | Rahul_Sharma   | Rahul Sharma - Mumbai
-- 102         | Priya Patil  | PRIYA PATIL | priya@gmail.com | Priya       | Priya_Patil    | Priya Patil - Pune
-- 103         | Amit Verma   | AMIT VERMA  | amit@gmail.com  | Amit        | Amit_Verma     | Amit Verma - Delhi

-- Write your complete SQL query below.


SELECT customer_id,
	TRIM(customer_name),
	UPPER(customer_name),
	LOWER(email),
	SUBSTRING(customer_name FROM 1 FOR 5),
	REPLACE(customer_name, ' ','_'),
	CONCAT(customer_name,'-', city)

FROM customers
ORDER BY customer_id ASC
LIMIT 30;

