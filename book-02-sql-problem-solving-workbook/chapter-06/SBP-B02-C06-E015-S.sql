-- SBP-B02-C06-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E015 · Medium · Average activities per lead, by status
-- solution

SELECT status,
       COUNT(*)            AS leads,
       ROUND(AVG(n), 1)    AS avg_activities
FROM (SELECT l.lead_id, l.status, COUNT(a.activity_id) AS n
      FROM leads AS l
      LEFT JOIN activities AS a ON a.lead_id = l.lead_id
      GROUP BY l.lead_id, l.status) AS per_lead
GROUP BY status
ORDER BY status;
