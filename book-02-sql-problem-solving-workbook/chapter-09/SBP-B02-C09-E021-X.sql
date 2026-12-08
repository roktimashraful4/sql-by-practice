-- SBP-B02-C09-E021-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E021 · Expert · Attendance against what was expected
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS missed
FROM (SELECT DISTINCT employee_id FROM attendance) AS p
CROSS JOIN generate_series(DATE '2026-03-02', DATE '2026-03-13',
                           INTERVAL '1 day') AS d
JOIN employees AS e USING (employee_id)
WHERE EXTRACT(ISODOW FROM d) < 6
  AND (e.employment_type <> 'part_time'
       OR EXTRACT(ISODOW FROM d) IN (1, 3, 5))
  AND NOT EXISTS (SELECT 1
                  FROM leave_requests AS r
                  WHERE r.employee_id = p.employee_id
                    AND r.status = 'approved'
                    AND d::date BETWEEN r.start_date AND r.end_date)
  AND NOT EXISTS (SELECT 1
                  FROM attendance AS a
                  WHERE a.employee_id = p.employee_id
                    AND a.work_date = d::date);
