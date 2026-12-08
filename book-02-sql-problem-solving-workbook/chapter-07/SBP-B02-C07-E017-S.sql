-- SBP-B02-C07-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E017 · Hard · Time spent in each stage
-- solution

WITH spans AS (
    SELECT h.stage, h.entered_at,
           (SELECT MIN(n.entered_at)
            FROM lead_stage_history AS n
            WHERE n.lead_id = h.lead_id
              AND n.entered_at > h.entered_at) AS left_at
    FROM lead_stage_history AS h
)
SELECT stage,
       COUNT(*) AS entries,
       ROUND(AVG(EXTRACT(EPOCH FROM left_at - entered_at) / 86400)::numeric,
             1) AS avg_days
FROM spans
WHERE left_at IS NOT NULL
GROUP BY stage
ORDER BY avg_days DESC;
