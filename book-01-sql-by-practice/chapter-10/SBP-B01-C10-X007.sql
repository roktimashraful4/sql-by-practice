-- SBP-B01-C10-X007
-- SQL by Practice, Book 01 · Chapter 10
-- worked example: independent summaries, joined at order grain

SELECT o.order_id,
       o.status,
       li.line_value,
       pay.paid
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
ORDER BY o.order_id;
