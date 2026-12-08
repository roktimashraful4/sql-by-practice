-- SBP-B02-C04-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E010 · Easy · Quotas with names
-- solution

SELECT q.quarter_start, o.name, o.team, q.quota
FROM owner_quotas AS q
JOIN owners AS o ON o.owner_id = q.owner_id
ORDER BY q.quarter_start, o.name;
