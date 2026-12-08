-- SBP-B02-C08-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E007 · Medium · Time in each stage, the window way
-- solution

SELECT stage,
       COUNT(*) AS entries,
       ROUND(AVG(EXTRACT(EPOCH FROM left_at - entered_at) / 86400)::numeric,
             1) AS avg_days
FROM (SELECT stage, entered_at,
             LEAD(entered_at)
                 OVER (PARTITION BY lead_id ORDER BY entered_at) AS left_at
      FROM lead_stage_history) AS s
WHERE left_at IS NOT NULL
GROUP BY stage
ORDER BY avg_days DESC;
