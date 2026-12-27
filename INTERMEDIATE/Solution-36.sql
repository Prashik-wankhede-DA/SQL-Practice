
-- QUESTION 36
-- Topic: NTILE(4) + PARTITION BY

-- BUSINESS SCENARIO:
-- A banking analytics team wants to segment
-- customers based on their total transaction amount.

-- TABLE: transactions

-- YOUR TASK:
-- 1. Calculate total transaction amount for each nameOrig.
-- 2. Divide all customers into 4 equal-sized groups using NTILE(4).
-- 3. Rank customers based on total transaction amount DESC.
-- 4. Display:
--    nameOrig
--    total_transaction_amount
--    customer_quartile
-- 5. Return only customers belonging to quartile 1.
-- 6. Display the highest-spending customers first.

-- REQUIREMENTS:
-- Use GROUP BY.
-- Use SUM(amount).
-- Use NTILE(4).
-- Use a CTE or Subquery.
-- Do not use RANK() or ROW_NUMBER().

-- Write your SQL query below:
WITH customer_total AS (
    SELECT
        nameOrig,
        SUM(amount) AS total_transaction_amount
    FROM transactions
    GROUP BY nameOrig
),
customer_segment AS (
    SELECT
        nameOrig,
        total_transaction_amount,
        NTILE(4) OVER (
            ORDER BY total_transaction_amount DESC
        ) AS customer_quartile
    FROM customer_total
)
SELECT
    nameOrig,
    total_transaction_amount,
    customer_quartile
FROM customer_segment
WHERE customer_quartile = 1
ORDER BY total_transaction_amount DESC;
