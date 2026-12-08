-- SBP-B02-C11-D025-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D025 · Expert · The dashboard in Tokyo
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS n
FROM activities
WHERE happened_at >= TIMESTAMPTZ '2025-09-15 00:00:00+00'
  AND happened_at <  TIMESTAMPTZ '2025-09-22 00:00:00+00';
