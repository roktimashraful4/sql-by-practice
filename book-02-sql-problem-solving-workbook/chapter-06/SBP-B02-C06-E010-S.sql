-- SBP-B02-C06-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E010 · Medium · Worked, but never met
-- solution

SELECT l.lead_id, l.status
FROM leads AS l
WHERE EXISTS (SELECT 1 FROM activities AS a WHERE a.lead_id = l.lead_id)
  AND NOT EXISTS (SELECT 1 FROM activities AS a
                  WHERE a.lead_id = l.lead_id
                    AND a.kind = 'meeting')
ORDER BY l.lead_id;
