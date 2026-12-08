-- SBP-B02-C11-D013-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D013 · Hard · Above average, but which average?
-- the query as given in the problem

SELECT e.full_name, e.department_id, e.salary
FROM employees AS e
WHERE e.terminated_on IS NULL
  AND e.salary > (SELECT AVG(salary)
                  FROM employees AS e
                  WHERE e.department_id = e.department_id
                    AND e.terminated_on IS NULL)
ORDER BY e.department_id, e.salary DESC;
