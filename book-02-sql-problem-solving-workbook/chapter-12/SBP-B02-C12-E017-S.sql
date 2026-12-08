-- SBP-B02-C12-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E017 · Expert · Headcount movement, month by month
-- solution

WITH months AS (
    SELECT d::date AS month, (d + INTERVAL '1 month')::date AS next_month
    FROM generate_series(DATE '2025-01-01', DATE '2025-12-01',
                         INTERVAL '1 month') AS d
)
SELECT m.month,
       (SELECT COUNT(*) FROM employees AS e
        WHERE e.hired_on < m.month
          AND (e.terminated_on IS NULL OR e.terminated_on >= m.month))
           AS start_headcount,
       (SELECT COUNT(*) FROM employees AS e
        WHERE e.hired_on >= m.month AND e.hired_on < m.next_month) AS hires,
       (SELECT COUNT(*) FROM employees AS e
        WHERE e.terminated_on >= m.month AND e.terminated_on < m.next_month)
            AS leavers,
       (SELECT COUNT(*) FROM employees AS e
        WHERE e.hired_on < m.next_month
          AND (e.terminated_on IS NULL OR e.terminated_on >= m.next_month))
           AS end_headcount,
       (SELECT COUNT(*) FROM employees AS e
        WHERE e.hired_on < m.month
          AND (e.terminated_on IS NULL OR e.terminated_on >= m.month))
     + (SELECT COUNT(*) FROM employees AS e
        WHERE e.hired_on >= m.month AND e.hired_on < m.next_month)
     - (SELECT COUNT(*) FROM employees AS e
        WHERE e.terminated_on >= m.month AND e.terminated_on < m.next_month)
     = (SELECT COUNT(*) FROM employees AS e
        WHERE e.hired_on < m.next_month
          AND (e.terminated_on IS NULL OR e.terminated_on >= m.next_month))
           AS balances
FROM months AS m
ORDER BY m.month;
