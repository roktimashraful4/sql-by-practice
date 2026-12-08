-- SBP-B02-C08-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E020 · Hard · Gaps in the pay ladder
-- solution

SELECT department_id, full_name, salary,
       MAX(salary) OVER (PARTITION BY department_id) - salary AS below_top,
       LAG(salary) OVER (PARTITION BY department_id
                         ORDER BY salary DESC, full_name)
                             - salary AS below_next
FROM employees
WHERE terminated_on IS NULL
ORDER BY department_id, salary DESC, full_name;
