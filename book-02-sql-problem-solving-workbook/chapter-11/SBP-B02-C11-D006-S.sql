-- SBP-B02-C11-D006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D006 · Medium · August comes first
-- solution

SELECT to_char(date_trunc('month', created_at), 'Mon YYYY') AS month,
       COUNT(*) AS leads
FROM leads
GROUP BY date_trunc('month', created_at)
ORDER BY date_trunc('month', created_at);
