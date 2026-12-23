
-- QUESTION 12
-- Topic: Correlated Subquery, AVG(), Table Aliases

-- BUSINESS REQUIREMENT:
-- Identify transactions whose amount is greater than
-- the average amount of their own transaction type.

-- TASK:
-- 1. Display step, type, amount, nameOrig and nameDest.
-- 2. Compare each transaction against the average amount
--    of its corresponding transaction type.
-- 3. Use a correlated subquery.
-- 4. Sort by amount in descending order.
-- 5. Display only the first 50 records.

-- REQUIRED COLUMNS:
-- step
-- type
-- amount
-- nameOrig
-- nameDest

-- WRITE YOUR QUERY BELOW:

SELECT
    t.step,
    t.type,
    t.amount,
    t.nameOrig,
    t.nameDest
FROM transactions AS t
WHERE t.amount > (
    SELECT AVG(s.amount)
    FROM transactions AS s
    WHERE s.type = t.type
)
ORDER BY t.amount DESC
LIMIT 50;
