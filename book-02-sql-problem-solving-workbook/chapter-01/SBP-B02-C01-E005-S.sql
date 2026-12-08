-- SBP-B02-C01-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E005 · Easy · Leads that were never scored
-- solution

SELECT lead_id, full_name, status
FROM leads
WHERE score IS NULL
ORDER BY lead_id;
