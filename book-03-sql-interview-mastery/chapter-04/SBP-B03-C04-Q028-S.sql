-- SBP-B03-C04-Q028-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q028 · Hard · Debug · Average workouts per member
-- model answer

SELECT ROUND(AVG(n), 2) AS avg_per_member
FROM (SELECT m.member_id, COUNT(w.workout_id) AS n
      FROM members AS m
      LEFT JOIN workouts AS w ON w.member_id = m.member_id
      GROUP BY m.member_id) AS per_member;
