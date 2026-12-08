-- SBP-B02-C04-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E009 · Easy · Departments and their parents
-- solution

SELECT d.name AS department, p.name AS parent
FROM departments AS d
LEFT JOIN departments AS p ON p.department_id = d.parent_department_id
ORDER BY d.name;
