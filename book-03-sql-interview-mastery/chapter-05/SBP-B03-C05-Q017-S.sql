-- SBP-B03-C05-Q017-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q017 · Medium · Code · Each member's best week
-- model answer

WITH weekly AS (
    SELECT member_id,
           date_trunc('week', started_at)::date AS week_starting,
           SUM(minutes) AS minutes
    FROM workouts
    GROUP BY member_id, date_trunc('week', started_at)
),
best AS (
    SELECT member_id, MAX(minutes) AS best_minutes
    FROM weekly
    GROUP BY member_id
)
SELECT w.member_id, w.week_starting, w.minutes
FROM weekly AS w
JOIN best AS b ON b.member_id = w.member_id
              AND b.best_minutes = w.minutes
ORDER BY w.member_id, w.week_starting;
