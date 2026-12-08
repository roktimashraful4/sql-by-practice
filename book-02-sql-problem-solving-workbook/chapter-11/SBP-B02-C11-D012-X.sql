-- SBP-B02-C11-D012-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D012 · Hard · Leads with three current stages
-- the query as given in the problem

SELECT DISTINCT lead_id,
       LAST_VALUE(stage)
           OVER (PARTITION BY lead_id ORDER BY entered_at) AS current_stage
FROM lead_stage_history
ORDER BY lead_id, current_stage;
