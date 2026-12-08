-- SBP-B03-C06-Q013-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q013 · Hard · Predict · LAST_VALUE that isn't last
-- model answer

SELECT workout_id, activity,
       LAST_VALUE(activity) OVER (ORDER BY started_at) AS latest_activity
FROM workouts
WHERE member_id = 304
ORDER BY started_at;
