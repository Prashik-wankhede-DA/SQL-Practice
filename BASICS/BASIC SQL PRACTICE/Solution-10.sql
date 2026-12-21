-- Problem:10
-- Analyse transactions and classify them by transaction amount.

-- Tasks:
-- 1. Display transaction type.
-- 2. Classify transactions into three categories:
--    - LOW: amount below 10,000
--    - MEDIUM: amount between 10,000 and 100,000
--    - HIGH: amount above 100,000
-- 3. Count transactions in each category for each type.
-- 4. Calculate the total transaction amount for each category.
-- 5. Sort by transaction type ASC.

-- Required columns:
-- type
-- amount_category
-- total_transactions
-- total_amount

-- Write your SQL query below.
SELECT
    type,
    CASE
        WHEN amount < 10000 THEN 'LOW'
        WHEN amount BETWEEN 10000 AND 100000 THEN 'MEDIUM'
        WHEN amount > 100000 THEN 'HIGH'
    END AS amount_category,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY
    type,
    CASE
        WHEN amount < 10000 THEN 'LOW'
        WHEN amount BETWEEN 10000 AND 100000 THEN 'MEDIUM'
        WHEN amount > 100000 THEN 'HIGH'
    END
ORDER BY type ASC;
