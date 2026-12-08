-- SBP-B02-C09-E021-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E021 · Expert · Attendance against what was expected
-- solution

WITH people AS (
    SELECT DISTINCT a.employee_id, e.full_name, e.employment_type
    FROM attendance AS a
    JOIN employees AS e ON e.employee_id = a.employee_id
),
days AS (
    SELECT d::date AS work_date
    FROM generate_series(DATE '2026-03-02', DATE '2026-03-13',
                         INTERVAL '1 day') AS d
    WHERE EXTRACT(ISODOW FROM d) < 6
),
grid AS (
    SELECT p.employee_id, p.full_name, d.work_date,
           (p.employment_type <> 'part_time'
            OR EXTRACT(ISODOW FROM d.work_date) IN (1, 3, 5)) AS scheduled,
           EXISTS (SELECT 1 FROM leave_requests AS r
                   WHERE r.employee_id = p.employee_id
                     AND r.status = 'approved'
                     AND d.work_date BETWEEN r.start_date AND r.end_date)
               AS on_leave,
           EXISTS (SELECT 1 FROM attendance AS a
                   WHERE a.employee_id = p.employee_id
                     AND a.work_date = d.work_date) AS present
    FROM people AS p
    CROSS JOIN days AS d
)
SELECT employee_id, full_name,
       COUNT(*) FILTER (WHERE scheduled AND NOT on_leave) AS expected,
       COUNT(*) FILTER (WHERE scheduled AND NOT on_leave
                        AND present) AS attended,
       ROUND(100.0 * COUNT(*) FILTER (WHERE scheduled AND NOT on_leave
                                      AND present)
             / COUNT(*) FILTER (WHERE scheduled AND NOT on_leave)) AS rate_pct,
       COUNT(*) FILTER (WHERE on_leave AND present) AS present_on_leave,
       COUNT(*) FILTER (WHERE scheduled AND NOT on_leave
                        AND NOT present) AS missed
FROM grid
GROUP BY employee_id, full_name
ORDER BY rate_pct, employee_id;
