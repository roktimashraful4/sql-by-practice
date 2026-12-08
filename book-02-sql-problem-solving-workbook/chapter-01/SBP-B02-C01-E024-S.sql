-- SBP-B02-C01-E024-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E024 · Medium · Time off that touches March
-- solution

SELECT request_id, employee_id, start_date, end_date
FROM leave_requests
WHERE start_date <= DATE '2026-03-31'
  AND end_date   >= DATE '2026-03-01'
ORDER BY start_date, request_id;
