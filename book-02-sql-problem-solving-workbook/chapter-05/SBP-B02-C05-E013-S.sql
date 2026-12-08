-- SBP-B02-C05-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E013 · Medium · Genuinely new contacts
-- solution

SELECT i.import_id, i.full_name, LOWER(TRIM(i.email)) AS clean_email
FROM import_leads AS i
WHERE NULLIF(TRIM(i.email), '') IS NOT NULL
  AND NOT EXISTS (SELECT 1
                  FROM leads AS l
                  WHERE LOWER(l.email) = LOWER(TRIM(i.email)))
ORDER BY i.import_id;
