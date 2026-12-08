-- SBP-B02-C03-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E015 · Medium · How long it takes to win
-- solution

SELECT l.owner_id,
       COUNT(*) AS deals,
       ROUND(AVG(d.closed_on - l.created_at::date), 1) AS avg_days_to_win
FROM deals AS d
JOIN leads AS l ON l.lead_id = d.lead_id
GROUP BY l.owner_id
ORDER BY l.owner_id;
