-- SBP-B03-C05-Q003-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q003 · Easy · Code · Members with at least one workout
-- model answer

SELECT m.member_id, m.display_name
FROM members AS m
WHERE EXISTS (SELECT 1 FROM workouts AS w WHERE w.member_id = m.member_id)
ORDER BY m.member_id;
