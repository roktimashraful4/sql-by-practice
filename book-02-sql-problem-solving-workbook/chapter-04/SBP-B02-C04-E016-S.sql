-- SBP-B02-C04-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E016 · Medium · Who else knows Kotlin?
-- solution

SELECT e.employee_id, e.full_name, s.name AS skill
FROM employee_skills AS mine
JOIN employee_skills AS theirs
     ON theirs.skill_id    = mine.skill_id
    AND theirs.employee_id <> mine.employee_id
JOIN employees AS e ON e.employee_id = theirs.employee_id
JOIN skills    AS s ON s.skill_id    = theirs.skill_id
WHERE mine.employee_id = 1012
ORDER BY e.employee_id, s.name;
