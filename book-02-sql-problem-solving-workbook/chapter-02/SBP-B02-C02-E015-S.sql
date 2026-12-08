-- SBP-B02-C02-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E015 · Medium · Top three, ties included
-- solution

SELECT employee_id, full_name, salary
FROM (SELECT employee_id, full_name, salary
      FROM employees
      WHERE department_id = 3
      ORDER BY salary DESC
      FETCH FIRST 3 ROWS WITH TIES) AS top_three
ORDER BY salary DESC, employee_id;
