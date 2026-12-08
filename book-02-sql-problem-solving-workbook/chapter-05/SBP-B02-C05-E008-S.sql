-- SBP-B02-C05-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E008 · Easy · How many people are in the import?
-- solution

SELECT COUNT(*) AS import_rows,
       COUNT(DISTINCT NULLIF(LOWER(TRIM(email)), '')) AS distinct_emails
FROM import_leads;
