-- QUESTION 35
-- Topic: NTILE() + PARTITION BY

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to identify
-- the top 25% highest-value transactions
-- within each transaction type.

-- YOUR TASK:
-- 1. Display nameOrig.
-- 2. Display type.
-- 3. Display amount.
-- 4. Divide transactions into four groups using NTILE().
-- 5. Display the group number as amount_quartile.
-- 6. Return only transactions belonging to the first quartile.

-- REQUIREMENTS:
-- - Use NTILE(4).
-- - Use PARTITION BY type.
-- - Order by amount DESC inside NTILE().
-- - Use a subquery or CTE to filter the first quartile.
-- - Sort final output by type and amount DESC.

-- Write your SQL query below:
SELECT
    nameOrig,
    type,
    amount,
    amount_quartile
FROM (
    SELECT
        nameOrig,
        type,
        amount,
        NTILE(4) OVER (
            PARTITION BY type
            ORDER BY amount DESC
        ) AS amount_quartile
    FROM transactions
) AS ranked_transactions
WHERE amount_quartile = 1
ORDER BY type ASC, amount DESC;
