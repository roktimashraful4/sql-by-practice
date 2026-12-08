-- SBP-B02-C05-E023-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E023 · Hard · Overlapping leave requests
-- solution

SELECT a.employee_id,
       a.request_id AS first_request,
       b.request_id AS second_request,
       LEAST(a.end_date, b.end_date)
         - GREATEST(a.start_date, b.start_date) + 1 AS overlap_days
FROM leave_requests AS a
JOIN leave_requests AS b
     ON b.employee_id = a.employee_id
    AND a.request_id < b.request_id
    AND a.start_date <= b.end_date
    AND b.start_date <= a.end_date
ORDER BY a.employee_id, first_request;
