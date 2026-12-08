-- SBP-B02-C11-D025-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D025 · Expert · The dashboard in Tokyo
-- solution

SET TIME ZONE 'Asia/Tokyo';

SELECT (happened_at AT TIME ZONE 'UTC')::date AS day, COUNT(*) AS activities
FROM activities
WHERE happened_at >= TIMESTAMPTZ '2025-09-15 00:00:00+00'
  AND happened_at <  TIMESTAMPTZ '2025-09-22 00:00:00+00'
GROUP BY 1
ORDER BY 1;
