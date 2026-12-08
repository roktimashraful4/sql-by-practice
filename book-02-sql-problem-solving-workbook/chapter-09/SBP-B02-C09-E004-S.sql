-- SBP-B02-C09-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E004 · Medium · Every week, even the empty one
-- solution

SELECT w.week_start::date AS week_start,
       COUNT(a.activity_id) AS activities
FROM generate_series((SELECT date_trunc('week', MIN(happened_at))
                      FROM activities),
                     (SELECT date_trunc('week', MAX(happened_at))
                      FROM activities),
                     INTERVAL '1 week') AS w(week_start)
LEFT JOIN activities AS a
       ON a.happened_at >= w.week_start
      AND a.happened_at <  w.week_start + INTERVAL '1 week'
GROUP BY w.week_start
ORDER BY w.week_start;
