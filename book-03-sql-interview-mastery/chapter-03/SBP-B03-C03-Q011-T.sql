-- SBP-B03-C03-Q011-T
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q011 · Medium · Code · Anti-join three ways
-- additional query in the answer

SELECT member_id FROM members
EXCEPT
SELECT member_id FROM workouts
ORDER BY member_id;
