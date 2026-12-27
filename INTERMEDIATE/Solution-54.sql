-- SQL_Practise_question_54.sql

-- Topic: EXPLAIN & EXPLAIN ANALYZE
-- Difficulty: Intermediate–Advanced

-- Business Scenario:
-- An e-commerce company has thousands of customer orders.
-- The analytics team wants to evaluate query execution plans
-- and identify how PostgreSQL retrieves records.

-- Table: orders
-- Columns:
-- order_id      | INTEGER
-- customer_id   | INTEGER
-- order_date    | DATE
-- order_amount  | NUMERIC
-- order_status  | VARCHAR
-- coupon_code   | VARCHAR

-- Write SQL queries to:

-- 1. Use EXPLAIN to display the execution plan for a query
--    that retrieves all orders for customer_id = 105.

-- 2. Use EXPLAIN ANALYZE to execute the same query
--    and display its actual execution statistics.

-- 3. Use EXPLAIN ANALYZE to examine a query that retrieves
--    orders where order_status = 'COMPLETED'.

-- 4. Use EXPLAIN ANALYZE to examine a query that calculates
--    total order_amount grouped by order_status.

-- 5. Compare the execution plans of the queries from
--    requirements 2 and 3.

-- 6. Identify whether PostgreSQL uses Seq Scan, Index Scan,
--    or another scan method in each execution plan.

-- Expected Learning:
-- Understand estimated cost, actual execution time,
-- rows processed, sequential scans and index scans.

-- Write your complete SQL queries below.



-- SQL_Practise_question_54.sql

EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 105;


EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 105;
EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE order_status = 'COMPLETED';


EXPLAIN ANALYZE
SELECT
    order_status,
    COUNT(*) AS total_orders,
    SUM(order_amount) AS total_order_amount
FROM orders
GROUP BY order_status;



EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 105;

EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE order_status = 'COMPLETED';



EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT *
FROM orders
WHERE customer_id = 105;
