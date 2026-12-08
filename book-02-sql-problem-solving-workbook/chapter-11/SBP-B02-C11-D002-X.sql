-- SBP-B02-C11-D002-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D002 · Medium · Tom's one activity
-- the query as given in the problem

SELECT o.name, COUNT(*) AS activities
FROM owners AS o
LEFT JOIN activities AS a ON a.owner_id = o.owner_id
GROUP BY o.owner_id, o.name
ORDER BY activities, o.name;
