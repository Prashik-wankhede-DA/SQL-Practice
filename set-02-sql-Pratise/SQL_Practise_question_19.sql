-- QUESTION 19
-- Topic: Multiple-Row Subquery, NOT IN, DISTINCT
--
-- BUSINESS REQUIREMENT:
-- Identify originators who have never performed
-- a CASH_OUT transaction.
--
-- TASK:
-- 1. Display nameOrig.
-- 2. Use a subquery to identify originators who
--    performed CASH_OUT transactions.
-- 3. Use NOT IN in the outer query.
-- 4. Avoid duplicate originator names.
-- 5. Sort nameOrig alphabetically.
-- 6. Display only the first 50 records.
--
-- REQUIRED COLUMNS:
-- nameOrig
--
-- WRITE YOUR QUERY BELOW:
SELECT DISTINCT t.nameOrig
FROM transactions AS t
WHERE t.nameOrig NOT IN (
    SELECT s.nameOrig
    FROM transactions AS s
    WHERE s.type = 'CASH_OUT'
)
ORDER BY t.nameOrig ASC
LIMIT 50;
