-- SBP-B02-C01-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E010 · Easy · A salary band, ends included
-- solution

SELECT employee_id, full_name, salary
FROM employees
WHERE salary BETWEEN 84000 AND 112000
ORDER BY salary, employee_id;
