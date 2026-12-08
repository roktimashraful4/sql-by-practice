-- SBP-B03-C05-Q018-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q018 · Medium · Code · Most frequent activity, ties included
-- model answer

SELECT c.member_id, c.activity, c.n
FROM (SELECT member_id, activity, COUNT(*) AS n
      FROM workouts
      GROUP BY member_id, activity) AS c
WHERE c.n = (SELECT MAX(n)
             FROM (SELECT COUNT(*) AS n
                   FROM workouts AS w
                   WHERE w.member_id = c.member_id
                   GROUP BY w.activity) AS per_activity)
  AND c.member_id IN (301, 311, 319)
ORDER BY c.member_id, c.activity;
