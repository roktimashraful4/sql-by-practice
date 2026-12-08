-- SBP-B02-C01-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E018 · Easy · Forgotten check-outs
-- solution

SELECT employee_id, work_date, check_in
FROM attendance
WHERE check_out IS NULL
ORDER BY work_date, employee_id;
