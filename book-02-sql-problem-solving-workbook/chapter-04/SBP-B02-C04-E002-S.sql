-- SBP-B02-C04-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E002 · Easy · Every lead, owned or not
-- solution

SELECT l.lead_id, l.full_name, o.name AS owner_name
FROM leads AS l
LEFT JOIN owners AS o ON o.owner_id = l.owner_id
ORDER BY l.lead_id;
