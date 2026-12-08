-- SBP-B02-C01-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E011 · Easy · Finding a company by name
-- solution

SELECT account_id, name
FROM accounts
WHERE name ILIKE '%labs%'
ORDER BY account_id;
