
-- QUESTION 22
-- Topic: Correlated Subquery - NOT EXISTS
-- Difficulty: Intermediate
--
-- BUSINESS REQUIREMENT:
-- Fraud analysts want to identify originator accounts
-- that have never performed a CASH_OUT transaction.
--
-- YOUR TASK:
-- 1. Display the originator account (nameOrig).
-- 2. Identify accounts that have zero CASH_OUT transactions.
-- 3. Display each originator only once.
-- 4. Sort originator accounts in ascending order.
-- 5. Return only the top 50 accounts.
--
-- INTERVIEW CONSTRAINT:
-- Solve using a CORRELATED SUBQUERY with NOT EXISTS.
--
-- EXPECTED OUTPUT:
-- nameOrig
-- ---------------
-- C123456789
-- C987654321
--
-- (Illustrative output.)
--
-- DATABASE: banking_analytics
-- TABLE: transactions
--
-- WRITE YOUR QUERY BELOW:



SELECT t.nameOrig
FROM transactions AS t
WHERE NOT EXISTS(
	SELECT s.nameOrig
	FROM transactions  AS s
	WHERE s.type='CASH_OUT'
	AND s.nameOrig=t.nameOrig
)
GROUP BY t.nameOrig
ORDER BY t.nameOrig ASC
LIMIT 50
