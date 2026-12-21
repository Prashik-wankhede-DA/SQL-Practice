-- QUESTION 5
-- Topic: AND, OR, Parentheses, ORDER BY, LIMIT

-- Task:
-- 1. Select step, type, amount, nameOrig, nameDest.
-- 2. Keep transactions where type is CASH_OUT OR TRANSFER.
-- 3. Amount must be >= 50000.
-- 4. Sort amount in descending order.
-- 5. Display only the first 50 records.

-- Write your SQL query below:

SELECT step, type, amount, nameOrig, nameDest
FROM transactions
WHERE amount >= 50000
  AND type IN ('CASH_OUT', 'TRANSFER')
ORDER BY amount DESC
LIMIT 50;
