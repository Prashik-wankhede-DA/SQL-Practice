
-- SQL_Practise_question_47.sql

-- Topic: Date Functions

-- Table: orders
-- Columns: order_id, customer_id, order_amount, order_date

-- Business Scenario:
-- An e-commerce analytics team wants to analyse monthly sales
-- performance and identify the strongest sales months.

-- Write a query to:
-- 1. Extract the year from order_date.
-- 2. Extract the month from order_date.
-- 3. Group orders by month using DATE_TRUNC().
-- 4. Calculate total orders per month.
-- 5. Calculate total order amount per month.
-- 6. Calculate average order amount per month.
-- 7. Display only months having more than 1000 orders.
-- 8. Sort by total order amount in descending order.
-- 9. Return the top 10 months.

-- Expected output:
-- order_year
-- order_month
-- total_orders
-- total_order_amount
-- average_order_amount

-- Write your complete SQL query below.
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(*) AS total_orders,
    SUM(order_amount) AS total_order_amount,
    AVG(order_amount) AS average_order_amount
FROM orders
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY total_order_amount DESC
LIMIT 10;
