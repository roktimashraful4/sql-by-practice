-- SBP-B02-C04-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E015 · Medium · Two child tables, one lead
-- solution

SELECT
  (SELECT COUNT(*) FROM activities         WHERE lead_id = 2001) AS activities,
  (SELECT COUNT(*) FROM lead_stage_history WHERE lead_id = 2001)
      AS stage_entries;
