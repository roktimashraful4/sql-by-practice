-- SBP-B03-C04-Q018-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q018 · Medium · Code · Each member's activities as one string
-- model answer

SELECT member_id,
       string_agg(DISTINCT activity, ', ' ORDER BY activity) AS activities
FROM workouts
GROUP BY member_id
ORDER BY member_id;
