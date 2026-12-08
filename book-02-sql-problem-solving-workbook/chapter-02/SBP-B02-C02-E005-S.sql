-- SBP-B02-C02-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E005 · Easy · A rep's latest activity
-- solution

SELECT activity_id, lead_id, kind, happened_at
FROM activities
WHERE owner_id = 3
ORDER BY happened_at DESC, activity_id DESC
LIMIT 5;
