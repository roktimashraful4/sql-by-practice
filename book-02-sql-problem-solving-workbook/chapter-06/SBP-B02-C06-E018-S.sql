-- SBP-B02-C06-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E018 · Hard · Ready for the mobile team
-- solution

SELECT e.employee_id, e.full_name
FROM employees AS e
WHERE NOT EXISTS (
        SELECT 1
        FROM skills AS s
        WHERE s.name IN ('Kotlin', 'Swift')
          AND NOT EXISTS (SELECT 1
                          FROM employee_skills AS es
                          WHERE es.employee_id = e.employee_id
                            AND es.skill_id    = s.skill_id))
ORDER BY e.employee_id;
