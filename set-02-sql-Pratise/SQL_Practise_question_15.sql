-- QUESTION 15
-- Topic: Subquery, COUNT(), AVG(), GROUP BY, HAVING
--
-- BUSINESS REQUIREMENT:
-- Identify originators who have performed more transactions
-- than the average number of transactions performed by an originator.
--
-- TASK:
-- 1. Display nameOrig.
-- 2. Display the total number of transactions for each originator.
-- 3. Calculate the average transaction count across all originators.
-- 4. Return originators whose transaction count exceeds that average.
-- 5. Use a subquery.
-- 6. Sort by total_transactions in descending order.
-- 7. Display only the first 50 records.
--
-- REQUIRED COLUMNS:
-- nameOrig
-- total_transactions
--
-- WRITE YOUR QUERY BELOW:
SELECT
    t.nameOrig,
    COUNT(*) AS total_transactions
FROM transactions AS t
GROUP BY t.nameOrig
HAVING COUNT(*) > (
    SELECT AVG(originator_count)
    FROM (
        SELECT COUNT(*) AS originator_count
        FROM transactions AS s
        GROUP BY s.nameOrig
    ) AS originator_totals
)
ORDER BY total_transactions DESC
LIMIT 5;
