-- SBP-B02-C08-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E011 · Medium · Each rep's share of the work
-- solution

SELECT owner_id,
       COUNT(*) AS activities,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_all
FROM activities
GROUP BY owner_id
ORDER BY activities DESC, owner_id;
