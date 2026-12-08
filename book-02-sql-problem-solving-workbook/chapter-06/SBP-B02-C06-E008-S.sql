-- SBP-B02-C06-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E008 · Medium · Top earner in each department
-- solution

SELECT e.department_id, e.full_name, e.salary
FROM employees AS e
WHERE e.terminated_on IS NULL
  AND e.salary = (SELECT MAX(x.salary)
                  FROM employees AS x
                  WHERE x.department_id = e.department_id
                    AND x.terminated_on IS NULL)
ORDER BY e.department_id, e.full_name;
