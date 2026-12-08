-- SBP-B02-C05-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E012 · Medium · Imports that are already leads
-- solution

SELECT i.import_id, i.email
FROM import_leads AS i
WHERE EXISTS (SELECT 1
              FROM leads AS l
              WHERE LOWER(l.email) = LOWER(TRIM(i.email)))
ORDER BY i.import_id;
