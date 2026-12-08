-- SBP-B03-C06-Q012-T
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q012 · Medium · Predict · Running total with a tie on the date
-- additional query in the answer

SELECT workout_id, started_at::date AS day, minutes,
       SUM(minutes) OVER (ORDER BY started_at, workout_id
                          ROWS UNBOUNDED PRECEDING) AS running_minutes
FROM workouts
WHERE member_id = 304
ORDER BY started_at, workout_id;
