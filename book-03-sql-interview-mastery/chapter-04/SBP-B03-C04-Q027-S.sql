-- SBP-B03-C04-Q027-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q027 · Hard · Code · Each member's most common activity
-- model answer

SELECT member_id,
       mode() WITHIN GROUP (ORDER BY activity) AS top_activity,
       COUNT(DISTINCT activity) AS activities_tried
FROM workouts
GROUP BY member_id
ORDER BY member_id;
