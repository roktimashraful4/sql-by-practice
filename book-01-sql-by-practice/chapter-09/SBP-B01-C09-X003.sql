-- SBP-B01-C09-X003
-- SQL by Practice, Book 01 · Chapter 09
-- worked example: customers joined to their orders

SELECT c.customer_id, c.name, o.order_id, o.amount
FROM join_demo_customers AS c
JOIN join_demo_orders AS o
  ON o.customer_id = c.customer_id
ORDER BY c.customer_id, o.order_id;
