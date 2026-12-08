-- SBP-B02-C01-E019-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E019 · Medium · A percent sign in the name
-- the query as given in the problem

SELECT COUNT(*) AS matches
FROM accounts
WHERE name LIKE '%_%';
