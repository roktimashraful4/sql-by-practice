-- SBP-B01-C09-E003
-- SQL by Practice, Book 01 · Chapter 09
-- exercise solution: Matched demo orders

SELECT c.name, o.order_id, o.amount
FROM join_demo_orders AS o
JOIN join_demo_customers AS c
  ON c.customer_id = o.customer_id
ORDER BY o.order_id;
