-- SBP-B02-C04-E027-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E027 · Hard · Two levels up
-- verification query (not printed; produces a number quoted in the text)

SELECT mm.name AS mm
FROM owners AS r
JOIN owners AS m ON m.owner_id = r.manager_id
JOIN owners AS mm ON mm.owner_id = m.manager_id
WHERE r.name = 'Hana Sato';
