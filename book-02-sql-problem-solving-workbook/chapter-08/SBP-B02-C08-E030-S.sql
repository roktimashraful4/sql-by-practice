-- SBP-B02-C08-E030-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E030 · Expert · Hours this week versus last
-- solution

WITH days AS (
    SELECT employee_id,
           date_trunc('week', work_date)::date AS week_start,
           EXTRACT(EPOCH FROM check_out - check_in) / 3600 AS day_hours
    FROM attendance
),
weeks AS (
    SELECT employee_id, week_start,
           COUNT(*) AS days,
           CASE WHEN COUNT(*) = COUNT(day_hours)
               THEN SUM(day_hours) END AS hours
    FROM days
    GROUP BY employee_id, week_start
)
SELECT employee_id, week_start, days,
       ROUND(hours::numeric, 1) AS hours,
       ROUND((hours - LAG(hours) OVER (PARTITION BY employee_id
                                       ORDER BY week_start))::numeric, 1)
           AS change_vs_prev
FROM weeks
ORDER BY employee_id, week_start;
