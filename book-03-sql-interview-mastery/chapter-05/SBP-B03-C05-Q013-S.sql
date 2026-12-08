-- SBP-B03-C05-Q013-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q013 · Medium · Code · Finished every challenge they entered
-- model answer

SELECT m.member_id
FROM members AS m
WHERE EXISTS (SELECT 1 FROM challenge_entries AS e
              WHERE e.member_id = m.member_id)
  AND NOT EXISTS (SELECT 1 FROM challenge_entries AS e
                  WHERE e.member_id = m.member_id
                    AND e.finished IS NOT TRUE)
ORDER BY m.member_id;
