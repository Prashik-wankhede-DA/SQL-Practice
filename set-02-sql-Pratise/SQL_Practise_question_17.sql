-- QUESTION 17
-- Topic: Scalar Subquery, MAX(), WHERE
--
-- BUSINESS REQUIREMENT:
-- Identify transactions whose amount is equal to
-- the highest transaction amount in the entire database.
--
-- TASK:
-- 1. Display step, type, amount, nameOrig and nameDest.
-- 2. Find the highest transaction amount using MAX()
--    inside a scalar subquery.
-- 3. Return transactions matching that maximum amount.
-- 4. Sort amount in descending order.
-- 5. Display only the first 50 records.
--
-- REQUIRED COLUMNS:
-- step
-- type
-- amount
-- nameOrig
-- nameDest
--
-- WRITE YOUR QUERY BELOW:
SELECT 
	t.step,
	t.amount,
	t.type,
	t.nameOrig,
	t.nameDest
FROM transactions AS t
WHERE t.amount=(
	SELECT MAX(s.amount)
	FROM transactions AS s
)
ORDER BY t.amount DESC
LIMIT 50;
