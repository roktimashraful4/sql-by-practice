-- SBP-B03-C06-Q013-T
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q013 · Hard · Predict · LAST_VALUE that isn't last
-- additional query in the answer

SELECT workout_id, activity,
       LAST_VALUE(activity) OVER (ORDER BY started_at
                                  ROWS BETWEEN UNBOUNDED PRECEDING
                                           AND UNBOUNDED FOLLOWING) AS latest_wide_frame,
       FIRST_VALUE(activity) OVER (ORDER BY started_at DESC) AS latest_first_value
FROM workouts
WHERE member_id = 304
ORDER BY started_at;
