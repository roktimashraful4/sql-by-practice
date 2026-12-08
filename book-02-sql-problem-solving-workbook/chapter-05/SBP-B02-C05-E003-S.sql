-- SBP-B02-C05-E003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E003 · Easy · Imports with no usable email
-- solution

SELECT import_id, full_name, email
FROM import_leads
WHERE NULLIF(TRIM(email), '') IS NULL
ORDER BY import_id;
