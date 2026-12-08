-- SBP-B02-C05-E019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E019 · Hard · Unexplained absences
-- solution

SELECT e.employee_id, d::date AS work_date
FROM employees AS e
CROSS JOIN generate_series(DATE '2026-03-02', DATE '2026-03-13',
                           INTERVAL '1 day') AS d
WHERE e.department_id = 3
  AND e.terminated_on IS NULL
  AND EXTRACT(ISODOW FROM d) < 6
  AND NOT EXISTS (SELECT 1 FROM attendance AS a
                  WHERE a.employee_id = e.employee_id
                    AND a.work_date = d::date)
  AND NOT EXISTS (SELECT 1 FROM leave_requests AS r
                  WHERE r.employee_id = e.employee_id
                    AND r.status = 'approved'
                    AND d::date BETWEEN r.start_date AND r.end_date)
ORDER BY e.employee_id, work_date;
