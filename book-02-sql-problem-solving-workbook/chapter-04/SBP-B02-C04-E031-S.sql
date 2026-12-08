-- SBP-B02-C04-E031-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E031 · Hard · Live time by industry
-- solution

SELECT COALESCE(acc.industry, '(individual)') AS industry,
       SUM(a.duration_min) AS live_minutes
FROM activities AS a
JOIN leads AS l ON l.lead_id = a.lead_id
LEFT JOIN accounts AS acc ON acc.account_id = l.account_id
WHERE a.kind IN ('call', 'meeting')
GROUP BY COALESCE(acc.industry, '(individual)')
ORDER BY live_minutes DESC, industry;
