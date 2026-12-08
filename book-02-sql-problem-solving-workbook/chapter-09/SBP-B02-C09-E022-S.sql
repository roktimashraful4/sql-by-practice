-- SBP-B02-C09-E022-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E022 · Expert · New, returning, reactivated, lapsed
-- solution

WITH active_months AS (
    SELECT DISTINCT customer_id, date_trunc('month', ordered_at)::date AS month
    FROM orders
    WHERE status <> 'canceled'
),
classified AS (
    SELECT am.month,
           CASE
               WHEN am.month = MIN(am.month) OVER (PARTITION BY am.customer_id)
                   THEN 'new'
               WHEN EXISTS (SELECT 1 FROM active_months AS p
                            WHERE p.customer_id = am.customer_id
                              AND p.month
                                  = (am.month - INTERVAL '1 month')::date)
                                      THEN 'returning'
               ELSE 'reactivated'
           END AS kind
    FROM active_months AS am
),
months AS (
    SELECT d::date AS month
    FROM generate_series(DATE '2026-01-01', DATE '2026-03-01',
                         INTERVAL '1 month') AS d
),
lapsed AS (
    SELECT m.month, COUNT(*) AS lapsed
    FROM months AS m
    JOIN active_months AS p ON p.month = (m.month - INTERVAL '1 month')::date
    WHERE NOT EXISTS (SELECT 1 FROM active_months AS c
                      WHERE c.customer_id = p.customer_id
                        AND c.month = m.month)
    GROUP BY m.month
)
SELECT m.month,
       COUNT(*) FILTER (WHERE c.kind = 'new')         AS new,
       COUNT(*) FILTER (WHERE c.kind = 'returning')   AS returning,
       COUNT(*) FILTER (WHERE c.kind = 'reactivated') AS reactivated,
       COALESCE(MAX(l.lapsed), 0)                     AS lapsed,
       COUNT(c.kind)                                  AS active
FROM months AS m
LEFT JOIN classified AS c ON c.month = m.month
LEFT JOIN lapsed     AS l ON l.month = m.month
GROUP BY m.month
ORDER BY m.month;
