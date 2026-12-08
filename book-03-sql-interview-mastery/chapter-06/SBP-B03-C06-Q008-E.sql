-- SBP-B03-C06-Q008-E
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q008 · Medium · Debug · A window function in WHERE
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

SELECT team_id, full_name, salary
FROM staff
WHERE left_on IS NULL
  AND ROW_NUMBER() OVER (PARTITION BY team_id ORDER BY salary DESC) = 1;
