-- SBP-B01-C10-E004
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Refunds back to the customer

SELECT r.refund_id, r.payment_id, p.order_id,
       o.customer_id, r.amount, r.status
FROM refunds AS r
JOIN payments AS p ON p.payment_id = r.payment_id
JOIN orders   AS o ON o.order_id   = p.order_id
ORDER BY r.refund_id;
