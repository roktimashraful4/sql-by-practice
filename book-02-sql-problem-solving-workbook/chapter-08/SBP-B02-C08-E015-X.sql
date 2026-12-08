-- SBP-B02-C08-E015-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E015 · Hard · Lead flow by source
-- verification query (not printed; produces a number quoted in the text)

SELECT ROUND(MAX(gap_days)::numeric, 1) AS longest
FROM (SELECT EXTRACT(EPOCH FROM created_at
                     - LAG(created_at) OVER (PARTITION BY source
                                             ORDER BY created_at))
             / 86400 AS gap_days
      FROM leads) AS t;
