-- SBP-B01-C10-K001-S1
-- SQL by Practice, Book 01 · Chapter 10
-- case solution: Support workload

SELECT c.customer_id,
       c.name,
       tk.tickets,
       tk.open_tickets,
       COALESCE(od.orders, 0)        AS orders,
       COALESCE(od.line_value, 0.00) AS line_value
FROM customers AS c
JOIN (SELECT customer_id,
             COUNT(*) AS tickets,
             SUM(CASE WHEN status = 'open' THEN 1 ELSE 0 END)
                 AS open_tickets
      FROM support_tickets
      GROUP BY customer_id) AS tk
  ON tk.customer_id = c.customer_id
LEFT JOIN (SELECT o.customer_id,
                  COUNT(DISTINCT o.order_id)         AS orders,
                  SUM(oi.quantity * oi.unit_price)   AS line_value
           FROM orders AS o
           JOIN order_items AS oi ON oi.order_id = o.order_id
           WHERE o.status <> 'canceled'
           GROUP BY o.customer_id) AS od
  ON od.customer_id = c.customer_id
ORDER BY tk.open_tickets DESC, tk.tickets DESC, c.customer_id;
