-- SBP-B02-C06-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E009 · Medium · Leads that got a meeting
-- solution

SELECT l.lead_id, l.full_name
FROM leads AS l
WHERE EXISTS (SELECT 1
              FROM activities AS a
              WHERE a.lead_id = l.lead_id
                AND a.kind = 'meeting')
ORDER BY l.lead_id;
