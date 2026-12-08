-- SBP-B02-C05-E024-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E024 · Expert · A clean contact list
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS already
FROM (SELECT DISTINCT LOWER(TRIM(i.email)) AS email
      FROM import_leads AS i
      WHERE NULLIF(TRIM(i.email), '') IS NOT NULL) AS t
WHERE EXISTS (SELECT 1 FROM leads AS l WHERE LOWER(l.email) = t.email);
