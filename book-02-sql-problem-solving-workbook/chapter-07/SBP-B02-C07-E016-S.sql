-- SBP-B02-C07-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E016 · Hard · Activities per week, including quiet weeks
-- solution

WITH RECURSIVE weeks AS (
    SELECT DATE '2025-07-07' AS week_start
    UNION ALL
    SELECT week_start + 7
    FROM weeks
    WHERE week_start < DATE '2025-09-01'
)
SELECT w.week_start, COUNT(a.activity_id) AS activities
FROM weeks AS w
LEFT JOIN activities AS a
       ON date_trunc('week', a.happened_at)::date = w.week_start
GROUP BY w.week_start
ORDER BY w.week_start;
