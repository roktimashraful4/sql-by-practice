-- SBP-B01-C10-D004-E1
-- SQL by Practice, Book 01 · Chapter 10
-- SQL Detective evidence: Customers with five orders

SELECT o.customer_id, COUNT(*) AS orders
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.customer_id
ORDER BY o.customer_id;
