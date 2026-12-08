-- SBP-B02-C01-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E013 · Easy · Long calls
-- solution

SELECT activity_id, lead_id, owner_id, duration_min
FROM activities
WHERE kind = 'call'
  AND duration_min > 45
ORDER BY duration_min DESC, activity_id;
