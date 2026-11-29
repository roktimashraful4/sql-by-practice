-- SBP-B01-C01-X005
-- SQL by Practice, Book 01 · Chapter 01
-- worked example: Two payment rows for one purchase (order 1003)

SELECT payment_id, order_id, amount, status, paid_at
FROM payments
WHERE order_id = 1003
ORDER BY payment_id;
