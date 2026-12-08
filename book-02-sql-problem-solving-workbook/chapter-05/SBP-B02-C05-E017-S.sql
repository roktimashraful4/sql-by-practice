-- SBP-B02-C05-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E017 · Medium · Companies we don't know
-- solution

SELECT i.import_id, i.company
FROM import_leads AS i
WHERE i.company IS NOT NULL
  AND NOT EXISTS (SELECT 1
                  FROM accounts AS a
                  WHERE LOWER(a.name) = LOWER(TRIM(i.company)))
ORDER BY i.import_id;
