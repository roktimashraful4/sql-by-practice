-- SBP-B02-C11-D021-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D021 · Hard · One department has a top earner
-- solution

SELECT department_id, full_name, salary
FROM (SELECT department_id, full_name, salary,
             RANK() OVER (PARTITION BY department_id
                          ORDER BY salary DESC) AS rnk
      FROM employees
      WHERE terminated_on IS NULL) AS r
WHERE rnk = 1
ORDER BY department_id, full_name;
