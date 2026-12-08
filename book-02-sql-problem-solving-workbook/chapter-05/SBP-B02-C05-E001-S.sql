-- SBP-B02-C05-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E001 · Easy · Leads nobody has worked
-- solution

SELECT l.lead_id, l.full_name, l.owner_id
FROM leads AS l
WHERE NOT EXISTS (SELECT 1
                  FROM activities AS a
                  WHERE a.lead_id = l.lead_id)
ORDER BY l.lead_id;
