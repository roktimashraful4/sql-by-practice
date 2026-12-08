-- SBP-B02-C12-E003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E003 · Hard · Close to the boss
-- solution

SELECT e.full_name AS employee, e.salary,
       m.full_name AS manager, m.salary AS manager_salary,
       ROUND(100.0 * e.salary / m.salary, 1) AS pct_of_manager
FROM employees AS e
JOIN employees AS m ON m.employee_id = e.manager_id
WHERE e.terminated_on IS NULL
  AND m.terminated_on IS NULL
  AND 100.0 * e.salary / m.salary >= 85
ORDER BY pct_of_manager DESC;
