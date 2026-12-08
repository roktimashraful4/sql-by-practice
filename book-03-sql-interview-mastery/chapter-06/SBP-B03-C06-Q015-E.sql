-- SBP-B03-C06-Q015-E
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q015 · Hard · Code · Running count of distinct members
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

SELECT logged_in_at::date AS day,
       COUNT(DISTINCT member_id) OVER (ORDER BY logged_in_at::date) AS members_so_far
FROM logins;
