-- SBP-B01-C04-K001-S2
-- SQL by Practice, Book 01 · Chapter 04
-- case solution: Order status

SELECT payment_id, order_id, amount
FROM payments
WHERE status = 'failed';
