-- SBP-B02-C08-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E015 · Hard · Lead flow by source
-- solution

WITH gaps AS (
    SELECT source, lead_id, created_at,
           EXTRACT(EPOCH FROM created_at
                   - LAG(created_at)
                       OVER (PARTITION BY source ORDER BY created_at)) / 86400
               AS gap
    FROM leads
)
SELECT source, lead_id, created_at,
       ROUND(gap::numeric, 1) AS days_since_prev,
       gap = MAX(gap) OVER (PARTITION BY source) AS longest_gap
FROM gaps
ORDER BY source, created_at;
