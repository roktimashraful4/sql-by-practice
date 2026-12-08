-- SBP-B02-C04-E027-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E027 · Hard · Two levels up
-- solution

SELECT r.name  AS rep,
       m.name  AS manager,
       mm.name AS managers_manager
FROM owners AS r
LEFT JOIN owners AS m  ON m.owner_id  = r.manager_id
LEFT JOIN owners AS mm ON mm.owner_id = m.manager_id
ORDER BY r.name;
