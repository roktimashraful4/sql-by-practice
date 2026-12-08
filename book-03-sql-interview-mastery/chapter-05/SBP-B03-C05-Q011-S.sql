-- SBP-B03-C05-Q011-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q011 · Medium · Code · Second-highest salary without window functions
-- model answer

SELECT MAX(salary) AS second_highest
FROM staff
WHERE salary < (SELECT MAX(salary) FROM staff);
