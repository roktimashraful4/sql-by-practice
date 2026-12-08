-- SBP-B02-C01-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E009 · Easy · People who have left
-- solution

SELECT employee_id, full_name, terminated_on
FROM employees
WHERE terminated_on IS NOT NULL
ORDER BY terminated_on;
