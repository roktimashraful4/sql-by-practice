-- SBP-B01-C10-D003-E1
-- SQL by Practice, Book 01 · Chapter 10
-- SQL Detective evidence: Support makes revenue go up

SELECT c.customer_id,
       SUM(oi.quantity * oi.unit_price) AS line_value,
       COUNT(DISTINCT t.ticket_id)      AS tickets
FROM customers AS c
JOIN orders AS o           ON o.customer_id = c.customer_id
JOIN order_items AS oi     ON oi.order_id   = o.order_id
LEFT JOIN support_tickets AS t ON t.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY c.customer_id;
