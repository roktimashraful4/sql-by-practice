-- SBP-B02-C04-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E012 · Medium · Reps with an empty book
-- solution

SELECT o.owner_id, o.name, o.hired_on
FROM owners AS o
LEFT JOIN leads AS l ON l.owner_id = o.owner_id
WHERE l.lead_id IS NULL
ORDER BY o.owner_id;
