-- SBP-B03-C06-Q001-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q001 · Easy · Concept · Window function or GROUP BY
-- model answer

SELECT staff_id, full_name, team_id, salary,
       COUNT(*) OVER (PARTITION BY team_id) AS team_headcount,
       ROUND(AVG(salary) OVER (PARTITION BY team_id), 0) AS team_avg
FROM staff
WHERE left_on IS NULL
  AND team_id IN (1, 2)
ORDER BY team_id, salary DESC, staff_id;
