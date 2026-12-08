-- SBP-B03-C05-Q023-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q023 · Hard · Code · Members who only run
-- model answer

SELECT m.member_id, m.display_name
FROM members AS m
WHERE EXISTS (SELECT 1 FROM workouts AS w WHERE w.member_id = m.member_id)
  AND NOT EXISTS (SELECT 1 FROM workouts AS w
                  WHERE w.member_id = m.member_id
                    AND w.activity <> 'run')
ORDER BY m.member_id;
