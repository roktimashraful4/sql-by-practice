-- SBP-B02-C06-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E007 · Medium · Activity count on every lead
-- solution

SELECT l.lead_id, l.status,
       (SELECT COUNT(*)
        FROM activities AS a
        WHERE a.lead_id = l.lead_id) AS activities
FROM leads AS l
ORDER BY activities DESC, l.lead_id;
