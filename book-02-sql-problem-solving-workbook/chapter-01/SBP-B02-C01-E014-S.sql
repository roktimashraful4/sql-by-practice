-- SBP-B02-C01-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E014 · Easy · Top-level departments
-- solution

SELECT department_id, name
FROM departments
WHERE parent_department_id = 1
ORDER BY department_id;
