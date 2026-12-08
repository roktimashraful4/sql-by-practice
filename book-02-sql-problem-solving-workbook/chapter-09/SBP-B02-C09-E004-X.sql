-- SBP-B02-C09-E004-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E004 · Medium · Every week, even the empty one
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS empty
FROM generate_series(TIMESTAMPTZ '2025-06-30', TIMESTAMPTZ '2026-01-12',
                     INTERVAL '1 week') AS w
WHERE NOT EXISTS (SELECT 1
                  FROM activities
                  WHERE happened_at >= w
                    AND happened_at <  w + INTERVAL '1 week');
