
-- QUESTION 4
-- Topic: IN, NOT IN

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to analyse
-- transactions involving specific transaction categories.

-- TASK:
-- 1. Display step, type, amount and nameOrig.
-- 2. Include only CASH_OUT, TRANSFER and DEBIT transactions.
-- 3. Exclude transactions where amount is below 10000.
-- 4. Sort by transaction type alphabetically.
-- 5. Within each type, sort amount from highest to lowest.
-- 6. Display only 30 records.

-- EXPECTED OUTPUT:
-- Columns: step, type, amount, nameOrig
-- Maximum records: 30
-- Allowed types: CASH_OUT, TRANSFER, DEBIT

-- WRITE YOUR QUERY BELOW:
SELECT step, type, amount, nameOrig
FROM transactions
WHERE type IN ('CASH_OUT', 'TRANSFER', 'DEBIT')
AND type NOT IN ('CASH_IN', 'PAYMENT')
AND amount >= 10000
ORDER BY type ASC, amount DESC
LIMIT 30;
