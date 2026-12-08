-- SBP-B02-C11-D013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D013 · Hard · Above average, but which average?
-- solution

SELECT e.full_name, e.department_id, e.salary,
       (SELECT ROUND(AVG(d.salary))
        FROM employees AS d
        WHERE d.department_id = e.department_id
          AND d.terminated_on IS NULL) AS dept_avg
FROM employees AS e
WHERE e.terminated_on IS NULL
  AND e.salary > (SELECT AVG(d.salary)
                  FROM employees AS d
                  WHERE d.department_id = e.department_id
                    AND d.terminated_on IS NULL)
ORDER BY e.department_id, e.salary DESC;
