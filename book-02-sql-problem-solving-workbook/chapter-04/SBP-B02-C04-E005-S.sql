-- SBP-B02-C04-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E005 · Easy · Who reports to whom
-- solution

SELECT e.employee_id, e.full_name, m.full_name AS manager_name
FROM employees AS e
LEFT JOIN employees AS m ON m.employee_id = e.manager_id
ORDER BY e.employee_id;
