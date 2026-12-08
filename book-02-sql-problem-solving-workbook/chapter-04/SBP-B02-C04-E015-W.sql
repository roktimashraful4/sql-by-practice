-- SBP-B02-C04-E015-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E015 · Medium · Two child tables, one lead
-- the query as given in the problem

SELECT COUNT(a.activity_id) AS activities,
       COUNT(h.stage)       AS stage_entries
FROM leads AS l
LEFT JOIN activities         AS a ON a.lead_id = l.lead_id
LEFT JOIN lead_stage_history AS h ON h.lead_id = l.lead_id
WHERE l.lead_id = 2001;
