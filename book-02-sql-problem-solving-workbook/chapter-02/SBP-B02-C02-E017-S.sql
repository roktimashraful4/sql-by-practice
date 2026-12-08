-- SBP-B02-C02-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E017 · Medium · When page two moves
-- solution

SELECT activity_id, happened_at
FROM activities
WHERE owner_id = 5
ORDER BY happened_at, activity_id
LIMIT 5 OFFSET 5;
