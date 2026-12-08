-- SBP-B02-C12-E023-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E023 · Expert · The cost of a pay floor
-- verification query (not printed; produces a number quoted in the text)

WITH staff AS (
    SELECT department_id, salary
    FROM employees
    WHERE terminated_on IS NULL
      AND employment_type = 'full_time'
),
floors AS (
    SELECT department_id,
           ROUND((0.9 * percentile_cont(0.5)
                        WITHIN GROUP (ORDER BY salary))::numeric) AS floor
    FROM staff
    GROUP BY department_id
)
SELECT SUM(f.floor - s.salary) AS cost
FROM staff AS s
JOIN floors AS f USING (department_id)
WHERE s.salary < f.floor;
