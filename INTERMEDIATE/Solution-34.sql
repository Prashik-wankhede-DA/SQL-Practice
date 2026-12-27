-- QUESTION 34
-- Topic: AVG() OVER() + PARTITION BY + ROWS BETWEEN
-- Difficulty: Intermediate

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to monitor
-- transaction trends for individual origin accounts.

-- YOUR TASK:
-- 1. Display nameOrig.
-- 2. Display step.
-- 3. Display amount.
-- 4. Calculate the average transaction amount
--    using the current transaction and previous
--    2 transactions of the same origin account.
-- 5. Name the calculated column rolling_avg.

-- REQUIREMENTS:
-- - Use AVG() as a window function.
-- - Use PARTITION BY nameOrig.
-- - Order transactions by step.
-- - Use ROWS BETWEEN to define a 3-row window.
-- - Do not use GROUP BY.
-- - Sort by nameOrig and step.

-- Write your SQL query below:

SELECT
	nameOrig,
	step,
	amount,
	AVG(amount) OVER(
	PARTITION BY nameOrig
	ORDER BY step
	ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
)AS rolling_avg
FROM transactions 
ORDER BY nameOrig,step ASC
LIMIT 15;
