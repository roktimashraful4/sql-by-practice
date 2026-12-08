-- SBP-B02-C08-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E017 · Hard · Every raise, and the biggest
-- solution

WITH changes AS (
    SELECT employee_id, effective_from, salary,
           100.0 * (salary - LAG(salary) OVER w) / LAG(salary) OVER w AS pct
    FROM salary_history
    WINDOW w AS (PARTITION BY employee_id ORDER BY effective_from)
)
SELECT employee_id, effective_from, salary,
       ROUND(pct, 1) AS pct_change,
       pct = MAX(pct) OVER (PARTITION BY employee_id) AS is_biggest
FROM changes
WHERE pct IS NOT NULL
ORDER BY employee_id, effective_from;
