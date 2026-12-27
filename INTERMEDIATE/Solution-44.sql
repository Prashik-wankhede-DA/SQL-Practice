-- SQL_Practise_question_44.sql

-- Topic: UNION ALL + Subquery + GROUP BY

-- Business Scenario:
-- A bank wants to identify accounts with the highest overall
-- transaction activity by analysing incoming and outgoing transactions.

-- Write a query to:
-- 1. Extract sender account IDs and transaction amounts.
-- 2. Extract receiver account IDs and transaction amounts.
-- 3. Combine both datasets using UNION ALL.
-- 4. Use a subquery to create one unified account activity dataset.
-- 5. Calculate total appearances and total transaction amount per account.
-- 6. Filter accounts having more than 100 appearances.
-- 7. Sort by total appearances in descending order.
-- 8. Return the top 20 accounts.

-- Expected output:
-- account_id
-- total_appearances
-- total_amount

-- Write your complete SQL query below
-- SQL_Practise_question_44.sql

SELECT
    account_id,
    COUNT(*) AS total_appearances,
    SUM(amount) AS total_amount
FROM (
    SELECT
        nameOrig AS account_id,
        amount
    FROM transactions

    UNION ALL

    SELECT
        nameDest AS account_id,
        amount
    FROM transactions
) AS account_activity

GROUP BY account_id
HAVING COUNT(*) > 100
ORDER BY total_appearances DESC
LIMIT 20;
