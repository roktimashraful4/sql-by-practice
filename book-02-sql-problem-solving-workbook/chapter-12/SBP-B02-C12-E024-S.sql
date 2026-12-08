-- SBP-B02-C12-E024-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E024 · Expert · The average day in Q4
-- solution

WITH days AS (
    SELECT d::date AS day
    FROM generate_series(DATE '2025-10-01', DATE '2025-12-31',
                         INTERVAL '1 day') AS d
),
daily AS (
    SELECT dy.day,
           COUNT(*) FILTER (WHERE s.is_open) AS open_leads,
           COALESCE(SUM(l.est_value) FILTER (WHERE s.is_open), 0) AS open_value
    FROM days AS dy
    CROSS JOIN leads AS l
    CROSS JOIN LATERAL (
        SELECT h.stage IN ('new', 'working', 'qualified') AS is_open
        FROM lead_stage_history AS h
        WHERE h.lead_id = l.lead_id
          AND h.entered_at < (dy.day + 1)::timestamptz
        ORDER BY h.entered_at DESC
        LIMIT 1
    ) AS s
    GROUP BY dy.day
)
SELECT COUNT(*) AS days,
       ROUND(AVG(open_leads), 1) AS avg_open_leads,
       ROUND(AVG(open_value)) AS avg_open_value,
       MIN(open_leads) AS min_open_leads,
       MAX(open_leads) AS max_open_leads
FROM daily;
