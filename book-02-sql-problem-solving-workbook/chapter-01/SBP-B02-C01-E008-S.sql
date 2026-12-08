-- SBP-B02-C01-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E008 · Easy · Not full-time
-- solution

SELECT employee_id, full_name, employment_type
FROM employees
WHERE employment_type IN ('contractor', 'part_time')
ORDER BY employee_id;
