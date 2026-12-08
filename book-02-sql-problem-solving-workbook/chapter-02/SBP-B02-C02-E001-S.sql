-- SBP-B02-C02-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E001 · Easy · The five newest leads
-- solution

SELECT lead_id, full_name, created_at
FROM leads
ORDER BY created_at DESC, lead_id DESC
LIMIT 5;
