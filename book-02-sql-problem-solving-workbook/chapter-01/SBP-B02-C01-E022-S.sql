-- SBP-B02-C01-E022-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E022 · Medium · Late arrivals
-- solution

SELECT employee_id, work_date, check_in
FROM attendance
WHERE check_in::time > TIME '09:30'
ORDER BY work_date, employee_id;
