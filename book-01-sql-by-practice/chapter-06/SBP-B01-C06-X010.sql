-- SBP-B01-C06-X010
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: January with BETWEEN (wrong)

SELECT order_id, ordered_at
FROM orders
WHERE ordered_at BETWEEN '2026-01-01' AND '2026-01-31'
ORDER BY ordered_at, order_id;
