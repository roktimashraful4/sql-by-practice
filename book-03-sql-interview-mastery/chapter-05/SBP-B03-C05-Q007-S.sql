-- SBP-B03-C05-Q007-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q007 · Medium · Predict · NOT IN against a column with NULLs
-- model answer

SELECT COUNT(*) AS rows_returned
FROM members
WHERE member_id NOT IN (SELECT referred_by FROM members);
