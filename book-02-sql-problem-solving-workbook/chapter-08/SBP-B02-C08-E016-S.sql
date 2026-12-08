-- SBP-B02-C08-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E016 · Hard · Perfect-attendance streaks
-- solution

WITH days AS (
    SELECT d::date AS work_date, ROW_NUMBER() OVER (ORDER BY d) AS day_no
    FROM generate_series(DATE '2026-03-02', DATE '2026-03-13',
                         INTERVAL '1 day') AS d
    WHERE EXTRACT(ISODOW FROM d) < 6
),
marked AS (
    SELECT a.employee_id, a.work_date,
           dy.day_no - ROW_NUMBER()
               OVER (PARTITION BY a.employee_id ORDER BY dy.day_no) AS island
    FROM attendance AS a
    JOIN days AS dy ON dy.work_date = a.work_date
),
streaks AS (
    SELECT employee_id, island, COUNT(*) AS length,
           MIN(work_date) AS streak_start, MAX(work_date) AS streak_end
    FROM marked
    GROUP BY employee_id, island
)
SELECT DISTINCT ON (employee_id)
       employee_id, length AS longest_streak, streak_start, streak_end
FROM streaks
ORDER BY employee_id, length DESC, streak_start;
