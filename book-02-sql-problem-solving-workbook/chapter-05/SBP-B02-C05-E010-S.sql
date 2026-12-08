-- SBP-B02-C05-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E010 · Medium · Keep the latest copy
-- solution

SELECT DISTINCT ON (LOWER(TRIM(email)))
       import_id,
       LOWER(TRIM(email)) AS clean_email,
       company, imported_at
FROM import_leads
WHERE NULLIF(TRIM(email), '') IS NOT NULL
ORDER BY LOWER(TRIM(email)), imported_at DESC, import_id;
