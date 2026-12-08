-- SBP-B03-C04-Q014-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q014 · Medium · Predict · An average of averages
-- model answer

SELECT ROUND((SELECT AVG(minutes) FROM workouts), 2) AS per_workout,
       ROUND(AVG(member_avg), 2) AS per_member
FROM (SELECT member_id, AVG(minutes) AS member_avg
      FROM workouts
      GROUP BY member_id) AS per_member;
