-- SBP-B02-C05-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E014 · Medium · Copies that disagree
-- solution

SELECT LOWER(TRIM(a.email)) AS clean_email,
       a.import_id AS first_id,
       b.import_id AS second_id,
       a.company   AS first_company,
       b.company   AS second_company
FROM import_leads AS a
JOIN import_leads AS b
     ON LOWER(TRIM(b.email)) = LOWER(TRIM(a.email))
    AND a.import_id < b.import_id
WHERE a.company IS DISTINCT FROM b.company
ORDER BY clean_email, first_id;
