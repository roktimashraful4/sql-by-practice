-- SBP-B02-C08-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E010 · Medium · The top two salary levels
-- solution

SELECT department_id, full_name, salary, level
FROM (SELECT department_id, full_name, salary,
             DENSE_RANK() OVER (PARTITION BY department_id
                                ORDER BY salary DESC) AS level
      FROM employees
      WHERE terminated_on IS NULL) AS ranked
WHERE level <= 2
ORDER BY department_id, level, full_name;
