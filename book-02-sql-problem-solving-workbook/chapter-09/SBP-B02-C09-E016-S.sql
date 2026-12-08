-- SBP-B02-C09-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E016 · Hard · The pipeline at each month end
-- solution

WITH month_ends AS (
    SELECT (d + INTERVAL '1 month' - INTERVAL '1 day')::date AS month_end
    FROM generate_series(DATE '2025-07-01', DATE '2025-12-01',
                         INTERVAL '1 month') AS d
),
snapshot AS (
    SELECT m.month_end, s.stage
    FROM month_ends AS m
    CROSS JOIN leads AS l
    CROSS JOIN LATERAL (
        SELECT h.stage
        FROM lead_stage_history AS h
        WHERE h.lead_id = l.lead_id
          AND h.entered_at < m.month_end + 1
        ORDER BY h.entered_at DESC
        LIMIT 1
    ) AS s
)
SELECT month_end,
       COUNT(*) FILTER (WHERE stage = 'new')       AS new,
       COUNT(*) FILTER (WHERE stage = 'working')   AS working,
       COUNT(*) FILTER (WHERE stage = 'qualified') AS qualified,
       COUNT(*) FILTER (WHERE stage IN ('new', 'working', 'qualified'))
           AS open_total
FROM snapshot
GROUP BY month_end
ORDER BY month_end;
