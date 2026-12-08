-- SBP-B02-C05-E021-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E021 · Hard · Keep the newest row, but not its blanks
-- solution

SELECT s.clean_email, s.full_name, s.source,
       COALESCE(s.company,
                (SELECT i.company
                 FROM import_leads AS i
                 WHERE LOWER(TRIM(i.email)) = s.clean_email
                   AND i.company IS NOT NULL
                 ORDER BY i.imported_at DESC, i.import_id
                 LIMIT 1)) AS company
FROM (SELECT DISTINCT ON (LOWER(TRIM(email)))
             LOWER(TRIM(email)) AS clean_email,
             full_name, source, company
      FROM import_leads
      WHERE NULLIF(TRIM(email), '') IS NOT NULL
      ORDER BY LOWER(TRIM(email)), imported_at DESC, import_id) AS s
ORDER BY s.clean_email;
