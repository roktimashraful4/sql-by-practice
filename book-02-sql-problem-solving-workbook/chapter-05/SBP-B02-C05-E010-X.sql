-- SBP-B02-C05-E010-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E010 · Medium · Keep the latest copy
-- verification query (not printed; produces a number quoted in the text)

SELECT DISTINCT ON (LOWER(TRIM(email))) import_id
FROM import_leads WHERE LOWER(TRIM(email)) = 'lea.wong@mail.example'
ORDER BY LOWER(TRIM(email)), imported_at DESC, import_id;
