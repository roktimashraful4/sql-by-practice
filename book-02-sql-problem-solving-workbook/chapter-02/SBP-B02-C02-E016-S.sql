-- SBP-B02-C02-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E016 · Medium · The next page, without OFFSET
-- solution

SELECT activity_id, lead_id, happened_at
FROM activities
WHERE (happened_at, activity_id) > (TIMESTAMPTZ '2025-07-09 14:20+00', 3007)
ORDER BY happened_at, activity_id
LIMIT 3;
