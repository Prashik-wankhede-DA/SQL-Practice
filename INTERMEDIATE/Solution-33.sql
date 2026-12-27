-- QUESTION 33
-- Topic: Multiple CTEs using WITH clause

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to compare
-- transaction volume and transaction value across
-- different transaction types.

-- YOUR TASK:
-- 1. Create the first CTE named transaction_summary.
-- 2. Calculate total transactions for each type.
-- 3. Calculate total transaction amount for each type.
-- 4. Create a second CTE named transaction_classification.
-- 5. Classify each transaction type:
--    - More than 300000 transactions: 'High Volume'
--    - More than 100000 transactions: 'Medium Volume'
--    - Otherwise: 'Low Volume'
-- 6. Display type, total_transactions, total_amount,
--    and transaction_category.

-- REQUIREMENTS:
-- - Use two CTEs in the same WITH clause.
-- - The second CTE must use the first CTE.
-- - Use GROUP BY in the first CTE.
-- - Use CASE WHEN in the second CTE.
-- - Sort by total_transactions DESC.

-- Write your SQL query below:
WITH transaction_summary AS(
	SELECT type,
	COUNT(*) AS total_transactions,
	SUM(amount) AS total_amount
	FROM transactions
	GROUP BY type
),

 transaction_classification AS(
	SELECT total_transactions,
		total_amount,
		type,
	CASE 
	WHEN total_transactions>300000 THEN 'High Volume'
	WHEN total_transactions>100000 THEN 'Medium Volume'
	ELSE 'Low  Volume'
	END AS transaction_category
FROM transaction_summary
)
SELECT *
FROM transaction_classification
ORDER BY total_transactions DESC
LIMIT 100;

