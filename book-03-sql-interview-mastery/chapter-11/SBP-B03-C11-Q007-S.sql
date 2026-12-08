-- SBP-B03-C11-Q007-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q007 · Medium · Debug · Nobody manages nobody
-- model answer

SELECT COUNT(*) AS manage_nobody
FROM staff AS s
WHERE NOT EXISTS (SELECT 1 FROM staff AS r WHERE r.manager_id = s.staff_id);
