-- QUESTION 6
-- Topic: IN, NOT IN, AND, OR, BETWEEN

-- Task:
-- 1. Select step, type, amount, nameOrig, nameDest.
-- 2. Include only transaction types:
--    CASH_OUT, CASH_IN, TRANSFER.
-- 3. Exclude transactions where amount is between 10000 and 50000.
-- 4. Keep only transactions where step is greater than 100.
-- 5. Sort by step in ascending order.
-- 6. Display only 100 records.

-- Write your SQL query below:
SELECT step, type, amount, nameOrig, nameDest
FROM transactions
WHERE type IN ('CASH_OUT', 'CASH_IN', 'TRANSFER')
AND step > 100
AND amount NOT BETWEEN 10000 AND 50000
ORDER BY step ASC
LIMIT 100;
