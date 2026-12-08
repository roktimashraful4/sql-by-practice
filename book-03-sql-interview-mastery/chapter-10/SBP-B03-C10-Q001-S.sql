-- SBP-B03-C10-Q001-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q001 · Medium · Code · Daily and weekly actives
-- model answer

WITH daily AS (
  SELECT logged_in_at::date AS day,
         COUNT(DISTINCT member_id) AS dau
  FROM logins
  GROUP BY 1
),
weeks AS (
  SELECT DATE '2026-03-01' AS week_start
  UNION ALL SELECT DATE '2026-03-08'
)
SELECT w.week_start,
       ROUND(AVG(d.dau), 2) AS avg_dau,
       (SELECT COUNT(DISTINCT l.member_id) FROM logins AS l
        WHERE l.logged_in_at >= w.week_start
          AND l.logged_in_at < w.week_start + 7) AS wau,
       ROUND(AVG(d.dau) / (SELECT COUNT(DISTINCT l.member_id) FROM logins AS l
                           WHERE l.logged_in_at >= w.week_start
                             AND l.logged_in_at < w.week_start + 7), 2) AS stickiness
FROM weeks AS w
JOIN daily AS d ON d.day >= w.week_start AND d.day < w.week_start + 7
GROUP BY w.week_start
ORDER BY w.week_start;
