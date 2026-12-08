-- SBP-B02-C12-E006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E006 · Hard · Leave taken in Q1
-- solution

SELECT r.employee_id, r.kind,
       COUNT(*) FILTER (WHERE r.status = 'approved') AS approved_days,
       COUNT(*) FILTER (WHERE r.status = 'pending')  AS pending_days
FROM leave_requests AS r
CROSS JOIN LATERAL generate_series(r.start_date, r.end_date,
                                   INTERVAL '1 day') AS d
WHERE r.status IN ('approved', 'pending')
  AND d >= DATE '2026-01-01' AND d < DATE '2026-04-01'
  AND EXTRACT(ISODOW FROM d) < 6
GROUP BY r.employee_id, r.kind
ORDER BY r.employee_id, r.kind;
