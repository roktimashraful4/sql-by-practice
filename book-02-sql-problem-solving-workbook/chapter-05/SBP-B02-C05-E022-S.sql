-- SBP-B02-C05-E022-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E022 · Hard · Present while on leave
-- solution

SELECT a.employee_id, a.work_date, r.request_id, r.kind
FROM attendance AS a
JOIN leave_requests AS r
     ON r.employee_id = a.employee_id
    AND a.work_date BETWEEN r.start_date AND r.end_date
    AND r.status = 'approved'
ORDER BY a.employee_id, a.work_date;
