-- QUESTION 27
-- Topic: LEAD() + PARTITION BY

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to identify
-- the next transaction made by each origin account.

-- YOUR TASK:
-- 1. Display nameOrig.
-- 2. Display transaction step.
-- 3. Display current transaction amount.
-- 4. Display the next transaction amount
--    for the same origin account.
-- 5. Calculate the difference between the next
--    transaction amount and current transaction amount.

-- INTERVIEW CONSTRAINT:
-- You must use LEAD() with PARTITION BY.

-- DATABASE: banking_analytics
-- TABLE: transactions

-- WRITE YOUR QUERY BELOW:
SELECT
    nameOrig,
    step,
    amount,

    LEAD(amount) OVER (
        PARTITION BY nameOrig
        ORDER BY step
    ) AS next_amount,

    LEAD(amount) OVER (
        PARTITION BY nameOrig
        ORDER BY step
    ) - amount AS amount_difference

FROM transactions;
