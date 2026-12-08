-- SBP-B02-C07-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E014 · Hard · Payroll up the tree
-- solution

WITH RECURSIVE sub AS (
    SELECT department_id AS top, department_id AS dept
    FROM departments
    UNION ALL
    SELECT s.top, d.department_id
    FROM sub AS s
    JOIN departments AS d ON d.parent_department_id = s.dept
),
payroll AS (
    SELECT department_id, SUM(salary) AS payroll
    FROM employees
    WHERE terminated_on IS NULL
    GROUP BY department_id
)
SELECT d.name AS department,
       COALESCE(own.payroll, 0) AS own_payroll,
       COALESCE(SUM(p.payroll), 0) AS total_payroll
FROM departments AS d
JOIN sub AS s ON s.top = d.department_id
LEFT JOIN payroll AS p   ON p.department_id   = s.dept
LEFT JOIN payroll AS own ON own.department_id = d.department_id
GROUP BY d.department_id, d.name, own.payroll
ORDER BY total_payroll DESC, department;
