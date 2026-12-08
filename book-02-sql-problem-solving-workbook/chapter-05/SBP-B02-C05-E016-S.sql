-- SBP-B02-C05-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E016 · Medium · When NOT IN finds nobody
-- solution

SELECT o.owner_id, o.name
FROM owners AS o
WHERE NOT EXISTS (SELECT 1 FROM leads AS l WHERE l.owner_id = o.owner_id)
ORDER BY o.owner_id;
