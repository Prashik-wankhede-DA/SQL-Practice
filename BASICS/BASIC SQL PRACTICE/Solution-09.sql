-- Problem:
-- Analyse the total transaction volume for each transaction type.

-- Tasks:
-- 1. Display transaction type.
-- 2. Count total transactions for each type.
-- 3. Calculate the total transaction amount using SUM().
-- 4. Calculate the average transaction amount using AVG().
-- 5. Include only transaction types where total transaction amount
--    exceeds 10,000,000,000.
-- 6. Sort by total transaction amount in descending order.

-- Required columns:
-- type
-- total_transactions
-- total_amount
-- average_amount

-- Write your SQL query below:
SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount
FROM transactions
GROUP BY type
HAVING SUM(amount) > 10000000000
ORDER BY total_amount DESC;
