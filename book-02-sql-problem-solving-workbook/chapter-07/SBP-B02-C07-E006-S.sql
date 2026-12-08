-- SBP-B02-C07-E006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E006 · Medium · Department paths
-- solution

WITH RECURSIVE tree AS (
    SELECT department_id, name::text AS path
    FROM departments
    WHERE parent_department_id IS NULL
    UNION ALL
    SELECT d.department_id, t.path || ' > ' || d.name
    FROM departments AS d
    JOIN tree AS t ON d.parent_department_id = t.department_id
)
SELECT department_id, path
FROM tree
ORDER BY path;
