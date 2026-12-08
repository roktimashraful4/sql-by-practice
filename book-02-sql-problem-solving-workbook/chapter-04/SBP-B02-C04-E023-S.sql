-- SBP-B02-C04-E023-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E023 · Medium · Leads with more than one rep
-- solution

SELECT lead_id, COUNT(DISTINCT owner_id) AS people
FROM activities
GROUP BY lead_id
HAVING COUNT(DISTINCT owner_id) > 1
ORDER BY lead_id;
