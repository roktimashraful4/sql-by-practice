-- SBP-B03-C04-Q006-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q006 · Easy · Code · Team headcount and average pay
-- model answer

SELECT t.team_name,
       COUNT(*) AS headcount,
       COUNT(s.salary) AS salaried,
       ROUND(AVG(s.salary), 2) AS avg_salary
FROM staff AS s
JOIN teams AS t ON t.team_id = s.team_id
WHERE s.left_on IS NULL
GROUP BY t.team_id, t.team_name
ORDER BY t.team_id;
