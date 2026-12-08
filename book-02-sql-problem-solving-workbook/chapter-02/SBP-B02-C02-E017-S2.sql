-- SBP-B02-C02-E017-S2
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E017 · Medium · When page two moves
-- additional step of the solution

INSERT INTO activities (activity_id, lead_id, owner_id, kind, happened_at,
                        duration_min)
VALUES (3200, 2005, 5, 'call', '2025-07-30 10:00+00', 20);

SELECT activity_id, happened_at
FROM activities
WHERE owner_id = 5
ORDER BY happened_at, activity_id
LIMIT 5 OFFSET 5;
