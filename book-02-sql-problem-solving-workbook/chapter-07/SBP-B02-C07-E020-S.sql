-- SBP-B02-C07-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E020 · Expert · Q4 team forecast
-- solution

WITH quota AS (
    SELECT owner_id, quota
    FROM owner_quotas
    WHERE quarter_start = DATE '2025-10-01'
),
closed AS (
    SELECT l.owner_id, SUM(d.amount) AS closed
    FROM deals AS d
    JOIN leads AS l ON l.lead_id = d.lead_id
    WHERE d.closed_on >= DATE '2025-10-01'
      AND d.closed_on <  DATE '2026-01-01'
    GROUP BY l.owner_id
),
pipeline AS (
    SELECT owner_id,
           SUM(est_value * CASE status WHEN 'new'       THEN 0.10
                                       WHEN 'working'   THEN 0.25
                                       WHEN 'qualified' THEN 0.50 END)
               AS weighted
    FROM leads
    WHERE status IN ('new', 'working', 'qualified')
      AND owner_id IS NOT NULL
    GROUP BY owner_id
),
per_owner AS (
    SELECT o.team,
           COALESCE(q.quota, 0)    AS quota,
           COALESCE(c.closed, 0)   AS closed,
           COALESCE(p.weighted, 0) AS weighted
    FROM owners AS o
    LEFT JOIN quota    AS q ON q.owner_id = o.owner_id
    LEFT JOIN closed   AS c ON c.owner_id = o.owner_id
    LEFT JOIN pipeline AS p ON p.owner_id = o.owner_id
)
SELECT CASE WHEN GROUPING(team) = 1 THEN 'All teams' ELSE team END AS team,
       SUM(quota)                     AS quota,
       SUM(closed)                    AS closed,
       ROUND(SUM(weighted), 0)        AS weighted_pipeline,
       ROUND(SUM(closed) + SUM(weighted), 0) AS forecast,
       ROUND(100 * (SUM(closed) + SUM(weighted)) / NULLIF(SUM(quota), 0),
             1) AS forecast_pct
FROM per_owner
GROUP BY ROLLUP (team)
ORDER BY GROUPING(team), team;
