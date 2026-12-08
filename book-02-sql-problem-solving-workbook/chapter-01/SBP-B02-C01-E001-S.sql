-- SBP-B02-C01-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E001 · Easy · Leads nobody has touched
-- solution

SELECT lead_id, full_name, created_at
FROM leads
WHERE status = 'new'
ORDER BY lead_id;
