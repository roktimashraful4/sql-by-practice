-- SBP-B02-C04-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E001 · Easy · Leads with their owner
-- solution

SELECT l.lead_id, l.full_name, o.name AS owner_name
FROM leads AS l
JOIN owners AS o ON o.owner_id = l.owner_id
ORDER BY l.lead_id;
