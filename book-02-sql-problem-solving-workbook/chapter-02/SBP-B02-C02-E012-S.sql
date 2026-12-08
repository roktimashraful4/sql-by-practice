-- SBP-B02-C02-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E012 · Easy · Unscored leads at the bottom
-- solution

SELECT lead_id, score
FROM leads
ORDER BY score DESC NULLS LAST, lead_id;
