
-- QUESTION 43
-- Topic: INNER JOIN + LEFT JOIN + GROUP BY + Aggregation

-- BUSINESS SCENARIO:
-- A banking analytics team wants to analyse customer
-- transaction activity and identify customers who
-- have conducted high-value transactions.

-- TABLE 1: transactions
-- COLUMNS: nameOrig, nameDest, type, amount, step

-- TABLE 2: account_summary
-- COLUMNS: account_id, account_holder, account_type, branch

-- YOUR TASK:
-- 1. Join transactions with account_summary using
--    the origin account ID and nameOrig.
-- 2. Display each account holder and account type.
-- 3. Calculate the total number of transactions
--    made by each account holder.
-- 4. Calculate the total transaction amount
--    for each account holder.
-- 5. Calculate the average transaction amount
--    for each account holder.
-- 6. Include only account holders whose total
--    transaction amount exceeds 500,000.
-- 7. Sort by total transaction amount DESC.
-- 8. Return the top 10 account holders.

-- REQUIREMENTS:
-- Use INNER JOIN.
-- Use ON.
-- Use COUNT().
-- Use SUM().
-- Use AVG().
-- Use GROUP BY.
-- Use HAVING.
-- Use ORDER BY.
-- Use LIMIT 10.

SELECT
    a.account_id,
    a.account_holder,
    COUNT(*) AS total_transactions,
    SUM(t.amount) AS total_amount,
    AVG(t.amount) AS average_amount
FROM transactions AS t
INNER JOIN account_summary AS a
    ON t.nameOrig = a.account_id
GROUP BY a.account_holder, a.account_id
HAVING SUM(t.amount) > 500000
ORDER BY total_amount DESC
LIMIT 10;
