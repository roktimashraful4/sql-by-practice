-- SBP-B02-C01-E023-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E023 · Medium · One person, two spellings
-- solution

SELECT import_id, email
FROM import_leads
WHERE LOWER(TRIM(email)) = 'kai.moreno@mail.example'
ORDER BY import_id;
