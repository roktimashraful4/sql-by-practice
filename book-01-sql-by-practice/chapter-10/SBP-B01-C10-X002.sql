-- SBP-B01-C10-X002
-- SQL by Practice, Book 01 · Chapter 10
-- worked example: order 1010 joined to its lines and its payments

SELECT o.order_id,
       oi.item_id,
       oi.quantity * oi.unit_price AS line_value,
       p.payment_id,
       p.amount
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN payments    AS p  ON p.order_id  = o.order_id
WHERE o.order_id = 1010
ORDER BY oi.item_id, p.payment_id;
