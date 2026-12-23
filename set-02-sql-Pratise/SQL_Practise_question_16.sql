-- QUESTION 16
-- Topic: Scalar Subquery, AVG(), WHERE
--
-- BUSINESS REQUIREMENT:
-- Identify transactions whose amount is greater than
-- the average amount of all transactions.
--
-- TASK:
-- 1. Display step, type, amount, nameOrig and nameDest.
-- 2. Calculate the overall average transaction amount
--    using a scalar subquery.
-- 3. Display only transactions with an amount greater
--    than the overall average.
-- 4. Sort amount in descending order.
-- 5. Display the first 50 records.
--
-- REQUIRED COLUMNS:
-- step
-- type
-- amount
-- nameOrig
-- nameDest
--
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
)
ORDER BY t.amount DESC
LIMIT 50;
