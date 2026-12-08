-- SBP-B03-C04-Q007-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q007 · Easy · Code · Longest workout per activity
-- model answer

SELECT activity, MAX(minutes) AS longest_minutes
FROM workouts
GROUP BY activity
ORDER BY activity;
