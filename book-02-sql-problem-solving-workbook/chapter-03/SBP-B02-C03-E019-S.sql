-- SBP-B02-C03-E019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E019 · Medium · Activities versus leads touched
-- solution

SELECT owner_id,
       COUNT(*)                AS activities,
       COUNT(DISTINCT lead_id) AS leads_touched
FROM activities
GROUP BY owner_id
ORDER BY owner_id;
