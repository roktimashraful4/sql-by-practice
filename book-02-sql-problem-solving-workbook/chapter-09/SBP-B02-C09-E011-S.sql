-- SBP-B02-C09-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E011 · Hard · Months in New York time
-- solution

WITH tagged AS (
    SELECT lead_id,
           date_trunc('month', created_at)::date AS utc_month,
           date_trunc('month',
                      created_at AT TIME ZONE 'America/New_York')::date
                          AS ny_month
    FROM leads
),
utc AS (SELECT utc_month AS month, COUNT(*) AS n FROM tagged GROUP BY 1),
ny  AS (SELECT ny_month  AS month, COUNT(*) AS n FROM tagged GROUP BY 1)
SELECT COALESCE(u.month, n.month) AS month,
       COALESCE(u.n, 0) AS utc_leads,
       COALESCE(n.n, 0) AS new_york_leads
FROM utc AS u
FULL JOIN ny AS n ON n.month = u.month
ORDER BY month;
