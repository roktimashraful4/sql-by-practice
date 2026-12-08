-- SBP-B02-C11-D029-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D029 · Expert · Net revenue, three ways wrong
-- the query as given in the problem

SELECT SUM(p.amount - r.amount) AS net_revenue
FROM payments AS p
LEFT JOIN refunds AS r ON r.payment_id = p.payment_id;
