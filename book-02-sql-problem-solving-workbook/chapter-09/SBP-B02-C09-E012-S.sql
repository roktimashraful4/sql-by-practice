-- SBP-B02-C09-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E012 · Hard · A rolling 30 days
-- solution

SELECT lead_id, created_at,
       COUNT(*) OVER (ORDER BY created_at
                      RANGE BETWEEN INTERVAL '30 days' PRECEDING
                          AND CURRENT ROW) AS last_30_days
FROM leads
ORDER BY created_at;
