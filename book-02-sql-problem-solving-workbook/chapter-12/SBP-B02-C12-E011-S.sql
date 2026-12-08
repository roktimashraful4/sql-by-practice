-- SBP-B02-C12-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E011 · Expert · Account health
-- solution

WITH last_touch AS (
    SELECT l.account_id, MAX(a.happened_at) AS last_at
    FROM activities AS a JOIN leads AS l ON l.lead_id = a.lead_id
    GROUP BY l.account_id
),
pipeline AS (
    SELECT account_id, SUM(est_value) AS open_pipeline
    FROM leads
    WHERE status IN ('new', 'working', 'qualified')
    GROUP BY account_id
),
won AS (
    SELECT l.account_id, SUM(d.amount) AS won_value
    FROM deals AS d JOIN leads AS l ON l.lead_id = d.lead_id
    GROUP BY l.account_id
),
labeled AS (
    SELECT a.account_id, a.name,
           DATE '2026-01-31'
               - (t.last_at AT TIME ZONE 'UTC')::date AS days_since,
           COALESCE(p.open_pipeline, 0) AS open_pipeline,
           COALESCE(w.won_value, 0) AS won_value
    FROM accounts AS a
    LEFT JOIN last_touch AS t ON t.account_id = a.account_id
    LEFT JOIN pipeline   AS p ON p.account_id = a.account_id
    LEFT JOIN won        AS w ON w.account_id = a.account_id
)
SELECT account_id, name, days_since,
       CASE WHEN days_since <= 30 THEN 'active'
            WHEN days_since <= 60 THEN 'cooling'
            ELSE 'cold' END AS health,
       open_pipeline, won_value
FROM labeled
ORDER BY CASE WHEN days_since <= 30 THEN 1
    WHEN days_since <= 60 THEN 2 ELSE 3 END,
         open_pipeline DESC, account_id;
