-- SBP-B01-C10-E003
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Payments with order status

SELECT p.payment_id, p.order_id,
       o.status AS order_status,
       p.status AS payment_status
FROM payments AS p
JOIN orders AS o ON o.order_id = p.order_id
ORDER BY p.payment_id;
