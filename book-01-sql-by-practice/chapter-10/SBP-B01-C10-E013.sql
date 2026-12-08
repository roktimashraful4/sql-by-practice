-- SBP-B01-C10-E013
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Orders that don't balance

SELECT o.order_id,
       o.status,
       li.line_value,
       COALESCE(pay.paid, 0.00) AS paid
FROM orders AS o
LEFT JOIN (SELECT order_id, SUM(quantity * unit_price) AS line_value
           FROM order_items
           GROUP BY order_id) AS li
  ON li.order_id = o.order_id
LEFT JOIN (SELECT order_id, SUM(amount) AS paid
           FROM payments
           WHERE status = 'succeeded'
           GROUP BY order_id) AS pay
  ON pay.order_id = o.order_id
WHERE li.line_value <> COALESCE(pay.paid, 0.00)
ORDER BY o.order_id;
