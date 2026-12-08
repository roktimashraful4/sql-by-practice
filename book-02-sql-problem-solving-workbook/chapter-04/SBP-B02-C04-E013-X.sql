-- SBP-B02-C04-E013-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E013 · Medium · Headcount with the empty department
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(e.employee_id) AS headcount
FROM departments AS d
LEFT JOIN employees AS e
       ON e.department_id = d.department_id
      AND e.terminated_on IS NULL
WHERE d.name = 'Research';
