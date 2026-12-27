-- SQL_Practise_question_45.sql

-- Topic: CASE WHEN + Conditional Aggregation + GROUP BY + HAVING

-- Business Scenario:
-- A banking analytics team wants to evaluate transaction behaviour
-- across different transaction types and identify high-value activity.

-- Write a query to:
-- 1. Group transactions by transaction type.
-- 2. Calculate the total number of transactions per type.
-- 3. Calculate the total transaction amount per type.
-- 4. Use CASE WHEN to count transactions where amount is greater than 100000.
-- 5. Calculate the total amount of transactions where amount is greater than 100000.
-- 6. Calculate the percentage of high-value transactions within each type.
-- 7. Display only transaction types having more than 10000 transactions.
-- 8. Sort by total high-value transaction amount in descending order.
-- 9. Return the top 5 transaction types.

-- Expected output:
-- type
-- total_transactions
-- total_amount
-- high_value_transactions
-- high_value_amount
-- high_value_percentage

-- Write your complete SQL query below.
-- SQL_Practise_question_45.sql

SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount,

    SUM(
        CASE
            WHEN amount > 100000 THEN 1
            ELSE 0
        END
    ) AS high_value_transactions,

    SUM(
        CASE
            WHEN amount > 100000 THEN amount
            ELSE 0
        END
    ) AS high_value_amount,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN amount > 100000 THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS high_value_percentage

FROM transactions

GROUP BY type

HAVING COUNT(*) > 10000

ORDER BY high_value_amount DESC

LIMIT 5;
