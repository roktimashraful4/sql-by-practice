-- SBP-B03-C06-Q006-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q006 · Medium · Code · Two longest workouts per activity
-- model answer

WITH ranked AS (
  SELECT activity, member_id, workout_id, minutes,
         RANK() OVER (PARTITION BY activity ORDER BY minutes DESC) AS place
  FROM workouts
)
SELECT activity, member_id, workout_id, minutes, place
FROM ranked
WHERE place <= 2
ORDER BY activity, place, workout_id;
