-- SBP-B02-C12-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E013 · Expert · Same title, different pay
-- solution

WITH current_staff AS (
    SELECT full_name, title, salary,
           MIN(salary) OVER (PARTITION BY title) AS title_min
    FROM employees
    WHERE terminated_on IS NULL
)
SELECT title,
       COUNT(*) AS people,
       MIN(salary) AS min_salary,
       MAX(salary) AS max_salary,
       ROUND(MAX(salary) / MIN(salary), 2) AS ratio,
       string_agg(full_name, ', ' ORDER BY full_name)
           FILTER (WHERE salary = title_min) AS lowest_paid,
       MAX(salary) > 1.2 * MIN(salary) AS flag
FROM current_staff
GROUP BY title
HAVING COUNT(*) >= 2
ORDER BY ratio DESC;
