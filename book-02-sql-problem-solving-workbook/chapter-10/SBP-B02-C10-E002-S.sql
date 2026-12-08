-- SBP-B02-C10-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E002 · Easy · Fixing a name
-- solution

UPDATE accounts
SET name = 'Lumen Labs'
WHERE account_id = 113
RETURNING account_id, name;
