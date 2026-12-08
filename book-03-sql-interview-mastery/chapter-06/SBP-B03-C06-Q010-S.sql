-- SBP-B03-C06-Q010-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q010 · Hard · Code · Favorite activity, ties broken by recency
-- model answer

WITH counts AS (
  SELECT member_id, activity,
         COUNT(*) AS workouts,
         MAX(started_at) AS last_done
  FROM workouts
  GROUP BY member_id, activity
),
ranked AS (
  SELECT *,
         ROW_NUMBER() OVER (PARTITION BY member_id
                            ORDER BY workouts DESC, last_done DESC, activity) AS rn
  FROM counts
)
SELECT member_id, activity, workouts, last_done::date AS last_day
FROM ranked
WHERE rn = 1
ORDER BY member_id;
