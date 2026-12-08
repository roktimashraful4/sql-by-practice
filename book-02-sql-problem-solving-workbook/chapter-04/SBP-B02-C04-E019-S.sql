-- SBP-B02-C04-E019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E019 · Medium · Where each employee sits
-- solution

SELECT e.full_name, d.name AS department, p.name AS parent_department
FROM employees AS e
JOIN departments AS d ON d.department_id = e.department_id
LEFT JOIN departments AS p ON p.department_id = d.parent_department_id
WHERE e.terminated_on IS NULL
ORDER BY e.full_name;
