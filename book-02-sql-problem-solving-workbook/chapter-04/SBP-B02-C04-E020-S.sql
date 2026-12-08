-- SBP-B02-C04-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E020 · Medium · Skill coverage
-- solution

SELECT s.name AS skill,
       COUNT(es.employee_id)  AS people,
       ROUND(AVG(es.level), 1) AS avg_level
FROM skills AS s
LEFT JOIN employee_skills AS es ON es.skill_id = s.skill_id
GROUP BY s.skill_id, s.name
ORDER BY people DESC, skill;
