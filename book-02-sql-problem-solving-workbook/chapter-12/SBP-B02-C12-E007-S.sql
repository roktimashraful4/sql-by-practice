-- SBP-B02-C12-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E007 · Hard · How far leads get
-- solution

WITH reach AS (
    SELECT l.lead_id, l.source, l.created_at,
           MIN(h.entered_at) FILTER (WHERE h.stage = 'working')
               AS working_at,
           MIN(h.entered_at) FILTER (WHERE h.stage = 'qualified')
               AS qualified_at,
           MIN(h.entered_at) FILTER (WHERE h.stage = 'won')       AS won_at
    FROM leads AS l
    JOIN lead_stage_history AS h ON h.lead_id = l.lead_id
    GROUP BY l.lead_id, l.source, l.created_at
)
SELECT source,
       COUNT(*) AS leads,
       COUNT(working_at)   AS reached_working,
       COUNT(qualified_at) AS reached_qualified,
       COUNT(won_at)       AS won,
       ROUND((percentile_cont(0.5) WITHIN GROUP
              (ORDER BY EXTRACT(EPOCH FROM qualified_at
                                - created_at) / 86400))::numeric, 1)
           AS median_days_to_qualified
FROM reach
GROUP BY source
ORDER BY leads DESC, source;
