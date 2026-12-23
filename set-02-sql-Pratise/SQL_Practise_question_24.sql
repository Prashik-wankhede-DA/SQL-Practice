 -- QUESTION 24
-- Topic: Window Functions - ROW_NUMBER()
-- Difficulty: Intermediate
--
-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to identify
-- the highest-value transaction within each transaction type.
--
-- YOUR TASK:
-- 1. Display transaction type.
-- 2. Display transaction amount.
-- 3. Display the origin account (nameOrig).
-- 4. Assign a row number to each transaction type.
-- 5. Within each type, the highest amount must receive row number 1.
--
-- INTERVIEW CONSTRAINT:
-- You must use ROW_NUMBER() with PARTITION BY.
--
-- EXPECTED OUTPUT:
-- type       | amount       | nameOrig    | row_num
-- -----------|--------------|-------------|--------
-- CASH_OUT   | highest      | ...         | 1
-- CASH_OUT   | second       | ...         | 2
-- TRANSFER   | highest      | ...         | 1
-- TRANSFER   | second       | ...         | 2
--
-- DATABASE: banking_analytics
-- TABLE: transactions
--
-- WRITE YOUR QUERY BELOW:
SELECT *
FROM (
    SELECT
        type,
        amount,
        nameOrig,
        ROW_NUMBER() OVER (
            PARTITION BY type
            ORDER BY amount DESC
        ) AS row_num
    FROM transactions
) AS ranked_transactions
WHERE row_num = 1;
