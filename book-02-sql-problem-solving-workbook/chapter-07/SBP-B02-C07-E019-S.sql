-- SBP-B02-C07-E019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E019 · Hard · A printable org chart
-- solution

WITH RECURSIVE tree AS (
    SELECT employee_id, full_name, title, 0 AS depth, ARRAY[full_name] AS path
    FROM employees
    WHERE manager_id IS NULL AND terminated_on IS NULL
    UNION ALL
    SELECT e.employee_id, e.full_name, e.title, t.depth + 1,
           t.path || e.full_name
    FROM employees AS e
    JOIN tree AS t ON e.manager_id = t.employee_id
    WHERE e.terminated_on IS NULL
)
SELECT repeat('  ', depth) || full_name || ', ' || title AS line
FROM tree
ORDER BY path;
