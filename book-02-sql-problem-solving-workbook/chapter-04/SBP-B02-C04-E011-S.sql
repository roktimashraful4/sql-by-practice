-- SBP-B02-C04-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E011 · Medium · Predict the row count
-- solution

SELECT
  (SELECT COUNT(*) FROM leads AS l
   LEFT JOIN activities AS a ON a.lead_id = l.lead_id)            AS join_rows,
  (SELECT COUNT(*) FROM activities) AS activities,
  (SELECT COUNT(*) FROM leads AS l
   WHERE NOT EXISTS (SELECT 1 FROM activities AS a
                     WHERE a.lead_id = l.lead_id)) AS leads_without_activity;
