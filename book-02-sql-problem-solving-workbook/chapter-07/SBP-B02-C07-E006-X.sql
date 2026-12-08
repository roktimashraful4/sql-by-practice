-- SBP-B02-C07-E006-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E006 · Medium · Department paths
-- verification query (not printed; produces a number quoted in the text)

WITH RECURSIVE tree AS (
    SELECT department_id, name::text AS path
    FROM departments
    WHERE parent_department_id IS NULL
    UNION ALL
    SELECT d.department_id, t.path || ' > ' || d.name
    FROM departments AS d
    JOIN tree AS t ON d.parent_department_id = t.department_id
)
SELECT path
FROM tree
WHERE department_id = 7;
