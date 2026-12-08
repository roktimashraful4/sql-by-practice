-- SBP-B02-C02-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E008 · Easy · Page two of the lead list
-- solution

SELECT lead_id, full_name
FROM leads
ORDER BY lead_id
LIMIT 10 OFFSET 10;
