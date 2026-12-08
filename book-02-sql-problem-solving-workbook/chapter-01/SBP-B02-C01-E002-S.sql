-- SBP-B02-C01-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E002 · Easy · Leads without an owner
-- solution

SELECT lead_id, full_name, source
FROM leads
WHERE owner_id IS NULL
ORDER BY lead_id;
