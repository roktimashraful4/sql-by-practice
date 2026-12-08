-- SBP-B02-C08-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E009 · Medium · Exactly two per department
-- solution

SELECT department_id, full_name, salary
FROM (SELECT department_id, full_name, salary,
             ROW_NUMBER() OVER (PARTITION BY department_id
                                ORDER BY salary DESC, hired_on, employee_id)
                 AS rn
      FROM employees
      WHERE terminated_on IS NULL) AS ranked
WHERE rn <= 2
ORDER BY department_id, salary DESC, full_name;
