
-- QUESTION 8
-- Topic: WHERE vs HAVING

-- Problem:
-- Identify transaction types where:
-- 1. Individual transaction amount is greater than 10000.
-- 2. Group transactions by type.
-- 3. Count transactions in each group.
-- 4. Calculate average transaction amount.
-- 5. Display only groups having more than 50000 qualifying transactions.
-- 6. Sort by average transaction amount DESC.

-- Required columns:
-- type
-- total_transactions
-- average_amount

-- Write your SQL query below:


SELECT
    type,
    COUNT(*) AS total_transactions,
    AVG(amount) AS average_amount
FROM transactions
WHERE amount > 10000
GROUP BY type
HAVING COUNT(*) > 50000
ORDER BY average_amount DESC;
