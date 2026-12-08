-- SBP-B02-C07-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E008 · Medium · How far leads get
-- solution

WITH best AS (
    SELECT lead_id,
           MAX(CASE stage WHEN 'working'   THEN 1
                          WHEN 'qualified' THEN 2
                          WHEN 'won'       THEN 3
                          ELSE 0 END) AS reached
    FROM lead_stage_history
    GROUP BY lead_id
),
funnel AS (
    SELECT 1 AS step, 'working' AS stage,
           COUNT(*) FILTER (WHERE reached >= 1) AS leads_reached FROM best
    UNION ALL
    SELECT 2, 'qualified', COUNT(*) FILTER (WHERE reached >= 2) FROM best
    UNION ALL
    SELECT 3, 'won', COUNT(*) FILTER (WHERE reached >= 3) FROM best
)
SELECT f.stage, f.leads_reached,
       ROUND(100.0 * f.leads_reached / p.leads_reached, 1) AS pct_of_previous
FROM funnel AS f
LEFT JOIN funnel AS p ON p.step = f.step - 1
ORDER BY f.step;
