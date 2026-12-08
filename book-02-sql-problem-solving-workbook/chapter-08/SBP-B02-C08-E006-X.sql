-- SBP-B02-C08-E006-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E006 · Medium · Days between touches
-- verification query (not printed; produces a number quoted in the text)

SELECT ROUND(MAX(gap_days)::numeric, 1) AS longest
FROM (SELECT EXTRACT(EPOCH FROM happened_at
                     - LAG(happened_at) OVER (PARTITION BY lead_id
                                              ORDER BY happened_at,
                                                       activity_id))
             / 86400 AS gap_days
      FROM activities) AS t;
