
-- QUESTION 2
-- Topic: DISTINCT, ORDER BY

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to identify all unique
-- transaction types available in the database.

-- TASK:
-- 1. Display only the type column.
-- 2. Remove duplicate transaction types.
-- 3. Sort the results alphabetically in ascending order.

-- EXPECTED OUTPUT:
-- CASH_IN
-- CASH_OUT
-- DEBIT
-- PAYMENT
-- TRANSFER

-- WRITE YOUR QUERY BELOW:

SELECT DISTINCT type
FROM transactions
ORDER BY type ASC

