-- SBP-B03-C03-Q011-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q011 · Medium · Code · Anti-join three ways
-- model answer

SELECT m.member_id
FROM members AS m
WHERE NOT EXISTS (SELECT 1
                  FROM workouts AS w
                  WHERE w.member_id = m.member_id)
ORDER BY m.member_id;
