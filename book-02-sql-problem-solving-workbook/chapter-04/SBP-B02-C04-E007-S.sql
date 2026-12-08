-- SBP-B02-C04-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E007 · Easy · Platform team skills
-- solution

SELECT e.full_name, s.name AS skill, es.level
FROM employees AS e
JOIN employee_skills AS es ON es.employee_id = e.employee_id
JOIN skills          AS s  ON s.skill_id     = es.skill_id
WHERE e.department_id = 3
ORDER BY e.full_name, s.name;
