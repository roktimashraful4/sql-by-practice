-- SBP-B02-C04-E026-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E026 · Hard · Pairs of colleagues with a common skill
-- solution

SELECT a.employee_id AS employee_a,
       b.employee_id AS employee_b,
       COUNT(*)      AS shared_skills
FROM employee_skills AS a
JOIN employee_skills AS b
     ON b.skill_id = a.skill_id
    AND a.employee_id < b.employee_id
JOIN employees AS ea ON ea.employee_id = a.employee_id
JOIN employees AS eb ON eb.employee_id = b.employee_id
WHERE ea.department_id = eb.department_id
  AND ea.terminated_on IS NULL
  AND eb.terminated_on IS NULL
GROUP BY a.employee_id, b.employee_id
ORDER BY employee_a, employee_b;
