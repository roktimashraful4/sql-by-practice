-- SBP-B02-C11-D012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D012 · Hard · Leads with three current stages
-- solution

SELECT DISTINCT ON (lead_id) lead_id, stage AS current_stage
FROM lead_stage_history
ORDER BY lead_id, entered_at DESC;
