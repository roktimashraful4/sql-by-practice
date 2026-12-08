-- SBP-B02-C06-E021-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E021 · Hard · Second-highest salary per department
-- solution

SELECT e.department_id, MAX(e.salary) AS second_salary
FROM employees AS e
WHERE e.terminated_on IS NULL
  AND e.salary < (SELECT MAX(x.salary)
                  FROM employees AS x
                  WHERE x.department_id = e.department_id
                    AND x.terminated_on IS NULL)
GROUP BY e.department_id
ORDER BY e.department_id;
