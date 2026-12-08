-- SBP-B02-C01-E019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E019 · Medium · A percent sign in the name
-- solution

SELECT account_id, name
FROM accounts
WHERE name LIKE '%\%%'
   OR name LIKE '%\_%'
ORDER BY account_id;
