-- SBP-B02-C11-D007-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D007 · Medium · The lab that wasn't found
-- the query as given in the problem

SELECT account_id, name
FROM accounts
WHERE name LIKE '%Lab%'
ORDER BY account_id;
