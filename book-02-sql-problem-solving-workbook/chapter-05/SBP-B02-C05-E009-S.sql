-- SBP-B02-C05-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E009 · Medium · Duplicates hiding behind spelling
-- solution

SELECT LOWER(TRIM(email)) AS clean_email,
       COUNT(*) AS copies,
       string_agg(import_id::text, ', ' ORDER BY import_id) AS import_ids
FROM import_leads
WHERE email IS NOT NULL
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1
ORDER BY clean_email;
