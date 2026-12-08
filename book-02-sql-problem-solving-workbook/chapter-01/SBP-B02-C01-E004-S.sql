-- SBP-B02-C01-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E004 · Easy · Scores of 80 and up
-- solution

SELECT lead_id, full_name, score
FROM leads
WHERE score >= 80
ORDER BY score DESC, lead_id;
