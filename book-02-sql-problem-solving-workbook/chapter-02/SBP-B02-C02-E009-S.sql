-- SBP-B02-C02-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E009 · Easy · Newest current employees
-- solution

SELECT employee_id, full_name, hired_on
FROM employees
WHERE terminated_on IS NULL
ORDER BY hired_on DESC, employee_id
LIMIT 5;
