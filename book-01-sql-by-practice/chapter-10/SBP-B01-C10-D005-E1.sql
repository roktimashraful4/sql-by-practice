-- SBP-B01-C10-D005-E1
-- SQL by Practice, Book 01 · Chapter 10
-- SQL Detective evidence: The missing pending orders

SELECT o.order_id, o.status, p.status AS payment_status
FROM orders AS o
JOIN payments AS p ON p.order_id = o.order_id
ORDER BY o.order_id, p.payment_id;
