-- SBP-B02-C04-E003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E003 · Easy · Employees with department names
-- solution

SELECT e.employee_id, e.full_name, d.name AS department
FROM employees AS e
JOIN departments AS d ON d.department_id = e.department_id
ORDER BY e.employee_id;
