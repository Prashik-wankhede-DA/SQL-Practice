-- QUESTION 29
-- Topic: AVG() OVER() + PARTITION BY

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to calculate
-- the average transaction amount for each origin account.

-- YOUR TASK:
-- 1. Display nameOrig.
-- 2. Display transaction step.
-- 3. Display transaction amount.
-- 4. Calculate the average transaction amount
--    for each origin account.
-- 5. Display the average alongside every transaction.

-- INTERVIEW CONSTRAINT:
-- You must use AVG() OVER() with PARTITION BY.

-- DATABASE: banking_analytics
-- TABLE: transactions

-- WRITE YOUR QUERY BELOW
SELECT
    nameOrig,
    step,
    amount,
    AVG(amount) OVER (
        PARTITION BY nameOrig
    ) AS average_amount
FROM transactions;
