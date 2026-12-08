-- SBP-B03-C05-Q029-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q029 · Expert · Code · Salary cost of each manager's organization
-- model answer

WITH RECURSIVE below AS (
    SELECT manager_id AS root_id, staff_id
    FROM staff
    WHERE manager_id IS NOT NULL
    UNION ALL
    SELECT b.root_id, s.staff_id
    FROM staff AS s
    JOIN below AS b ON s.manager_id = b.staff_id
)
SELECT r.full_name AS manager,
       COUNT(*) AS people_below,
       SUM(s.salary) AS salary_below
FROM below AS b
JOIN staff AS r ON r.staff_id = b.root_id
JOIN staff AS s ON s.staff_id = b.staff_id
WHERE s.left_on IS NULL
GROUP BY r.staff_id, r.full_name
ORDER BY salary_below DESC NULLS LAST, r.staff_id;
