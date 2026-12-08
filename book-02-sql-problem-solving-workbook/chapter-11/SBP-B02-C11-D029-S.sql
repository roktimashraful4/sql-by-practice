-- SBP-B02-C11-D029-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D029 · Expert · Net revenue, three ways wrong
-- solution

WITH received AS (
    SELECT SUM(amount) AS total FROM payments WHERE status = 'succeeded'
),
refunded AS (
    SELECT SUM(amount) AS total FROM refunds WHERE status = 'succeeded'
)
SELECT p.total AS received,
       r.total AS refunded,
       p.total - r.total AS net_revenue
FROM received AS p, refunded AS r;
