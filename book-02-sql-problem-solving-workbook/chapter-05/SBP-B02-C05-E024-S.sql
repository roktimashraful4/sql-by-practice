-- SBP-B02-C05-E024-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E024 · Expert · A clean contact list
-- solution

SELECT g.*,
       EXISTS (SELECT 1 FROM leads AS l
               WHERE LOWER(l.email) = g.email) AS already_lead
FROM (SELECT LOWER(TRIM(i.email)) AS email,
             COALESCE(
               (array_agg(TRIM(i.full_name) ORDER BY i.imported_at DESC,
                          i.import_id)
                  FILTER (WHERE i.full_name <> LOWER(i.full_name)))[1],
               (array_agg(TRIM(i.full_name) ORDER BY i.imported_at DESC,
                          i.import_id)
                  FILTER (WHERE NULLIF(TRIM(i.full_name), '') IS NOT NULL))[1]
             ) AS full_name,
             (array_agg(i.company ORDER BY i.imported_at DESC, i.import_id)
                FILTER (WHERE i.company IS NOT NULL))[1] AS company,
             (array_agg(LOWER(i.source) ORDER BY i.imported_at DESC,
                        i.import_id)
                FILTER (WHERE i.source IS NOT NULL))[1] AS source,
             COUNT(*) AS copies
      FROM import_leads AS i
      WHERE NULLIF(TRIM(i.email), '') IS NOT NULL
      GROUP BY LOWER(TRIM(i.email))) AS g
ORDER BY g.email;
