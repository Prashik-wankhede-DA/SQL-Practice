
-- QUESTION 11
-- Topic: Scalar Subquery, AVG(), WHERE

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to identify transactions
-- whose amounts are higher than the overall average transaction amount.

-- TASK:
-- 1. Display step, type, amount, nameOrig and nameDest.
-- 2. Find the average transaction amount using a subquery.
-- 3. Display only transactions with an amount greater than that average.
-- 4. Sort transactions by amount in descending order.
-- 5. Display only the first 50 records.

-- REQUIRED COLUMNS:
-- step
-- type
-- amount
-- nameOrig
-- nameDest

-- WRITE YOUR QUERY BELOW:
SELECT step,type,amount,nameOrig,nameDest
FROM transactions
WHERE AMOUNT>(
	SELECT AVG(amount)
	FROM transactions
	)
ORDER BY amount DESC
LIMIT 50;
