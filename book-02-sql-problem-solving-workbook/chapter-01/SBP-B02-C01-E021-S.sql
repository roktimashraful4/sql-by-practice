-- SBP-B02-C01-E021-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E021 · Medium · Everyone except Granite Bank
-- solution

SELECT lead_id, full_name, account_id
FROM leads
WHERE account_id IS DISTINCT FROM 108
ORDER BY lead_id;
