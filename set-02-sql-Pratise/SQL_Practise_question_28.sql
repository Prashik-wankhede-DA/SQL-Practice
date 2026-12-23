-- QUESTION 28
-- Topic: SUM() OVER() + PARTITION BY

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to calculate
-- the cumulative transaction amount for each origin account.

-- YOUR TASK:
-- 1. Display nameOrig.
-- 2. Display transaction step.
-- 3. Display transaction amount.
-- 4. Calculate the cumulative amount for each origin account.
-- 5. The cumulative amount must increase in step order.
-- 6. Restart the cumulative calculation for every origin account.

-- INTERVIEW CONSTRAINT:
-- You must use SUM() OVER() with PARTITION BY.

-- DATABASE: banking_analytics
-- TABLE: transactions

-- WRITE YOUR QUERY BELOW
SELECT
    nameOrig,
    step,
    amount,
    SUM(amount) OVER (
        ORDER BY step
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM transactions;
