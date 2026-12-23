
-- QUESTION 20
-- Interview Type: SQL Technical Interview
-- Domain: Fraud & Risk Analytics
-- Topic: Correlated Subquery, COUNT()
--
-- INTERVIEWER:
-- You are working as a Data Analyst in the Fraud & Risk
-- Analytics team.
--
-- Our risk monitoring team has observed that certain
-- transaction originators perform unusually frequent
-- cash withdrawals.
--
-- We want to identify originators who have performed
-- more than 5 CASH_OUT transactions.
--
-- YOUR TASK:
-- 1. Display the originator's name (nameOrig).
-- 2. Calculate the total number of CASH_OUT transactions
--    performed by each originator.
-- 3. Return only originators with more than 5 CASH_OUT
--    transactions.
-- 4. Sort the results by transaction count in descending order.
-- 5. Return only the top 50 originators.
--
-- INTERVIEW CONSTRAINT:
-- You must solve this problem using a CORRELATED SUBQUERY
-- with COUNT().
--
-- EXPECTED OUTPUT:
-- nameOrig       | total_cash_out
-- ---------------|---------------
-- C123456789     | 18
-- C987654321     | 14
-- C456789123     | 11
--
-- (Illustrative output; actual results depend on the database.)
--
-- DATABASE: banking_analytics
-- TABLE: transactions
--
-- WRITE YOUR QUERY BELOW:

SELECT
    t.nameOrig,
    (
        SELECT COUNT(*)
        FROM transactions AS s
        WHERE s.nameOrig = t.nameOrig
          AND s.type = 'CASH_OUT'
    ) AS total_cash_out
FROM transactions AS t
WHERE t.type = 'CASH_OUT'
GROUP BY t.nameOrig
HAVING (
    SELECT COUNT(*)
    FROM transactions AS s
    WHERE s.nameOrig = t.nameOrig
      AND s.type = 'CASH_OUT'
) > 5
ORDER BY total_cash_out DESC
LIMIT 50;
