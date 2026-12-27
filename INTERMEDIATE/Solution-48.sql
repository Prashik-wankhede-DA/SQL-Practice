-- SQL_Practise_question_48.sql

-- Topic: Date Arithmetic + INTERVAL + Date Difference

-- Table: orders
-- Columns: order_id, customer_id, order_date,
--          order_amount, order_status, coupon_code

-- Business Scenario:
-- An e-commerce company wants to analyse customer order
-- timelines and identify recent orders.

-- Write a query to:
-- 1. Display each order_id and order_date.
-- 2. Calculate the expected delivery date by adding 7 days.
-- 3. Calculate the date 30 days before each order.
-- 4. Calculate the number of days between order_date
--    and the current date.
-- 5. Identify orders placed within the last 90 days.
-- 6. Sort by order_date in descending order.
-- 7. Return the top 20 records.

-- Expected output:
-- order_id
-- order_date
-- expected_delivery_date
-- date_30_days_before
-- days_since_order

-- Write your complete SQL query below.
SELECT order_id,
	customer_id,	
	order_date,
	order_amount,	
	order_status,
	coupon_code,
	order_date + INTERVAL '7 days' AS expected_delivery_date,
	order_date - INTERVAL '30 days' AS date_30_days_before,
	CURRENT_DATE-order_date AS number_of_days
FROM orders
WHERE  order_date <=CURRENT_DATE
ORDER BY order_date DESC
LIMIT 20;
