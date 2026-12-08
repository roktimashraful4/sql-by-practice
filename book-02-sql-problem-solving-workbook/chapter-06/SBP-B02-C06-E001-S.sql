-- SBP-B02-C06-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E001 · Easy · Better than average
-- solution

SELECT lead_id, full_name, score
FROM leads
WHERE score > (SELECT AVG(score) FROM leads)
ORDER BY score DESC, lead_id;
