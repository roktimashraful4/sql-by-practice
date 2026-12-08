-- SBP-B02-C04-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E008 · Easy · Activity log with names
-- solution

SELECT a.activity_id, a.happened_at,
       l.full_name AS lead_name,
       o.name      AS logged_by
FROM activities AS a
JOIN leads  AS l ON l.lead_id  = a.lead_id
JOIN owners AS o ON o.owner_id = a.owner_id
ORDER BY a.happened_at, a.activity_id
LIMIT 5;
