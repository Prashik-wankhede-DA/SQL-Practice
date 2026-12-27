-- QUESTION 30
-- Topic: CASE WHEN with Multiple Conditions
-- Difficulty: Intermediate

-- BUSINESS REQUIREMENT:
-- The banking analytics team wants to classify transactions
-- based on their transaction amount and transaction type.

-- YOUR TASK:
-- 1. Display nameOrig.
-- 2. Display type.
-- 3. Display amount.
-- 4. Create a new column named transaction_category.

-- CLASSIFICATION RULES:
-- 1. If amount >= 1000000, classify as 'High Value'.
-- 2. If amount >= 100000, classify as 'Medium Value'.
-- 3. If amount < 100000, classify as 'Low Value'.
-- 4. If type = 'DEBIT', classify it as 'Debit Transaction'.

-- REQUIREMENTS:
-- - Use CASE WHEN.
-- - Use multiple WHEN conditions.
-- - Use ELSE for any remaining cases.
-- - Do not use GROUP BY.
-- - Sort by amount in descending order.

-- Write your SQL query below:
SELECT
    nameOrig,
    type,
    amount,
    CASE
        WHEN type = 'DEBIT' THEN 'Debit Transaction'
        WHEN amount IS NULL THEN 'Unknown'
        WHEN amount >= 1000000 THEN 'High Value'
        WHEN amount >= 100000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS transaction_category
FROM transactions
ORDER BY amount DESC
LIMIT 50;

