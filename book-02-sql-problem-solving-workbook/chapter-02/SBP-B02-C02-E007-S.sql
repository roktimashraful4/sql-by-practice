-- SBP-B02-C02-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E007 · Easy · Leave calendar
-- solution

SELECT request_id, employee_id, kind, start_date, end_date
FROM leave_requests
ORDER BY start_date, request_id;
