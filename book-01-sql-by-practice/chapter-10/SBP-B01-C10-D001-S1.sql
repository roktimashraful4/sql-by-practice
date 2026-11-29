-- SBP-B01-C10-D001-S1
-- SQL by Practice, Book 01 · Chapter 10
-- SQL Detective: The $325 order

SELECT o.order_id, li.line_value, pay.paid
FROM orders AS o
JOIN (SELECT order_id, SUM(quantity * unit_price) AS line_value
      FROM order_items
      GROUP BY order_id) AS li
  ON li.order_id = o.order_id
LEFT JOIN (SELECT order_id, SUM(amount) AS paid
           FROM payments
           WHERE status = 'succeeded'
           GROUP BY order_id) AS pay
  ON pay.order_id = o.order_id
WHERE o.order_id IN (1003, 1010)
ORDER BY o.order_id;
