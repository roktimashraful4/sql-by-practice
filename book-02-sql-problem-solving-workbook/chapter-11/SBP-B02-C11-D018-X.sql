-- SBP-B02-C11-D018-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D018 · Hard · Every pair, twice
-- the query as given in the problem

SELECT e1.full_name AS person_a, e2.full_name AS person_b, e1.salary
FROM employees AS e1
JOIN employees AS e2 ON e2.salary = e1.salary
    AND e2.employee_id <> e1.employee_id
WHERE e1.terminated_on IS NULL AND e2.terminated_on IS NULL
ORDER BY e1.salary DESC, person_a;
