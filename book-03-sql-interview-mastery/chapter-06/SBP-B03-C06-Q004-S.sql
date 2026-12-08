-- SBP-B03-C06-Q004-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q004 · Medium · Code · Share of team payroll
-- model answer

SELECT team_id, full_name, salary,
       ROUND(100 * salary / SUM(salary) OVER (PARTITION BY team_id), 1) AS pct_of_team
FROM staff
WHERE left_on IS NULL
ORDER BY team_id, salary DESC NULLS LAST, staff_id;
