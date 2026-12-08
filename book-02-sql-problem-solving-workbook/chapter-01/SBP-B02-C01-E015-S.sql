-- SBP-B02-C01-E015-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E015 · Easy · Open support tickets
-- solution

SELECT ticket_id, customer_id, opened_at
FROM support_tickets
WHERE status = 'open'
ORDER BY opened_at, ticket_id;
