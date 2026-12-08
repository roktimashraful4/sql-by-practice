-- SBP-B01-C09-E009
-- SQL by Practice, Book 01 · Chapter 09
-- exercise solution: ON versus WHERE

SELECT c.customer_id, c.name, o.order_id, o.amount
FROM join_demo_customers AS c
LEFT JOIN join_demo_orders AS o
  ON o.customer_id = c.customer_id
WHERE o.amount > 100
ORDER BY c.customer_id, o.order_id;
