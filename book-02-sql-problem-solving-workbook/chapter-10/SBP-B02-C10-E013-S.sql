-- SBP-B02-C10-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E013 · Hard · A raise with its paper trail
-- solution

WITH raised AS (
    UPDATE employees
    SET salary = ROUND(salary * 1.04, -2)
    WHERE department_id = 7
      AND terminated_on IS NULL
    RETURNING employee_id, salary
)
INSERT INTO salary_history (employee_id, effective_from, salary)
SELECT employee_id, DATE '2026-04-01', salary
FROM raised
ORDER BY employee_id
RETURNING employee_id, effective_from, salary;
