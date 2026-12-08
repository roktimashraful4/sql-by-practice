-- SBP-B03-C05-Q008-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q008 · Medium · Code · Never referred anyone, written safely
-- model answer

SELECT COUNT(*) AS never_referred
FROM members AS m
WHERE NOT EXISTS (SELECT 1
                  FROM members AS r
                  WHERE r.referred_by = m.member_id);
