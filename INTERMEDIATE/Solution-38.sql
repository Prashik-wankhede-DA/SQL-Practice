-- QUESTION 38
-- Topic: NTILE() + Multiple CTEs + Aggregation
--
-- BUSINESS SCENARIO:
-- A banking analytics team wants to identify
-- high-value customers based on their transaction
-- behaviour.
--
-- The team wants to segment customers into
-- four spending groups and analyse their activity.
--
-- TABLE: transactions
--
-- COLUMNS:
-- nameOrig, type, amount, step
--
-- YOUR TASK:
-- 1. Calculate total transaction amount for each customer.
-- 2. Calculate the total number of transactions
--    made by each customer.
-- 3. Calculate the average transaction amount
--    for each customer.
-- 4. Use NTILE(4) to divide all customers into
--    four equal-sized groups.
-- 5. Rank customers based on total transaction
--    amount in descending order inside NTILE().
-- 6. Name the calculated column customer_quartile.
-- 7. Return customers belonging to quartile 1 only.
-- 8. Display:
--    nameOrig,
--    total_transaction_amount,
--    total_transactions,
--    average_transaction_amount,
--    customer_quartile.
-- 9. Sort the final output by
--    total_transaction_amount DESC.
--
-- REQUIREMENTS:
-- - Use GROUP BY.
-- - Use SUM(), COUNT(), AVG().
-- - Use NTILE(4).
-- - Use at least one CTE.
-- - Use a Subquery or CTE for filtering NTILE().
-- - Do not use RANK().
-- - Do not use ROW_NUMBER().
-- - Do not use LIMIT to simulate quartiles.

WITH customer_transactions AS (
    SELECT
        nameOrig,
        SUM(amount) AS total_transaction_amount,
        COUNT(*) AS total_transactions,
        AVG(amount) AS average_transaction_amount
    FROM transactions
    GROUP BY nameOrig
),
customer_segment AS (
    SELECT
        nameOrig,
        total_transaction_amount,
        total_transactions,
        average_transaction_amount,
        NTILE(4) OVER (
            ORDER BY total_transaction_amount DESC
        ) AS customer_quartile
    FROM customer_transactions
)
SELECT *
FROM customer_segment
WHERE customer_quartile=1
ORDER BY average_transaction_amount DESC
