-- SBP-B02-C01-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E007 · Easy · Hired in 2025
-- solution

SELECT employee_id, full_name, hired_on
FROM employees
WHERE hired_on >= DATE '2025-01-01'
  AND hired_on <  DATE '2026-01-01'
ORDER BY hired_on, employee_id;
