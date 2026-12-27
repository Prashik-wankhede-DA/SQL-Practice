
-- QUESTION 40
-- Topic: SELECT + DISTINCT + WHERE + AND/OR + ORDER BY + LIMIT

-- BUSINESS SCENARIO:
-- A banking analytics team wants to investigate
-- high-value transactions and identify transaction patterns
-- across different transaction types.

-- TABLE: transactions
-- COLUMNS: step, type, amount, nameOrig, nameDest,
-- oldbalanceOrg, newbalanceOrig, oldbalanceDest, newbalanceDest

-- YOUR TASK:
-- 1. Identify transactions with an amount greater than 100,000.
-- 2. Include only CASH_OUT, TRANSFER and DEBIT transactions.
-- 3. Exclude transactions where the origin account balance
--    remained unchanged.
-- 4. Display nameOrig, nameDest, type, amount,
--    oldbalanceOrg and newbalanceOrig.
-- 5. Identify distinct transaction types in the filtered dataset.
-- 6. Sort transactions by amount DESC.
-- 7. Return the top 100 records.

-- REQUIREMENTS:
-- Use SELECT.
-- Use DISTINCT appropriately.
-- Use WHERE.
-- Use IN
-- Use AND / OR.
-- Use ORDER BY.
-- Use LIMIT.

-- Write your complete SQL query below.
SELECT DISTINCT
	step,
	type,
	amount,
	nameOrig,
	nameDest
FROM transactions
WHERE type IN('CASH_OUT','TRANSFER','DEBIT')
AND amount>100000
AND oldbalanceOrg <> newbalanceOrig
ORDER BY amount DESC
LIMIT 100;

