-- SQL_Practise_question_52.sql

-- Topic: Views + Materialized Views
-- Difficulty: Intermediate

-- Problem:
-- An e-commerce analytics team wants to create reusable reports
-- containing customer-wise order statistics.
-- The team wants to avoid writing the same aggregation query repeatedly.

-- Table: customers

-- Columns:
-- customer_id   | INTEGER
-- customer_name | VARCHAR
-- email         | VARCHAR
-- city          | VARCHAR
-- signup_date   | DATE
-- phone         | VARCHAR

-- Table: orders

-- Columns:
-- order_id     | INTEGER
-- customer_id  | INTEGER
-- order_date   | DATE
-- order_amount | NUMERIC
-- order_status | VARCHAR
-- coupon_code  | VARCHAR

-- Write SQL queries to:

-- 1. Create a VIEW named customer_order_summary.
-- 2. Display customer_id and customer_name.
-- 3. Calculate the total number of orders for each customer.
-- 4. Calculate the total order amount for each customer.
-- 5. Calculate the average order amount for each customer.
-- 6. Include customers who have not placed any orders.
-- 7. Retrieve all records from the created VIEW.
-- 8. Create a MATERIALIZED VIEW named customer_order_materialized
--    using the same aggregation logic.
-- 9. Retrieve all records from the MATERIALIZED VIEW.
-- 10. Refresh the MATERIALIZED VIEW using REFRESH MATERIALIZED VIEW.

-- Expected Output:
-- customer_id
-- customer_name
-- total_orders
-- total_order_amount
-- average_order_amount

-- Write your complete SQL queries below.
CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.order_amount), 0) AS total_order_amount,
    AVG(o.order_amount) AS average_order_amount
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;


SELECT *
FROM customer_order_summary
ORDER BY customer_id;

CREATE MATERIALIZED VIEW customer_order_materialized AS
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.order_amount), 0) AS total_order_amount,
    AVG(o.order_amount) AS average_order_amount
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;
