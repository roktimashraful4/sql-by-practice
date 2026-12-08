-- SBP-B02-C08-E006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E006 · Medium · Days between touches
-- solution

SELECT lead_id, activity_id, happened_at,
       ROUND((EXTRACT(EPOCH FROM happened_at
              - LAG(happened_at) OVER (PARTITION BY lead_id
                                       ORDER BY happened_at, activity_id))
              / 86400)::numeric, 1) AS days_since_previous
FROM activities
ORDER BY lead_id, happened_at, activity_id;
