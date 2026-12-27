-- QUESTION 32
-- Topic: Single CTE using WITH clause

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to identify
-- transaction types with significant transaction volume.

-- YOUR TASK:
-- 1. Create a CTE named transaction_summary.
-- 2. Display transaction type.
-- 3. Calculate total number of transactions.
-- 4. Calculate total transaction amount.
-- 5. Calculate average transaction amount.
-- 6. From the CTE, display only transaction types
--    having more than 100000 transactions.

-- REQUIREMENTS:
-- - Use WITH clause.
-- - Use COUNT(), SUM(), AVG().
-- - Use GROUP BY inside the CTE.
-- - Use WHERE outside the CTE.
-- - Sort by total_amount in descending order.

-- OUTPUT COLUMNS:
-- type
-- total_transactions
-- total_amount
-- average_amount

-- Write your SQL query below:


WITH transaction_summary AS(
	SELECT type,
	COUNT(*) AS total_transactions,
	SUM(amount) AS total_amount,
	AVG(amount) AS average_amount
	FROM transactions
	GROUP BY type
)
SELECT *
FROM transaction_summary
WHERE total_transactions>100000
ORDER BY total_amount DESC
LIMIT 100;
