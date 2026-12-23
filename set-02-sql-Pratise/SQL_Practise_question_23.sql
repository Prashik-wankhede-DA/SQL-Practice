-- QUESTION 23
-- Topic: Window Functions - RANK()
-- Difficulty: Intermediate
--
-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to compare
-- transaction activity across different transaction types.
--
-- YOUR TASK:
-- 1. Display each transaction type.
-- 2. Calculate the total number of transactions per type.
-- 3. Calculate the total transaction amount per type.
-- 4. Rank transaction types based on total transaction
--    amount in descending order.
-- 5. Display the highest transaction amount type first.
--
-- INTERVIEW CONSTRAINT:
-- You must use the RANK() window function.
--
-- EXPECTED OUTPUT:
-- type       | total_transactions | total_amount | type_rank
-- -----------|--------------------|--------------|----------
-- TRANSFER   | ...                | ...          | 1
-- CASH_OUT   | ...                | ...          | 2
-- CASH_IN    | ...                | ...          | 3
--
-- DATABASE: banking_analytics
-- TABLE: transactions
--
-- WRITE YOUR QUERY BELOW:

SELECT type,
	COUNT (*) AS total_transactions,
	SUM(amount)AS total_amount,
	RANK() OVER (ORDER BY SUM(amount) DESC) AS type_rank

FROM transactions 
GROUP BY type
LIMIT 50;
