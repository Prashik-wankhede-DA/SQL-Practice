-- QUESTION 13
-- Topic: Correlated Subquery, EXISTS
--
-- BUSINESS REQUIREMENT:
-- Identify transaction originators who have performed
-- at least one transaction greater than 100000.
--
-- TASK:
-- 1. Display nameOrig.
-- 2. Display the number of qualifying transactions for each originator.
-- 3. Use a correlated subquery with EXISTS.
-- 4. Sort by qualifying transaction count in descending order.
-- 5. Display only the first 50 records.
--
-- REQUIRED COLUMNS:
-- nameOrig
-- qualifying_transactions
--
-- WRITE YOUR QUERY BELOW:




SELECT
    t.nameOrig,
    COUNT(*) AS qualifying_transactions
FROM transactions AS t
WHERE t.amount > 100000
AND EXISTS (
    SELECT 1
    FROM transactions AS s
    WHERE s.nameOrig = t.nameOrig
      AND s.amount > 100000
)
GROUP BY t.nameOrig
ORDER BY qualifying_transactions DESC
LIMIT 50;
