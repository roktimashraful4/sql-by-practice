-- SBP-B02-C07-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E002 · Easy · Open leads per team
-- solution

WITH open_leads AS (
    SELECT lead_id, owner_id
    FROM leads
    WHERE status IN ('new', 'working', 'qualified')
      AND owner_id IS NOT NULL
)
SELECT o.team, COUNT(*) AS open_leads
FROM open_leads AS ol
JOIN owners AS o ON o.owner_id = ol.owner_id
GROUP BY o.team
ORDER BY o.team;
