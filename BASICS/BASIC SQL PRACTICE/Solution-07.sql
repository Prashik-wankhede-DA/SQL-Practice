-- QUESTION 7
-- Topic: GROUP BY + COUNT() + HAVING + ORDER BY

-- Problem:
-- Analyse transaction distribution by transaction type.

-- Tasks:
-- 1. Display transaction type.
-- 2. Count the total transactions for each type.
-- 3. Calculate the average transaction amount for each type.
-- 4. Calculate the maximum transaction amount for each type.
-- 5. Include only transaction types having more than 10,000 transactions.
-- 6. Sort by total transaction count in descending order.

-- Required columns:
-- type
-- total_transactions
-- average_amount
-- maximum_amount

-- Write your SQL query below:

SELECT
    type,
    COUNT(*) AS total_transactions,
	AVG(amount) as average_amount,
	MAX(amount) as maximum_amount
FROM transactions
GROUP BY type
HAVING COUNT(*)>10000
ORDER BY total_transactions DESC;
