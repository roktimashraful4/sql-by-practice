-- SBP-B02-C09-E003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E003 · Medium · Month over month
-- solution

WITH monthly AS (
    SELECT date_trunc('month', created_at)::date AS month, COUNT(*) AS leads
    FROM leads
    GROUP BY 1
)
SELECT month, leads,
       leads - LAG(leads) OVER (ORDER BY month) AS change,
       ROUND(100.0 * (leads - LAG(leads) OVER (ORDER BY month))
             / LAG(leads) OVER (ORDER BY month), 1) AS change_pct
FROM monthly
ORDER BY month;
