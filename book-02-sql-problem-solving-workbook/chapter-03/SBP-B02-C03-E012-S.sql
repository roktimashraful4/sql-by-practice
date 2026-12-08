-- SBP-B02-C03-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E012 · Easy · First and latest lead per source
-- solution

SELECT source,
       MIN(created_at) AS first_lead,
       MAX(created_at) AS latest_lead
FROM leads
GROUP BY source
ORDER BY first_lead;
