-- SBP-B03-C05-Q013-X
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q013 · Medium · Code · Finished every challenge they entered
-- the wrong answer the text discusses

SELECT m.member_id
FROM members AS m
WHERE EXISTS (SELECT 1 FROM challenge_entries AS e
              WHERE e.member_id = m.member_id)
  AND NOT EXISTS (SELECT 1 FROM challenge_entries AS e
                  WHERE e.member_id = m.member_id
                    AND NOT e.finished)
ORDER BY m.member_id;
