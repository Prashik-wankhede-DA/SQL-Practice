
-- QUESTION 42
-- Topic: Aggregate Functions + GROUP BY + HAVING + ORDER BY

-- BUSINESS SCENARIO:
-- A banking analytics team wants to evaluate transaction
-- activity across different transaction types.
-- The team needs to identify transaction types with
-- significant transaction volume and monetary value.

-- TABLE: transactions

-- COLUMNS:
-- step, type, amount, nameOrig, nameDest,
-- oldbalanceOrg, newbalanceOrig,
-- oldbalanceDest, newbalanceDest

-- YOUR TASK:
-- 1. Calculate the total number of transactions for each type.
-- 2. Calculate the total transaction amount for each type.
-- 3. Calculate the average transaction amount for each type.
-- 4. Calculate the maximum transaction amount for each type.
-- 5. Include only transaction types having:
--    a. More than 50,000 transactions.
--    b. A total transaction amount greater than 1,000,000,000.
-- 6. Sort by total transaction amount DESC.
-- 7. Return the top 3 transaction types.

-- REQUIREMENTS:
-- Use COUNT().
-- Use SUM().
-- Use AVG().
-- Use MAX().
-- Use GROUP BY.
-- Use HAVING.
-- Use ORDER BY.
-- Use LIMIT.

-- Write your complete SQL query below.
SELECT
    type,
    COUNT(*) AS total_transaction,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount,
    MAX(amount) AS maximum_amount
FROM transactions
GROUP BY type
HAVING COUNT(*) > 50000
   AND SUM(amount) > 1000000000
ORDER BY total_amount DESC
LIMIT 3;
