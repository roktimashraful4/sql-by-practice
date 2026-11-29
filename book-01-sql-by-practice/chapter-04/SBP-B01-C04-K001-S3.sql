-- SBP-B01-C04-K001-S3
-- SQL by Practice, Book 01 · Chapter 04
-- case solution: Order status

SELECT payment_id, status, paid_at
FROM payments
WHERE order_id = 1003;
