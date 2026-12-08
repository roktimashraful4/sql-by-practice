-- SBP-B03-C02-Q024-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q024 · Easy · Concept · WHERE versus HAVING
-- model answer

SELECT team_id, ROUND(AVG(salary), 2) AS avg_salary
FROM staff
WHERE left_on IS NULL
GROUP BY team_id
HAVING AVG(salary) > 120000
ORDER BY team_id;
