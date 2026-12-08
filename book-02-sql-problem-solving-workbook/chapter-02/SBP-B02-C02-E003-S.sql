-- SBP-B02-C02-E003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E003 · Easy · The five highest salaries
-- solution

SELECT employee_id, full_name, title, salary
FROM employees
ORDER BY salary DESC, employee_id
LIMIT 5;
