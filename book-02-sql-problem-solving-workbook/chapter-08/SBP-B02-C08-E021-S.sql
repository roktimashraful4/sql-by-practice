-- SBP-B02-C08-E021-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E021 · Hard · Headcount over time
-- solution

WITH events AS (
    SELECT hired_on AS day, 1 AS change FROM employees
    UNION ALL
    SELECT terminated_on + 1, -1 FROM employees WHERE terminated_on IS NOT NULL
),
daily AS (
    SELECT day, SUM(change) AS change FROM events GROUP BY day
),
running AS (
    SELECT day, SUM(change) OVER (ORDER BY day) AS headcount FROM daily
),
month_ends AS (
    SELECT (d + INTERVAL '1 month' - INTERVAL '1 day')::date AS month_end
    FROM generate_series(DATE '2025-01-01', DATE '2025-12-01',
                         INTERVAL '1 month') AS d
)
SELECT m.month_end,
       (SELECT r.headcount FROM running AS r
        WHERE r.day <= m.month_end
        ORDER BY r.day DESC LIMIT 1) AS headcount
FROM month_ends AS m
ORDER BY m.month_end;
