-- SBP-B02-C03-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E016 · Medium · Time spent talking
-- solution

SELECT owner_id,
       COUNT(*)                      AS live_activities,
       SUM(duration_min)             AS total_minutes,
       ROUND(AVG(duration_min), 1)   AS avg_minutes
FROM activities
WHERE kind IN ('call', 'meeting')
GROUP BY owner_id
ORDER BY total_minutes DESC, owner_id;
