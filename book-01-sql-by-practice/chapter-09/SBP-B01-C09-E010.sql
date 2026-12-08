-- SBP-B01-C09-E010
-- SQL by Practice, Book 01 · Chapter 09
-- exercise solution: Turn a right join around

SELECT c.customer_id, c.name, o.order_id
FROM join_demo_customers AS c
LEFT JOIN join_demo_orders AS o
  ON o.customer_id = c.customer_id
ORDER BY c.customer_id, o.order_id;
