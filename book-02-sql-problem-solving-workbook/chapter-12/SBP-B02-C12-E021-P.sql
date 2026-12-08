-- SBP-B02-C12-E021-P
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E021 · Expert · Page two of the leaderboard
-- additional step of the solution

SELECT lead_id, score FROM leads
ORDER BY score DESC NULLS LAST, lead_id
LIMIT 10;
