-- SBP-B03-C04-Q001-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q001 · Easy · Code · Workouts per activity
-- model answer

SELECT activity,
       COUNT(*) AS workouts,
       SUM(minutes) AS total_minutes
FROM workouts
GROUP BY activity
ORDER BY total_minutes DESC, activity;
