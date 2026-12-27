-- QUESTION 31
-- Topic: CASE WHEN + GROUP BY + SUM()
-- Business Scenario: Banking Transaction Analysis

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to analyse
-- transaction amounts based on transaction type.

-- YOUR TASK:
-- 1. Display transaction type.
-- 2. Calculate total transactions.
-- 3. Calculate total transaction amount.
-- 4. Calculate total amount from transactions
--    where amount >= 100000.
-- 5. Calculate total amount from transactions
--    where amount < 100000.
-- 6. Calculate the percentage of high-value
--    transactions against total transaction amount.

-- REQUIREMENTS:
-- - Use CASE WHEN inside aggregate functions.
-- - Use COUNT() and SUM().
-- - Use GROUP BY.
-- - Use appropriate aliases.
-- - Sort by total_amount in descending order.

-- OUTPUT COLUMNS:
-- type
-- total_transactions
-- total_amount
-- high_value_amount
-- low_value_amount
-- high_value_percentage

-- Write your SQL query below:

SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_transactions_amount,
    SUM(CASE WHEN amount >= 100000 THEN amount ELSE 0 END) AS total_high_amount,
    SUM(CASE WHEN amount < 100000 THEN amount ELSE 0 END) AS total_low_amount,
    ROUND(
        100.0 * SUM(CASE WHEN amount >= 100000 THEN amount ELSE 0 END)
        / NULLIF(SUM(amount), 0),
        2
    ) AS high_value_percentage
FROM transactions
GROUP BY type;
