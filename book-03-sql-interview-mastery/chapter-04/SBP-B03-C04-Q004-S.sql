-- SBP-B03-C04-Q004-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q004 · Easy · Concept · The GROUP BY rule
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

SELECT team_id, full_name, AVG(salary)
FROM staff
GROUP BY team_id;
