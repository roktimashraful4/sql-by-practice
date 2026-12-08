-- SBP-B02-C04-E006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E006 · Easy · Reps and their managers
-- solution

SELECT r.name AS rep, r.team, m.name AS manager
FROM owners AS r
JOIN owners AS m ON m.owner_id = r.manager_id
ORDER BY r.name;
