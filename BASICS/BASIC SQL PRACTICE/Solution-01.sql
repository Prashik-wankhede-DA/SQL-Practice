-- QUESTION 1
-- Display the following columns:
-- step, type, amount, nameOrig, nameDest
--
-- Conditions:
-- 1. Amount must be greater than 100000.
-- 2. Sort by amount in descending order.
-- 3. Display only 20 records.

-- WRITE YOUR QUERY BELOW:

SELECT step,type,amount,nameOrig, nameDest
FROM transactions
WHERE amount > 100000
ORDER BY amount DESC
LIMIT 20;
