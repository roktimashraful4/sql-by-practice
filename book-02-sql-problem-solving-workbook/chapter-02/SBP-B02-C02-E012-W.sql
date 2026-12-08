-- SBP-B02-C02-E012-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E012 · Easy · Unscored leads at the bottom
-- the query as given in the problem

SELECT lead_id, score
FROM leads
ORDER BY score DESC, lead_id;
