-- SBP-B02-C11-D016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D016 · Hard · Where did the minutes go?
-- solution

SELECT SUM(duration_min) AS live_minutes
FROM activities
WHERE kind IN ('call', 'meeting');
