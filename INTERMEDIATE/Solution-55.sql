-- SQL_Practise_question_55.sql

-- Topic: Transactions, ACID Properties, COMMIT, ROLLBACK
-- Difficulty: Intermediate–Advanced

-- Business Scenario:
-- A banking application processes money transfers
-- between customer accounts.
-- The company must ensure that money transfers are safe
-- and database records remain consistent.

-- Table: accounts
-- Columns:
-- account_id      | INTEGER
-- customer_name   | VARCHAR
-- balance         | NUMERIC

-- Write SQL queries to:

-- 1. Start a transaction using BEGIN.

-- 2. Deduct 5000 from account_id = 101.

-- 3. Add 5000 to account_id = 102.

-- 4. Display both account balances before committing.

-- 5. Commit the transaction using COMMIT.

-- 6. Start another transaction.

-- 7. Deduct 2000 from account_id = 101.

-- 8. Reverse the transaction using ROLLBACK.

-- 9. Display both account balances after rollback.

-- 10. Explain how atomicity and consistency apply
--     to the banking transaction.

-- Expected Learning:
-- BEGIN, UPDATE, COMMIT, ROLLBACK,
-- Atomicity, Consistency, Isolation, Durability.

-- Write your complete SQL queries begin.
-- TASK 1: Start a transaction

BEGIN;


-- TASK 2: Deduct 5000 from account 101

UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 101;


-- TASK 3: Add 5000 to account 102

UPDATE accounts
SET balance = balance + 5000
WHERE account_id = 102;


-- TASK 4: Display both balances before committing

SELECT account_id, customer_name, balance
FROM accounts
WHERE account_id IN (101, 102)
ORDER BY account_id;


-- TASK 5: Commit the transaction

COMMIT;


-- TASK 6: Start another transaction

BEGIN;


-- TASK 7: Deduct 2000 from account 101

UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 101;


-- TASK 8: Reverse the transaction

ROLLBACK;


-- TASK 9: Display balances after rollback

SELECT account_id, customer_name, balance
FROM accounts
WHERE account_id IN (101, 102)
ORDER BY account_id;


-- TASK 10: Explain Atomicity and Consistency

-- Atomicity:
-- Both debit and credit operations are treated as one transaction.
-- Either both operations are committed or both are rolled back.
-- This prevents incomplete fund transfers.

-- Consistency:
-- Every committed transaction must preserve database rules.
-- For example, the CHECK constraint balance >= 0
-- prevents an account from having a negative balance.
-- A valid transfer must preserve the total money across both accounts.
