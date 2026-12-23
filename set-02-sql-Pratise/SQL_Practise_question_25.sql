-- QUESTION 25
-- Topic: DENSE_RANK() + PARTITION BY
--
-- YOUR TASK:
-- 1. Display transaction type.
-- 2. Display transaction amount.
-- 3. Display origin account (nameOrig).
-- 4. Assign a rank to each transaction within its type.
-- 5. Highest amount must receive rank 1.
-- 6. Display only the top 3 ranks for each transaction type.
--
-- INTERVIEW CONSTRAINT:
-- You must use DENSE_RANK() with PARTITION BY.
--
-- DATABASE: banking_analytics
-- TABLE: transactions
--
-- WRITE YOUR QUERY BELOW:

SELECT *
FROM (
    SELECT
        type,
        amount,
        nameOrig,
        DENSE_RANK() OVER (
            PARTITION BY type
            ORDER BY amount DESC
        ) AS row_num
    FROM transactions
) AS ranked_transactions
WHERE row_num <= 3;
