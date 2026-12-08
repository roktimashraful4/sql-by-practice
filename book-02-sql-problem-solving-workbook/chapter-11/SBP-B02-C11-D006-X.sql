-- SBP-B02-C11-D006-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D006 · Medium · August comes first
-- the query as given in the problem

SELECT to_char(created_at, 'Mon YYYY') AS month, COUNT(*) AS leads
FROM leads
GROUP BY to_char(created_at, 'Mon YYYY')
ORDER BY month;
