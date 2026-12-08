-- SBP-B02-C02-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E002 · Easy · Oldest customers first
-- solution

SELECT account_id, name, created_on
FROM accounts
ORDER BY created_on, account_id;
