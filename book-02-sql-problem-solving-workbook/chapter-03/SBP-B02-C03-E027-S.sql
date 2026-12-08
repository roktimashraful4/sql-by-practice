-- SBP-B02-C03-E027-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E027 · Hard · Leads that went backward
-- solution

SELECT lead_id,
       COUNT(*) AS stage_entries,
       COUNT(*) - COUNT(DISTINCT stage) AS repeated_stages
FROM lead_stage_history
GROUP BY lead_id
HAVING COUNT(*) > COUNT(DISTINCT stage)
ORDER BY lead_id;
