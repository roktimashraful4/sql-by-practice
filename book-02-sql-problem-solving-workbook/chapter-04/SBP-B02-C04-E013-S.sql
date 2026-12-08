-- SBP-B02-C04-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E013 · Medium · Headcount with the empty department
-- solution

SELECT d.name AS department, COUNT(e.employee_id) AS headcount
FROM departments AS d
LEFT JOIN employees AS e
       ON e.department_id = d.department_id
      AND e.terminated_on IS NULL
GROUP BY d.department_id, d.name
ORDER BY d.name;
