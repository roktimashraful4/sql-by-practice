-- SBP-B03-C05-Q004-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q004 · Easy · Predict · A scalar subquery with two rows
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

SELECT full_name
FROM staff
WHERE salary = (SELECT salary FROM staff WHERE team_id = 1 AND title LIKE '%Engineer');
