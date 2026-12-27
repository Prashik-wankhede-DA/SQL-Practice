-- QUESTION 37
-- Topic: NTILE() + PARTITION BY + CTE
--
-- BUSINESS SCENARIO:
-- A banking analytics team wants to identify
-- the top 25% highest-value transactions
-- separately for each transaction type.
--
-- TABLE: transactions
--
-- COLUMNS:
-- nameOrig, type, amount, step
--
-- YOUR TASK:
-- 1. Display nameOrig, type and amount.
-- 2. Calculate the average transaction amount
--    for each transaction type using AVG() OVER().
-- 3. Divide transactions into 4 groups using NTILE(4).
-- 4. Use PARTITION BY type.
-- 5. Sort transactions by amount DESC inside NTILE().
-- 6. Name the calculated column amount_quartile.
-- 7. Return only rows where amount_quartile = 1.
-- 8. Sort final output by type ASC and amount DESC.
--
-- REQUIREMENTS:
-- - Use NTILE(4).
-- - Use PARTITION BY.
-- - Use AVG() OVER().
-- - Use a CTE or Subquery.
-- - Do not use GROUP BY.
-- - Do not use RANK() or ROW_NUMBER().
WITH customer_average AS (
    SELECT
        nameOrig,
        type,
        amount,
        AVG(amount) OVER (
            PARTITION BY type
        ) AS average_amount
    FROM transactions
),
customer_segment AS (
    SELECT
        nameOrig,
        type,
        amount,
        average_amount,
        NTILE(4) OVER (
            PARTITION BY type
            ORDER BY amount DESC
        ) AS amount_quartile
    FROM customer_average
)
SELECT
    nameOrig,
    type,
    amount,
    average_amount,
    amount_quartile
FROM customer_segment
WHERE amount_quartile = 1
ORDER BY type ASC, amount DESC;
