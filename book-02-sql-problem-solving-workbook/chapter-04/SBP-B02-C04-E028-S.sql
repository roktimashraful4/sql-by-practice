-- SBP-B02-C04-E028-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E028 · Hard · Paid more than the department average
-- solution

SELECT e.full_name, e.department_id, e.salary,
       ROUND(d.dept_avg, 0) AS dept_avg
FROM employees AS e
JOIN (SELECT department_id, AVG(salary) AS dept_avg
      FROM employees
      WHERE terminated_on IS NULL
      GROUP BY department_id) AS d
  ON d.department_id = e.department_id
WHERE e.terminated_on IS NULL
  AND e.salary > d.dept_avg
ORDER BY e.department_id, e.salary DESC;
