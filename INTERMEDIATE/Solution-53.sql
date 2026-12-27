-- SQL_Practise_question_53.sql

-- Topic: Indexes and Index Types
-- Difficulty: Intermediate

-- Business Scenario:
-- An e-commerce analytics team frequently searches orders
-- using customer_id, order_date and order_status.
-- The database contains thousands of orders.
-- The team wants to improve query performance using indexes.

-- Table: orders
-- Columns:
-- order_id      | INTEGER
-- customer_id   | INTEGER
-- order_date    | DATE
-- order_amount  | NUMERIC
-- order_status  | VARCHAR
-- coupon_code   | VARCHAR

-- Write SQL queries to:

-- 1. Create a regular INDEX on customer_id.
-- 2. Create an INDEX on order_date.
-- 3. Create a composite INDEX using customer_id and order_status.
-- 4. Create a UNIQUE INDEX on email in the customers table.
-- 5. Display all indexes associated with the orders table.
-- 6. Drop the index created on order_date.

-- Expected Learning:
-- Understand CREATE INDEX, UNIQUE INDEX, composite indexes,
-- index inspection and DROP INDEX.

-- Write your complete SQL queries below.

CREATE INDEX  idx_orders_customers
	ON orders(customer_id);

CREATE INDEX idx_order_date
	ON orders(order_date);

CREATE INDEX idx_customer_status
	ON orders(customer_id, order_status);

CREATE UNIQUE INDEX idx_customers_emails
	ON  customers(email);

SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'orders';

DROP INDEX idx_order_date;
