-- SBP-B03-C05-Q019-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q019 · Hard · Code · The whole org chart with depth
-- model answer

WITH RECURSIVE chart AS (
    SELECT staff_id, full_name, 0 AS depth, full_name AS chain
    FROM staff
    WHERE manager_id IS NULL
    UNION ALL
    SELECT s.staff_id, s.full_name, c.depth + 1,
           c.chain || ' > ' || s.full_name
    FROM staff AS s
    JOIN chart AS c ON s.manager_id = c.staff_id
)
SELECT staff_id, depth, chain
FROM chart
ORDER BY chain;
