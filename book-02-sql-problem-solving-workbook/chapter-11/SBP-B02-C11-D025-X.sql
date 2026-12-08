-- SBP-B02-C11-D025-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D025 · Expert · The dashboard in Tokyo
-- the query as given in the problem

SET TIME ZONE 'Asia/Tokyo';

SELECT happened_at::date AS day, COUNT(*) AS activities
FROM activities
WHERE happened_at >= '2025-09-15' AND happened_at < '2025-09-22'
GROUP BY 1
ORDER BY 1;
