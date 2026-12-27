-- QUESTION 39
-- Topic: NTILE(4) + PARTITION BY + Conditional Aggregation
--
-- BUSINESS SCENARIO:
-- A banking analytics team wants to compare
-- transaction values across different transaction types.
--
-- The team wants to divide transactions into four
-- value-based groups separately for each transaction type
-- and calculate the total amount in each quartile.
--
-- TABLE: transactions
--
-- COLUMNS:
-- nameOrig, type, amount, step
--
-- YOUR TASK:
-- 1. Display transaction type and transaction amount.
-- 2. Divide transactions into 4 groups using NTILE(4).
-- 3. Use PARTITION BY type.
-- 4. Sort transactions by amount DESC inside NTILE().
-- 5. Name the calculated column amount_quartile.
-- 6. Use a CTE to store the quartile results.
-- 7. Calculate the total transaction amount for each
--    transaction type and quartile.
-- 8. Display type, amount_quartile and total_amount.
-- 9. Sort output by type ASC and amount_quartile ASC.
--
-- REQUIREMENTS:
-- - Use NTILE(4).
-- - Use PARTITION BY.
-- - Use SUM(amount).
-- - Use GROUP BY.
-- - Use a CTE.
-- - Do not use RANK() or ROW_NUMBER().

WITH transaction_quartiles AS (
    SELECT
        type,
        nameOrig,
        amount,
        NTILE(4) OVER (
            PARTITION BY type
            ORDER BY amount DESC
        ) AS amount_quartile
    FROM transactions
)
SELECT
    type,
    amount_quartile,
    SUM(amount) AS total_amount
FROM transaction_quartiles
GROUP BY type, amount_quartile
ORDER BY type ASC, amount_quartile ASC;
