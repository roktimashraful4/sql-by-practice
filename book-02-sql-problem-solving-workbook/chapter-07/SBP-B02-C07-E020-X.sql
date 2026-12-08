-- SBP-B02-C07-E020-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E020 · Expert · Q4 team forecast
-- the query as given in the problem

SELECT SUM(amount) AS q4_closed
FROM deals
WHERE closed_on >= DATE '2025-10-01' AND closed_on < DATE '2026-01-01';
