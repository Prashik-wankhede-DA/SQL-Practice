
-- QUESTION 3
-- Topic: WHERE, AND, BETWEEN

-- BUSINESS REQUIREMENT:
-- The banking risk team wants to examine high-value
-- CASH_OUT transactions.

-- TASK:
-- 1. Display step, type, amount, nameOrig and nameDest.
-- 2. Select only CASH_OUT transactions.
-- 3. Filter transactions with amount between 50000 and 200000.
-- 4. Sort by amount in descending order.
-- 5. Display only 25 records.

-- EXPECTED OUTPUT:
-- Columns: step, type, amount, nameOrig, nameDest
-- Maximum records: 25

-- WRITE YOUR QUERY BELOW:


SELECT step,type,amount,nameOrig,nameDest
FROM transactions
WHERE amount BETWEEN 50000 AND 200000 AND (type='CASH_OUT')
ORDER BY amount DESC
LIMIT 25;
