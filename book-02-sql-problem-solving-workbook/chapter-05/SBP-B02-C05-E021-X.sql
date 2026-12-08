-- SBP-B02-C05-E021-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E021 · Hard · Keep the newest row, but not its blanks
-- verification query (not printed; produces a number quoted in the text)

SELECT company FROM import_leads
WHERE LOWER(TRIM(email)) = 'lea.wong@mail.example' AND company IS NOT NULL
ORDER BY imported_at DESC, import_id LIMIT 1;
