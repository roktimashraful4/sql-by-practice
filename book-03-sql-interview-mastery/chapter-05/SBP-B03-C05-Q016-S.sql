-- SBP-B03-C05-Q016-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q016 · Medium · Predict · EXCEPT and EXCEPT ALL
-- model answer

SELECT activity FROM workouts WHERE member_id = 301
EXCEPT ALL
SELECT activity FROM workouts WHERE member_id = 302
ORDER BY activity;
