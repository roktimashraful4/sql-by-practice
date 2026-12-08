-- SBP-B02-C08-E026-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E026 · Expert · Engagement bursts
-- solution

WITH gaps AS (
    SELECT lead_id, activity_id, happened_at,
           happened_at - LAG(happened_at) OVER (PARTITION BY lead_id
                                                ORDER BY happened_at,
                                                activity_id) AS gap
    FROM activities
),
numbered AS (
    SELECT lead_id, happened_at,
           SUM(CASE WHEN gap IS NULL
               OR gap > INTERVAL '5 days' THEN 1 ELSE 0 END)
             OVER (PARTITION BY lead_id ORDER BY happened_at,
                   activity_id) AS burst
    FROM gaps
),
burst_spans AS (
    SELECT lead_id, burst,
           EXTRACT(EPOCH FROM MAX(happened_at) - MIN(happened_at)) / 86400
               AS days
    FROM numbered
    GROUP BY lead_id, burst
)
SELECT lead_id,
       COUNT(*) AS bursts,
       ROUND(MAX(days)::numeric, 1) AS longest_burst_days
FROM burst_spans
GROUP BY lead_id
HAVING COUNT(*) > 1
ORDER BY bursts DESC, lead_id;
