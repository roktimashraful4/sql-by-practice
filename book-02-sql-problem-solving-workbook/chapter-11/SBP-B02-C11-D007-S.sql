-- SBP-B02-C11-D007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D007 · Medium · The lab that wasn't found
-- solution

SELECT account_id, name
FROM accounts
WHERE name ILIKE '%lab%'
ORDER BY account_id;
