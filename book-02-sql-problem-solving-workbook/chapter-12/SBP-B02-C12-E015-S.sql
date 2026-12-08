-- SBP-B02-C12-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E015 · Expert · The monthly CRM report
-- solution

WITH months AS (
    SELECT d::date AS month
    FROM generate_series(DATE '2025-07-01', DATE '2025-12-01',
                         INTERVAL '1 month') AS d
),
n AS (SELECT date_trunc('month', created_at)::date AS month, COUNT(*) AS c
      FROM leads GROUP BY 1),
a AS (SELECT date_trunc('month', happened_at)::date AS month, COUNT(*) AS c
      FROM activities GROUP BY 1),
lo AS (SELECT date_trunc('month', entered_at)::date AS month, COUNT(*) AS c
       FROM lead_stage_history WHERE stage = 'lost' GROUP BY 1),
w AS (SELECT date_trunc('month', closed_on)::date AS month, COUNT(*) AS c,
             SUM(amount) AS v
      FROM deals GROUP BY 1)
SELECT m.month,
       COALESCE(n.c, 0)  AS new_leads,
       COALESCE(a.c, 0)  AS activities,
       COALESCE(lo.c, 0) AS lost,
       COALESCE(w.c, 0)  AS won,
       COALESCE(w.v, 0)  AS signed,
       SUM(COALESCE(w.v, 0)) OVER (ORDER BY m.month) AS signed_to_date
FROM months AS m
LEFT JOIN n  ON n.month  = m.month
LEFT JOIN a  ON a.month  = m.month
LEFT JOIN lo ON lo.month = m.month
LEFT JOIN w  ON w.month  = m.month
ORDER BY m.month;
