-- SBP-B02-C11-D009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D009 · Medium · Every lead had a meeting
-- solution

SELECT COUNT(*) AS leads_with_meeting
FROM leads AS l
WHERE EXISTS (SELECT 1 FROM activities AS a
              WHERE a.lead_id = l.lead_id AND a.kind = 'meeting');
