-- SBP-B02-C11-D024-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D024 · Expert · Month ends that aren't
-- solution

SELECT m::date AS month_start,
       (SELECT COUNT(*) FROM leads WHERE created_at < m + INTERVAL '1 month')
           AS leads_to_date
FROM generate_series(TIMESTAMPTZ '2025-07-01 00:00:00+00',
                     TIMESTAMPTZ '2025-12-01 00:00:00+00',
                     INTERVAL '1 month') AS m
ORDER BY m;
