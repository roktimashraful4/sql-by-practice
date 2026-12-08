-- SBP-B01-C11-E004
-- SQL by Practice, Book 01 · Chapter 11
-- exercise solution: Above-average demo orders

SELECT order_id, amount
FROM join_demo_orders
WHERE amount > (SELECT AVG(amount) FROM join_demo_orders)
ORDER BY order_id;
