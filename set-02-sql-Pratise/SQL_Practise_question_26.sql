-- QUESTION 26
-- Topic: LAG() + PARTITION BY

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to compare
-- consecutive transactions made by each origin account.

-- YOUR TASK:
-- 1. Display nameOrig.
-- 2. Display transaction step.
-- 3. Display transaction amount.
-- 4. Display the previous transaction amount
--    for the same origin account.
-- 5. Calculate the difference between current
--    and previous transaction amount.

-- INTERVIEW CONSTRAINT:
-- You must use LAG().

-- DATABASE: banking_analytics
-- TABLE: transactions

-- WRITE YOUR QUERY BELOW
SELECT
    nameOrig,
    step,
    amount,

    LAG(amount) OVER (
        PARTITION BY nameOrig
        ORDER BY step
    ) AS previous_amount,

    amount - LAG(amount) OVER (
        PARTITION BY nameOrig
        ORDER BY step
    ) AS amount_difference

FROM transactions;
