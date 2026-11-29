-- SBP-B01-C10-D003-S1
-- SQL by Practice, Book 01 · Chapter 10
-- SQL Detective: Support makes revenue go up

SELECT c.customer_id,
       li.line_value,
       COALESCE(tk.tickets, 0) AS tickets
FROM customers AS c
JOIN (SELECT o.customer_id, SUM(oi.quantity * oi.unit_price) AS line_value
      FROM orders AS o
      JOIN order_items AS oi ON oi.order_id = o.order_id
      GROUP BY o.customer_id) AS li
  ON li.customer_id = c.customer_id
LEFT JOIN (SELECT customer_id, COUNT(*) AS tickets
           FROM support_tickets
           GROUP BY customer_id) AS tk
  ON tk.customer_id = c.customer_id
ORDER BY c.customer_id;
