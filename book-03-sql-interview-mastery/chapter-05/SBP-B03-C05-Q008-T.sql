-- SBP-B03-C05-Q008-T
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q008 · Medium · Code · Never referred anyone, written safely
-- additional query in the answer

SELECT COUNT(*) AS never_referred
FROM members
WHERE member_id NOT IN (SELECT referred_by
                        FROM members
                        WHERE referred_by IS NOT NULL);
