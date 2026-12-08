-- SBP-B02-C05-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E018 · Medium · Same name, more than once
-- solution

SELECT LOWER(TRIM(full_name)) AS clean_name,
       COUNT(*) AS rows,
       COUNT(DISTINCT LOWER(TRIM(email))) AS emails
FROM import_leads
WHERE NULLIF(TRIM(full_name), '') IS NOT NULL
GROUP BY LOWER(TRIM(full_name))
HAVING COUNT(*) > 1
ORDER BY clean_name;
