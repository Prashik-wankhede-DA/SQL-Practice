-- SQL_Practise_question_46.sql

-- Topic: NULL Handling + COALESCE + COUNT + GROUP BY + HAVING

-- Business Scenario:
-- A banking analytics team wants to analyse missing account
-- balance information across different transaction types.

-- Write a query to:
-- 1. Group transactions by transaction type.
-- 2. Calculate the total number of transactions per type.
-- 3. Count transactions where oldbalanceOrg contains NULL.
-- 4. Calculate the average oldbalanceOrg.
-- 5. Calculate the total oldbalanceOrg by treating NULL values as 0.
-- 6. Display only transaction types having more than 10000 transactions.
-- 7. Sort by total original balance in descending order.
-- 8. Return the top 5 transaction types.

-- Expected output:
-- type
-- total_transactions
-- missing_balance_records
-- average_original_balance
-- total_original_balance

-- Write your complete SQL query below.

SELECT type,
	COUNT(*) AS total_transactions,
	COUNT(CASE WHEN oldbalanceOrg IS NULL THEN 1 END) AS Missing_transactions,
	AVG(oldbalanceOrg) AS average_original_balance,
	SUM(COALESCE(oldbalanceOrg, 0)) AS total_original_balance
FROM transactions
GROUP BY type
HAVING COUNT(*) >10000
ORDER BY total_original_balance DESC
LIMIT 5;

