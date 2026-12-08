-- SBP-B02-C11-D005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D005 · Medium · August is missing a day
-- solution

SELECT COUNT(*) AS august_leads
FROM leads
WHERE created_at >= TIMESTAMPTZ '2025-08-01 00:00:00+00'
  AND created_at <  TIMESTAMPTZ '2025-09-01 00:00:00+00';
